<?php

namespace App\Http\Controllers\Admin;

use Illuminate\View\View;
use App\Traits\SystemTrait;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;
use App\Repositories\DashboardRepository;

class DashboardController extends Controller
{
    use SystemTrait;
    protected $repository;
    public function __construct(DashboardRepository $repository)
    {
        $this->repository = $repository;
    }

    public function index(): View
    {
        
        return view('admins.dashboard.index');
    }

    function analytics(Request $req) {

        $data = [
            'Products'          => $this->dateFilter($this->repository->products(), $req->start, $req->end)->count(),
            'Categories'        => $this->dateFilter($this->repository->categories(), $req->start, $req->end)->count(),
            'Brands'            => $this->dateFilter($this->repository->brands(), $req->start, $req->end)->count(),
            'Blogs'             => $this->dateFilter($this->repository->blogs(), $req->start, $req->end)->count(),
            'Industries'        => $this->dateFilter($this->repository->industries(), $req->start, $req->end)->count(),
            'Services'          => $this->dateFilter($this->repository->services(), $req->start, $req->end)->count(),
            'Projects'          => $this->dateFilter($this->repository->projects(), $req->start, $req->end)->count(),
            'ContactEnquiries'  => $this->dateFilter($this->repository->contactEnquiries(), $req->start, $req->end)->count(),
            'ServiceRequests'   => $this->dateFilter($this->repository->serviceRequests(), $req->start, $req->end)->count(),
        ];

        return view('admins.dashboard.__dashboard_analytics', $data);

    }

    private function dateFilter( $query, $start = null, $end = null){
        if (isset($start)) {
            $query->where('created_at', '>=', $start . ' 00:00:00');
        }

        if (isset($end)) {
            $query->where('created_at', '<=', $end . ' 23:59:59');
        }
        return $query;
    }

    public function imgUpload(Request $request)
    {
        $request->validate([
            'upload' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
        ],
        [
            'upload.required' => "An image file is required to process this request.",
            'upload.image' => "uploaded file must be a valid image format.",
            'upload.mimes' => "Supported Image Format are jpeg,png,gif,svg",
            'upload.max' => "Image file can't be more than 2 MB.",
        ]);


        if($request->hasFile('upload')) {

            $url=$this->imageUpload($request->file('upload'), 'images');
            $url=env('APP_URL').'/public/storage/'.$url;
            $CKEditorFuncNum = $request->input('CKEditorFuncNum');
            $msg = 'Image successfully uploaded';
            // $response = "<script>window.parent.CKEDITOR.tools.callFunction('', '$url', '$msg')</script>";
            $response = "<script>window.parent.CKEDITOR.tools.callFunction($CKEditorFuncNum, '$url', '$msg')</script>";

            @header('Content-type: text/html; charset=utf-8');

            echo $response;

            // return response()->json($url);
        }
    }
}

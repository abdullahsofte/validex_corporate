<?php

namespace App\Http\Controllers\Admin;

use Exception;
use Illuminate\Routing\Controller as BaseController;
use App\Repositories\ContactUsRepository;
use App\Http\Requests\ContactUsRequest;
use App\Traits\SystemTrait;
use Illuminate\View\View;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;

class ContactUsController extends BaseController
{
    use SystemTrait;

    protected $repository;

    public function __construct(ContactUsRepository $repository)
    {
        $this->repository = $repository;
    }
    function index() : View {

        $tableHeaders=['Sl/No','Name','Email','Phone','Subject','Status','Action'];

        $dataFields=[
            ['fieldName'=>'name','class'=>'text-center'],
            ['fieldName'=>'email','class'=>'text-center'],
            ['fieldName'=>'phone','class'=>'text-center'],
            ['fieldName'=>'subject','class'=>'text-center'],
            ['fieldName'=>'status','class'=>'text-center'],
        ];


        $query=$this->repository->list();

        if(request()->filled('name'))
            $query->where('name','like',request()->name.'%');

        if(request()->filled('email'))
            $query->where('email','like',request()->email.'%');

        if(request()->filled('phone'))
            $query->where('phone','like',request()->phone.'%');

        $datas=$query->latest()->paginate(20);

        $formatedDatas = $datas->map(function ($data) {
            $data->hasRoute = true;
            $data->routes=[
                [
                    'route'=>route('admin.contactUs.status.change', ['id' => $data->id, 'status' => ($data->status == 'Active') ? 'Inactive' : 'Active']),
                    'class'=>getStatusChangeBtn($data->status).' btn- status_change',
                    'icon'=>getStatusChangeIcon($data->status),
                    'text'=>null,
                    'title'=>'Status Change',
                ],
                [
                    'route'=>route('admin.contactUs.edit', ['id' => $data->id]),
                    'class'=>'text-center text-light btn-dark',
                    'icon'=>'edit',
                    'text'=>null,
                    'title'=>'Edit',
                ],
                [
                    'route'=>route('admin.contactUs.delete', ['id' => $data->id]),
                    'class'=>'btn-danger text-center text-light delete',
                    'icon'=>'trash-2',
                    'title'=>null,
                ],
            ];
            return $data;
        });

        $datas=regeneratePagination($formatedDatas,$datas->total(),$datas->perPage(),$datas->currentPage());

        return view('admins.contactUs.index',compact('datas','dataFields','tableHeaders'));
    }

    public function create(): View
    {
        return view('admins.contactUs.create');
    }

    public function store(ContactUsRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();

            $dataInfo = $this->repository->create($data);

            if ($dataInfo) {
                $message = 'Contact Entry Created Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'contact_us', $message);
                $url = route('admin.contactUs.index');
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Create Contact Entry.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'ContactUsController', 'store', substr($err, 0, 1000));
            $message = "Server Errors Occur.Please Try Again.";
            $url = url()->previous();
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }

    public function edit(): View
    {
        $dataInfo = $this->repository->find(request()->id);

        return view('admins.contactUs.edit', compact('dataInfo'));
    }

    public function update(ContactUsRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();

            $dataInfo = $this->repository->update($data, request()->id);

            if ($dataInfo) {
                $message = 'Contact Entry Updated Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'contact_us', $message);
                $url = route('admin.contactUs.index');
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Update Contact Entry.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'ContactUsController', 'update', substr($err, 0, 1000));
            $message = "Server Errors Occur.Please Try Again.";
            $url = url()->previous();
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }

    public function destroy($id):JsonResponse
    {
        DB::beginTransaction();
        try {
            if ($this->repository->delete($id))
            {
                $message = 'ContactUs Deleted Successfully';
                $this->storeAdminWorkLog($id,'ContactUss',$message);
                $url = url()->previous();
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Delete ContactUs.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }

        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin','ContactUsController','destroy',substr($err,0,1000));
            $message = "Server Errors Occur.Please Try Again.";
            $url = null;
            return response()->json($this->errorResponse($message, $url, null), 200);
        }

    }

    function changeStatus() : JsonResponse {

        DB::beginTransaction();
        try {

            $dataInfo = $this->repository->changeStatus(request());

            if ($dataInfo->wasChanged())
            {
                $message = 'ContactUs '.request()->status.' Successfully';
                $this->storeAdminWorkLog($dataInfo->id,'ContactUss',$message);
                $url = url()->previous();
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To ".request()->status." ContactUs.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }

        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin','ContactUsController','changeStatus',substr($err,0,1000));
            $message = "Server Errors Occur.Please Try Again.";
            $url = null;
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }
}

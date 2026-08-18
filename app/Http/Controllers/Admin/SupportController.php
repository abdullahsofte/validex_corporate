<?php

namespace App\Http\Controllers\Admin;

use Exception;
use App\Traits\SystemTrait;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;
use App\Http\Requests\SupportRequest;
use App\Repositories\SupportRepository;

class SupportController extends Controller
{
    use SystemTrait;
    protected $repository;

    public function __construct(SupportRepository $repository)
    {
        $this->repository = $repository;
    }

    public function index()
    {
        $tableHeaders = ['Sl/No', 'Image', 'Title', 'Slug', 'Meta Title', 'Meta Keywords', 'Meta Description', 'Status', 'Action'];

        $dataFields = [
            ['fieldName' => 'image', 'class' => 'text-center', 'isImage' => true, 'height' => 30, 'width' => 30],
            ['fieldName' => 'title', 'class' => 'text-center'],
            ['fieldName' => 'slug', 'class' => 'text-center'],
            ['fieldName' => 'meta_title', 'class' => 'text-center'],
            ['fieldName' => 'meta_keywords', 'class' => 'text-center'],
            ['fieldName' => 'meta_description', 'class' => 'text-center'],
            ['fieldName' => 'status', 'class' => 'text-center'],
        ];

        $query = $this->repository->list();

        if (request()->filled('title')) {
            $query->where('title', 'like', request()->title . '%');
        }

        $datas = $query->paginate(20);

        $formatedDatas = $datas->map(function ($data) {
            $data->hasRoute = true;
            $data->routes = [
                [
                    'route' => route('admin.support.status.change', ['id' => $data->id, 'status' => ($data->status == 'Active') ? 'Inactive' : 'Active']),
                    'class' => getStatusChangeBtn($data->status) . ' btn- status_change',
                    'icon' => getStatusChangeIcon($data->status),
                    'text' => null,
                    'title' => 'Status Change',
                ],
                [
                    'route' => route('admin.support.edit', ['id' => $data->id]),
                    'class' => 'text-center text-light btn-dark',
                    'icon' => 'edit-2',
                    'text' => null,
                    'title' => 'Edit',
                ],
                [
                    'route' => route('admin.support.delete', ['id' => $data->id]),
                    'class' => 'btn-danger text-center text-light delete',
                    'icon' => 'trash',
                    'title' => null,
                ],
            ];
            return $data;
        });

        return view('admins.support.index', compact('datas', 'tableHeaders', 'dataFields', 'formatedDatas'));
    }
    public function create()
    {
        return view('admins.support.create');
    }

    public function store(SupportRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();
            if ($request->hasFile('image')) {

                $data['image'] = $this->imageUpload($request->file('image'), 'images/industry');
            }

            $dataInfo = $this->repository->create($data);

            if ($dataInfo) {
                $message = 'Support Created Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'supports', $message);
                $url =  route('admin.support.create');
                // $url = (auth('admin')->user()->can('services-List')) ? route('admin.services.index') : null;
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Create Support.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'SupportController', 'store', substr($err, 0, 1000));
            DB::commit();
            $message = "Server Errors Occur. Please Try Again.";
            $url = url()->previous();
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }

    public function edit($id)
    {
        $dataInfo = $this->repository->find($id);
        if (!$dataInfo) {
            return redirect()->route('admin.support.index')->with('error', 'Support not found.');
        }
        return view('admins.support.edit', compact('dataInfo'));
    }

    public function update(SupportRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();

            if ($request->hasFile('image'))
                $data['image'] = $this->imageUpload($request->file('image'), 'images/industry');


            $dataInfo = $this->repository->update($data, request()->id);

            if ($dataInfo) {
                $message = 'Support Updated Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'supports', $message);
                $url =  route('admin.support.index');

                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Update Support.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'SupportController', 'update', substr($err, 0, 1000));
            DB::commit();
            $message = "Server Errors Occur. Please Try Again.";
            $url = url()->previous();
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }

    public function destroy($id): JsonResponse
    {
        DB::beginTransaction();
        try {
            if ($this->repository->delete($id)) {
                $message = 'Support Deleted Successfully';
                $this->storeAdminWorkLog($id, 'supports', $message);
                $url = url()->previous();
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Delete Support.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'SupportController', 'destroy', substr($err, 0, 1000));
            DB::commit();
            $message = "Server Errors Occur.Please Try Again.";
            $url = null;
            return response()->json($this->errorResponse($message, $url, null), 200);
        }
    }

    public function changeStatus($id, $status): JsonResponse
    {
        DB::beginTransaction();
        try {
            $dataInfo = $this->repository->find($id);
            if (!$dataInfo) {
                return response()->json($this->errorResponse('Support not found.', null, null), 404);
            }

            $dataInfo->status = $status;
            if ($dataInfo->save()) {
                $message = 'Support Status Changed Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'supports', $message);
                DB::commit();
                return response()->json($this->successResponse($message, null, null), 200);
            } else {
                DB::rollBack();
                return response()->json($this->warningResponse('Failed to change support status.', null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'SupportController', 'changeStatus', substr($err, 0, 1000));
            DB::commit();
            return response()->json($this->errorResponse('Server Errors Occur. Please Try Again.', url()->previous(), null), 200);
        }
    }
}

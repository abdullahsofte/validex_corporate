<?php

namespace App\Http\Controllers\Admin;

use Exception;
use Illuminate\View\View;
use App\Traits\SystemTrait;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;
use App\Http\Requests\WhyChooseUsRequest;
use App\Repositories\WhyChooseUsRepository;

class WhyChooseUsController extends Controller
{
    use SystemTrait;
    protected $repository;

    public function __construct(WhyChooseUsRepository $repository)
    {
        $this->repository = $repository;
    }

    public function index(): View
    {
        $tableHeaders = ['Sl/No', 'Icon', 'Title', 'Description', 'Sorting', 'Status', 'Action'];

        $dataFields = [
            ['fieldName' => 'icon', 'class' => 'text-center', 'isImage' => true, 'height' => 30, 'width' => 30],
            ['fieldName' => 'title', 'class' => 'text-center'],
            ['fieldName' => 'description', 'class' => 'text-center'],
            ['fieldName' => 'sorting', 'class' => 'text-center'],
            ['fieldName' => 'status', 'class' => 'text-center'],
        ];

        $query = $this->repository->list();

        if (request()->filled('title')) {
            $query->where('title', 'like', request()->title . '%');
        }

        $datas = $query->orderBy('sorting', 'asc')->paginate(20);

        $formatedDatas = $datas->map(function ($data) {
            $data->hasRoute = true;
            $data->routes = [
                [
                    'route' => route('admin.whyChooseUs.status.change', ['id' => $data->id, 'status' => ($data->status == 'Active') ? 'Inactive' : 'Active']),
                    'class' => getStatusChangeBtn($data->status) . ' btn- status_change',
                    'icon' => getStatusChangeIcon($data->status),
                    'text' => null,
                    'title' => 'Status Change',
                ],
                [
                    'route' => route('admin.whyChooseUs.edit', ['id' => $data->id]),
                    'class' => 'text-center text-light btn-dark',
                    'icon' => 'edit-2',
                    'text' => null,
                    'title' => 'Edit',
                ],
                [
                    'route' => route('admin.whyChooseUs.delete', ['id' => $data->id]),
                    'class' => 'btn-danger text-center text-light delete',
                    'icon' => 'trash',
                    'title' => null,
                ],
            ];
            return $data;
        });

        $datas = regeneratePagination($formatedDatas, $datas->total(), $datas->perPage(), $datas->currentPage());

        return view('admins.why_choose_us.index', compact('datas', 'tableHeaders', 'dataFields'));
    }

    public function create()
    {
        return view('admins.why_choose_us.create');
    }

    public function store(WhyChooseUsRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();

            if ($request->hasFile('icon')) {
                $data['icon'] = $this->imageUpload($request->file('icon'), 'images/why_choose_us');
            }

            $dataInfo = $this->repository->create($data);

            if ($dataInfo) {
                $message = 'Why Choose Us Item Created Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'why_choose_us', $message);
                $url = route('admin.whyChooseUs.create');
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Create Item.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'WhyChooseUsController', 'store', substr($err, 0, 1000));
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
            return redirect()->route('admin.whyChooseUs.index')->with('error', 'Item not found.');
        }
        return view('admins.why_choose_us.edit', compact('dataInfo'));
    }

    public function update(WhyChooseUsRequest $request): JsonResponse
    {
        DB::beginTransaction();
        try {
            $data = $request->validated();

            if ($request->hasFile('icon')) {
                $data['icon'] = $this->imageUpload($request->file('icon'), 'images/why_choose_us');
            }

            $dataInfo = $this->repository->update($data, request()->id);

            if ($dataInfo) {
                $message = 'Why Choose Us Item Updated Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'why_choose_us', $message);
                $url = route('admin.whyChooseUs.index');
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Update Item.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'WhyChooseUsController', 'update', substr($err, 0, 1000));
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
                $message = 'Why Choose Us Item Deleted Successfully';
                $this->storeAdminWorkLog($id, 'why_choose_us', $message);
                $url = url()->previous();
                DB::commit();
                return response()->json($this->successResponse($message, $url, null), 200);
            } else {
                DB::rollBack();
                $message = "Failed To Delete Item.";
                return response()->json($this->warningResponse($message, null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'WhyChooseUsController', 'destroy', substr($err, 0, 1000));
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
                return response()->json($this->errorResponse('Item not found.', null, null), 404);
            }

            $dataInfo->status = $status;
            if ($dataInfo->save()) {
                $message = 'Status Changed Successfully';
                $this->storeAdminWorkLog($dataInfo->id, 'why_choose_us', $message);
                DB::commit();
                return response()->json($this->successResponse($message, null, null), 200);
            } else {
                DB::rollBack();
                return response()->json($this->warningResponse('Failed to change status.', null, null), 200);
            }
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Admin', 'WhyChooseUsController', 'changeStatus', substr($err, 0, 1000));
            DB::commit();
            return response()->json($this->errorResponse('Server Errors Occur. Please Try Again.', url()->previous(), null), 200);
        }
    }
}

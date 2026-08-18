<?php

namespace App\Http\Controllers\Website;

use Exception;
use App\Traits\SystemTrait;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use App\Models\NewsletterSubscriber;
use Illuminate\Routing\Controller as BaseController;

class NewsletterController extends BaseController
{
    use SystemTrait;

    public function subscribe(Request $request): JsonResponse
    {
        $request->validate([
            'email' => 'required|email',
        ]);

        DB::beginTransaction();
        try {
            $subscriber = NewsletterSubscriber::withTrashed()->firstOrNew(['email' => $request->email]);
            $subscriber->email = $request->email;
            $subscriber->status = 'Active';
            $subscriber->deleted_at = null;
            $subscriber->save();

            DB::commit();
            $message = 'Thank you for subscribing.';
            return response()->json($this->successResponse($message, null, null), 200);
        } catch (Exception $err) {
            DB::rollBack();
            $this->storeSystemError('Website', 'NewsletterController', 'subscribe', substr($err->getMessage(), 0, 1000));
            $message = 'Server error occurred. Please try again.';
            return response()->json($this->errorResponse($message, null, null), 200);
        }
    }
}

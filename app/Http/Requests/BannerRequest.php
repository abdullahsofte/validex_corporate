<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class BannerRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     *
     * @return bool
     */
    public function authorize()
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, mixed>
     */
    public function rules()
    {
        // NOTE: both the create ("admin.banner.store") and update ("admin.banner.update")
        // routes are registered as Route::post(...) with no _method spoofing, so
        // $this->method() is always "POST" for both. Distinguish by route name instead,
        // otherwise the update request would also require re-uploading the image every time.
        $isUpdate = $this->routeIs('*.update') || in_array($this->method(), ['PATCH', 'PUT']);

        return [
            'banner' => $isUpdate ? "nullable|image" : "required|image",
            'title' => "required|string",
            'description' => "required|string",
            'url_type' => "string",
            'banner_type' => "nullable|string",
            'target_url' => "string",
        ];
    }
}

<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class SliderRequest extends FormRequest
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
        // NOTE: both the create ("admin.slider.store") and update ("admin.slider.update")
        // routes are registered as Route::post(...) with no _method spoofing, so
        // $this->method() is always "POST" for both. Distinguish by route name instead,
        // otherwise the update request would also require re-uploading the image every time.
        $isUpdate = $this->routeIs('*.update') || in_array($this->method(), ['PATCH', 'PUT']);

        return [
            'slider' => $isUpdate ? "nullable|file|mimes:jpeg,png,jpg|max:10048" : "required|file|mimes:jpeg,png,jpg|max:10048",
            'title' => "required|string",
            'description' => "nullable|string",
            'url_type' => "nullable|string",
            'button_link' => "nullable|string",
            'button_text' => "nullable|string",
            'button_link2' => "nullable|string",
            'button_text2' => "nullable|string",
            'sorting' => "nullable|integer",
        ];
    }
    public function messages()
    {
        return [
            // 'name.required'=>'Please Enter Role Name',
            // 'name.unique'=>'Role Name Already Exists',
        ];
    }
}

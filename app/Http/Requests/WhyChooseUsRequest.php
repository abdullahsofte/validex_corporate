<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class WhyChooseUsRequest extends FormRequest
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
        switch ($this->method()) {
            case 'POST':
                return [
                    'icon' => 'nullable|file|image|mimes:jpeg,png,jpg,gif,svg,webp|max:2048',
                    'title' => 'required|string|max:255',
                    'description' => 'nullable|string|max:1000',
                    'sorting' => 'nullable|integer',
                ];
                break;

            case 'PATCH':
            case 'PUT':
                return [
                    'icon' => 'nullable|file|image|mimes:jpeg,png,jpg,gif,svg,webp|max:2048',
                    'title' => 'required|string|max:255',
                    'description' => 'nullable|string|max:1000',
                    'sorting' => 'nullable|integer',
                ];
                break;
        }
    }
}

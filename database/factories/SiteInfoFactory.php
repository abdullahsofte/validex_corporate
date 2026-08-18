<?php

namespace Database\Factories;

use App\Models\SiteInfo;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\SiteInfo>
 */
class SiteInfoFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */

     protected $model = SiteInfo::class;

    public function definition()
    {
        return [
            'name' => 'Corporate Website',
            'address' => 'Mirpur 2, Dhaka',
            'phone' => '+8801965656380',
            'email' => 'info@gmail.com',
            'logo' => 'frontend/images/logo-1.png',
            'facebook_url' => 'https://www.facebook.com',
            'twitter_url' => 'https://twitter.com',
            'linkedin_url' => 'https://bd.linkedin.com',
            'instagram_url' => 'https://www.instagram.com',
            'favicon' => 'frontend/images/logo-1.png',

        ];
    }
}

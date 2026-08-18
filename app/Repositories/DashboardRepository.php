<?php

namespace App\Repositories;

use App\Models\Blog;
use App\Models\Brand;
use App\Models\Product;
use App\Models\Service;
use App\Models\Category;
use App\Models\ContactUs;
use App\Models\Industry;
use App\Models\Project;
use App\Models\ServiceRequest;
use App\Interfaces\DashboardInterface;

class DashboardRepository implements DashboardInterface
{
    protected $product;

    public function __construct(
        Product $product
        )
    {

        $this->product = $product;
    }



    public function products()
    {
        return $this->product->whereNull('deleted_at');
    }

    public function categories()
    {
        return Category::whereNull('deleted_at');
    }

    public function brands()
    {
        return Brand::whereNull('deleted_at');
    }

    public function blogs()
    {
        return Blog::whereNull('deleted_at');
    }

    public function industries()
    {
        return Industry::whereNull('deleted_at');
    }

    public function services()
    {
        return Service::whereNull('deleted_at');
    }

    public function projects()
    {
        return Project::whereNull('deleted_at');
    }

    public function contactEnquiries()
    {
        return ContactUs::whereNull('deleted_at');
    }

    public function serviceRequests()
    {
        return ServiceRequest::whereNull('deleted_at');
    }
}

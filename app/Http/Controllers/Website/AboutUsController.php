<?php

namespace App\Http\Controllers\Website;

use Illuminate\Routing\Controller as BaseController;
use App\Repositories\BlogRepository;
use App\Repositories\ClientRepository;
use Illuminate\Http\JsonResponse;
use App\Traits\SystemTrait;
use Illuminate\View\View;

class AboutUsController extends BaseController
{
    use SystemTrait;
    protected $blogRepository, $clientRepository;

    public function __construct(BlogRepository $blogRepository, ClientRepository $clientRepository)
    {
        $this->blogRepository = $blogRepository;
        $this->clientRepository = $clientRepository;
    }

    public function aboutUs():View
    {
        $blogInfo = $this->blogRepository->findBySlugAndType('about-us', 'Content');
        $clientList = $this->clientRepository->activeList();
        return view('website.pages.about_us', compact('blogInfo', 'clientList'));
    }
    public function privacyPolicy():View
    {
        $blogInfo = $this->blogRepository->findBySlugAndType('privacy-policy', 'Content');
        return view('website.pages.privacy_policy', compact('blogInfo'));
    }

    public function disclaimer():View
    {
        $blogInfo = $this->blogRepository->findBySlugAndType('disclaimer', 'Content');
        return view('website.pages.disclaimer', compact('blogInfo'));
    }
}

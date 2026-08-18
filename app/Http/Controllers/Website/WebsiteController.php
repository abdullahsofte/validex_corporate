<?php

namespace App\Http\Controllers\Website;

use Exception;
use App\Models\Blog;
use App\Models\Brand;
use App\Models\Product;
use App\Models\Category;
use Illuminate\View\View;
use App\Models\FooterMenu;
use App\Models\VisitorLog;
use App\Traits\SystemTrait;
// use App\Repositories\ProductRepository;
use Illuminate\Http\Request;
use App\Services\ProductService;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\DB;
use App\Repositories\BlogRepository;
use App\Repositories\BrandRepository;
use App\Repositories\BannerRepository;
use App\Repositories\SliderRepository;
use App\Repositories\CategoryRepository;
use App\Repositories\ClientRepository;
use App\Repositories\IndustryRepository;
use App\Repositories\ProjectRepository;
use App\Repositories\ServiceCategoryRepository;
use App\Repositories\ServiceRepository;
use App\Repositories\SupportRepository;
use App\Repositories\WhyChooseUsRepository;
use App\Repositories\AboutUsRepository;
use Illuminate\Routing\Controller as BaseController;

class WebsiteController extends BaseController
{
    /**
     * Homepage data for website
     *
     * @return void
     */
    use SystemTrait;

    protected $productService,
        $categoryRepository,
        $brandRepository,
        $sliderRepository,
        $blogRepository,
        $bannerRepository,
        $serviceRepository,
        $projectRepository,
        $clientRepository,
        $industriesRepository,
        $serviceCategoryRepository,
        $supportRepository,
        $whyChooseUsRepository,
        $aboutUsRepository;

    public function __construct(
        CategoryRepository $categoryRepository,
        BrandRepository $brandRepository,
        SliderRepository $sliderRepository,
        ProductService $productService,
        BlogRepository $blogRepository,
        BannerRepository $bannerRepository,
        ProjectRepository $projectRepository,
        IndustryRepository $industriesRepository,
        ServiceRepository $serviceRepository,
        ClientRepository $clientRepository,
        ServiceCategoryRepository $serviceCategoryRepository,
        SupportRepository $supportRepository,
        WhyChooseUsRepository $whyChooseUsRepository,
        AboutUsRepository $aboutUsRepository
    ) {
        $this->categoryRepository = $categoryRepository;
        // $this->productRepository = $productRepository;
        $this->brandRepository = $brandRepository;
        $this->sliderRepository = $sliderRepository;
        $this->productService = $productService;
        $this->blogRepository = $blogRepository;
        $this->bannerRepository = $bannerRepository;
        $this->serviceRepository = $serviceRepository;
        $this->projectRepository = $projectRepository;
        $this->industriesRepository = $industriesRepository;
        $this->clientRepository = $clientRepository;
        $this->serviceCategoryRepository = $serviceCategoryRepository;
        $this->supportRepository = $supportRepository;
        $this->whyChooseUsRepository = $whyChooseUsRepository;
        $this->aboutUsRepository = $aboutUsRepository;
    }
    public function index(): View
    {
        $sliderList = $this->sliderRepository->activeList();
        $bannerSmall = $this->bannerRepository->smallBannerList();
        $bannerLarge = $this->bannerRepository->largeBannerList();
        $categoryList = $this->categoryRepository->mainCategories();
        // dd($categoryList);
        $projectList = $this->projectRepository->activeList();
        $industriesList = $this->industriesRepository->activeList();
        $clientList = $this->clientRepository->activeList();
        $randomProducts = $this->productService->latestProduct();

        $brandList = $this->brandRepository->activeList();
        $serviceCategoryList = $this->serviceCategoryRepository->activeList();
        $serviceList = $this->serviceRepository->activeList();
        $supportList = $this->supportRepository->activeList();
        $whyChooseUsList = $this->whyChooseUsRepository->activeList();
        $aboutUs = $this->aboutUsRepository->findOne();
        return view('website.pages.home', compact('sliderList', 'clientList', 'industriesList', 'categoryList', 'projectList', 'bannerSmall', 'bannerLarge', 'randomProducts', 'brandList', 'serviceCategoryList', 'serviceList', 'supportList', 'whyChooseUsList', 'aboutUs'));
    }

    public function dynamicUrl(): View
    {
        $slug = request()->slug;
        try {
            $categoryInfo = $this->categoryRepository->findBySlugWithChilds($slug);

            if (!empty($categoryInfo)) {
                if ($categoryInfo->type === 'Main') {
                    return view('website.pages.categories', compact('categoryInfo'));
                }
                if ($categoryInfo->type === 'Sub') {
                    $childCategories = $categoryInfo->childs;
                    $filterChildId = request()->child;
                    if ($filterChildId) {
                        $products = Product::where('status', 'Active')
                            ->where('sub_category_id', $categoryInfo->id)
                            ->where('child_category_id', $filterChildId)
                            ->paginate(36);
                    } else {
                        $products = Product::where('status', 'Active')
                            ->where('sub_category_id', $categoryInfo->id)
                            ->paginate(36);
                    }
                    return view('website.pages.subcategories', compact('categoryInfo', 'childCategories', 'products', 'filterChildId'));
                }

                if ($categoryInfo->type === 'Child') {
                    $products = Product::where('status', 'Active')
                        ->where('child_category_id', $categoryInfo->id)
                        ->paginate(36);
                    return view('website.pages.child_categories', compact('categoryInfo', 'products'));
                }

                return view('website.pages.category_wise_products', compact('categoryInfo'));
            }

            // 2️⃣ Try Product
            $productInfo = $this->productService->getProductDetails($slug);

            if (!empty($productInfo)) {
                $productInfo->relatedProducts = $this->productService->relatedProductsByProdyct($productInfo);
                $productInfo->productImage = [];
                return view('website.pages.product_details', compact('productInfo'));
            }
            // 3️⃣ Nothing Found
            abort(404);
        } catch (Exception $err) {
            $this->storeSystemError('Website', 'WebsiteController', 'dynamicUrl', $err->getMessage());
            abort(404);
        }
    }


    public function productDetails(): View
    {
        try {

            $productInfo = $this->productService->getProductDetails(request()->slug);
            $productInfo->productImages = $this->productService->getProductImages($productInfo->product_id);
            return view('website.pages.product_details', compact('productInfo'));
        } catch (Exception $err) {
            $this->storeSystemError('Website', 'WebsiteController', 'productDetails', $err->getMessage());
            abort(404);
        }
    }


    // WebsiteController.php
    public function departmentsPage()
    {

     $categoryInfo = $this->categoryRepository->mainActiveList()->first();

        if (!$categoryInfo) {
            return redirect()->route('home');
        }

        return redirect($categoryInfo->url);
    }

    public function blogPage(): View
    {
        try {
            $blogInfo = $this->blogRepository->findBySlug(request()->slug);


            $relatedBlogs = Blog::where('type', $blogInfo->type)
                ->where('id', '!=', $blogInfo->id)
                ->where('status', 'Active')
                ->whereNull('deleted_at')
                ->latest()
                ->take(5)
                ->get();

            if ($blogInfo->type === 'Content') {
                return view('website.pages.content_page', compact('blogInfo', 'relatedBlogs'));
            } elseif ($blogInfo->type === 'Article') {
                return view('website.pages.blog_page', compact('blogInfo', 'relatedBlogs'));
            } else {
                return view('website.pages.blog_page', compact('blogInfo', 'relatedBlogs'));
            }
        } catch (Exception $err) {
            $this->storeSystemError('Website', 'WebsiteController', 'blogPage', $err->getMessage());
            abort(404);
        }
    }

    public function getChildCategories(): JsonResponse
    {

        try {
            $categoryInfo = $this->categoryRepository->findBySlugWithChilds(request()->slug);
            return response()->json($categoryInfo);
        } catch (Exception $err) {
            $this->storeSystemError('Website', 'WebsiteController', 'getChildCategories', $err->getMessage());
            abort(404);
        }
    }

    public function getCategorySection(): View
    {
        $categoryList = $this->categoryRepository->mainActiveList();
        return view('website.sections.category', compact('categoryList'));
    }
    public function getBrandSection(): View
    {
        if (request()->filled('limit'))
            $brandList = $this->brandRepository->brandList(request()->limit ?? 12);
        else
            $brandList = $this->brandRepository->activeList();

        return view('website.sections.brand', compact('brandList'));
    }
    public function getSliderSection(): View
    {
        $sliderList = $this->sliderRepository->activeList();
        return view('website.sections.slider', compact('sliderList'));
    }


    private function processDescriptions($productList, $type)
    {
        $count = 0;

        foreach ($productList as $key => $productInfo) {
            $fieldValue = $productInfo->{$type};

            if ($this->storeDescription($productInfo->id, 'products', $fieldValue, $type)) {
                echo "<h1 style='color:green;'>" . $productInfo->id . '=>' . $type . '=>' . $productInfo->title . "</h1>";
            } else {
                echo "<h1 style='color:red;'>" . $productInfo->id . '=>' . $type . '=>' . $productInfo->title . "</h1>";
            }

            $count++;
        }

        echo "Processed $count products for $type.<br>";
    }

    function loadChildCategory(): JsonResponse
    {

        $dataList = $this->categoryRepository->getChildCategories(request()->dataId);
        return response()->json($dataList);
    }


    public function projects()
    {
        $projectList = $this->projectRepository->activeList();
        return view('website.pages.project', compact('projectList'));
    }

    public function projectType($type)
    {
        $allowedTypes = ['Upcoming', 'Ongoing', 'Completed'];
        if (!in_array($type, $allowedTypes)) {
            abort(404);
        }

        $projectList = $this->projectRepository->activeList()->where('type', $type);
        $projectType = $type;

        return view('website.pages.project', compact('projectList', 'projectType'));
    }

    public function projectDetails()
    {
        $relatedProject = $this->projectRepository->activeList();
        $project = $this->projectRepository->findBySlug(request()->slug);
        return view('website.pages.project_details', compact('project', 'relatedProject'));
    }

    public function industries()
    {
        $industries = $this->industriesRepository->activeList();
        return view('website.pages.industries', compact('industries'));
    }

    public function industryDynamic($slug)
    {
        $industry = $this->industriesRepository->findBySlugOrNull($slug);

        if ($industry) {
            $industries = $this->industriesRepository->activeList();
            return view('website.pages.industries_details', compact('industry', 'industries'));
        }
        abort(404);
    }


    public function services()
    {
        $serviceList = $this->serviceRepository->activeList();
        return view('website.pages.services', compact('serviceList'));
    }
    public function serviceDynamic($slug)
    {
        // 1️⃣ Check if slug matches a category
        $category = $this->serviceCategoryRepository->findBySlugOrNull($slug);

        if ($category) {
            // Load category-wise services
            $services = $this->serviceRepository->serviceByCategory($category);

            return view('website.pages.service-category', [
                'category' => $category,
                'services' => $services
            ]);
        }

        // 2️⃣ Check if slug matches a service
        $service = $this->serviceRepository->findBySlugOrNull($slug);
        $currentKey = request()->segment(2);

        if ($service) {
            $serviceCategoryList = $this->serviceCategoryRepository->activeList();
            return view('website.pages.service-details', compact('service', 'serviceCategoryList', 'currentKey'));
        }
        // Nothing matched → 404
        abort(404);
    }


    public function storeVisitLog()
    {
        if (VisitorLog::create($this->getVisitorInfo(request())))
            return response()->json(['flag' => true, 'message' => 'Visitor Info Stored.'], 200);
        else
            return response()->json(['flag' => false, 'warningMessage' => 'Failed To Store Visitor Log.'], 200);
    }

    public function sitemap()
    {
        $pages = [
            route('sitemap.page', ['page' => 'category']),
            route('sitemap.page', ['page' => 'footer-menu']),
            route('sitemap.page', ['page' => 'article']),
            route('sitemap.page', ['page' => 'product']),
            route('sitemap.page', ['page' => 'brand']),
        ];
        return response()->view('sitemaps.sitemap', compact('pages'))->header('Content-Type', 'text/xml');
    }

    public function sitemapPage()
    {
        $pages = [];

        if (isset(request()->page)) {
            if (request()->page == 'category') {
                $categories = $this->categoryRepository->all();
                $pages = $categories->map(function ($data) {
                    $data->page = route('dynamicProductUrl', ['slug' => $data->slug]);
                    $data->lastmod = (!is_null($data->updated_at)) ? $data->updated_at->tz('UTC')->toAtomString() : $data->created_at->tz('UTC')->toAtomString();
                    $data->changefreq = 'weekly';
                    $data->priority = 0.8;

                    return $data;
                });
            }
            if (request()->page == 'footer-menu') {
                $menus = FooterMenu::whereNull('deleted_at')
                    ->where('status', 'Active')
                    ->whereNotNull('target_url')->orderBy('sorting', 'asc')->get();

                $pages = $menus->map(function ($data) {
                    $data->page = route('blog', ['slug' => $data->target_url]);
                    $data->lastmod = (!is_null($data->updated_at)) ? $data->updated_at->tz('UTC')->toAtomString() : $data->created_at->tz('UTC')->toAtomString();
                    $data->changefreq = 'monthly';
                    $data->priority = 0.6;

                    return $data;
                });
            }
            if (request()->page == 'article') {
                $articles = Blog::whereNull('deleted_at')
                    ->where('status', 'Active')
                    ->whereNotNull('slug')->orderBy('sorting', 'asc')->get();

                $pages = $articles->map(function ($data) {
                    $data->page = route('articles', ['slug' => $data->slug]);
                    $data->lastmod = (!is_null($data->updated_at)) ? $data->updated_at->tz('UTC')->toAtomString() : $data->created_at->tz('UTC')->toAtomString();
                    $data->changefreq = 'monthly';
                    $data->priority = 0.5;

                    return $data;
                });
            }
            if (request()->page == 'product') {
                $products = Product::whereNull('deleted_at')
                    ->where('status', 'Active')
                    ->whereNotNull('slug')->orderBy('sorting', 'asc')->get();

                $pages = $products->map(function ($data) {
                    $data->page = route('productDetails', ['slug' => $data->slug]);
                    $data->lastmod = (!is_null($data->updated_at)) ? $data->updated_at->tz('UTC')->toAtomString() : $data->created_at->tz('UTC')->toAtomString();
                    $data->changefreq = 'daily';
                    $data->priority = 0.9;

                    return $data;
                });
            }
            if (request()->page == 'brand') {
                $brandList = $this->brandRepository->activeList();

                $pages = $brandList->map(function ($data) {
                    $data->page = route('productDetails', ['slug' => $data->slug]);
                    $data->lastmod = (!is_null($data->updated_at)) ? $data->updated_at->tz('UTC')->toAtomString() : $data->created_at->tz('UTC')->toAtomString();
                    $data->changefreq = 'daily';
                    $data->priority = 0.9;

                    return $data;
                });
            }
        }
        return response()->view('sitemaps.pages', compact('pages'))->header('Content-Type', 'text/xml');
    }

    public function searchProduct()
    {
        try {
            $products = $this->productService->searchProduct(request()->search);

            return view('website.pages.product_search', compact('products'));
        } catch (Exception $err) {

            $this->storeSystemError('Website', 'WebsiteController', 'getChildCategories', $err->getMessage());

            abort(404);
        }
    }

    public function support()
    {
        $supportList = $this->supportRepository->activeList();

        return view('website.pages.support', compact('supportList'));
    }
    public function supportdetails($slug)
    {
        $support = $this->supportRepository->findBySlug($slug);
        $supportList = $this->supportRepository->activeList();

        return view('website.pages.support-details', compact('supportList', 'support'));
    }

    public function blog()
    {
        $articles = $this->blogRepository
            ->list()
            ->with(['staffInfo'])
            ->whereIn('type', ['Blog', 'Events', 'News'])
            ->orderBy('sorting', 'asc')
            ->paginate(16);

        return view('website.pages.blog', compact('articles'));
    }

    public function articleTransfer()
    {
        // Save the current connection name
        $currentConnection = DB::getDefaultConnection();

        // Switch to the old database connection
        DB::setDefaultConnection('mysqlold');

        $articles = DB::table('articles')->get();

        // Switch back to the main database connection
        DB::setDefaultConnection($currentConnection);

        foreach ($articles as $articleInfo) {
            $blogInfo = new Blog();
            $blogInfo->title = $articleInfo->title;
            $blogInfo->slug = $articleInfo->slug;
            $blogInfo->image = $articleInfo->image;
            $blogInfo->meta_title = $articleInfo->meta_title;
            $blogInfo->meta_keywords = $articleInfo->meta_keywords;
            $blogInfo->meta_description = $articleInfo->meta_description;
            $blogInfo->type = 'Article';
            $blogInfo->status = 'Active';
            $blogInfo->created_at = now();

            if ($blogInfo->save()) {
                if ($this->storeDescription($blogInfo->id, 'blogs', $articleInfo->description, $type = null)) {
                    echo "<h1 style='color:green;'>" . $blogInfo->id . '=>' . $type . '=>' . $blogInfo->title . "</h1>";
                } else {
                    echo "<h1 style='color:red;'>" . $blogInfo->id . '=>' . $type . '=>' . $blogInfo->title . "</h1>";
                }
            }
        }
    }

    public function popularProducts()
    {
        try {
            $products = $this->productService->popularProducts();

            return view('website.pages.popular_products', compact('products'));
        } catch (Exception $err) {
            dd($err);
            $this->storeSystemError('Website', 'WebsiteController', 'popularProducts', $err->getMessage());
            abort(404);
        }
    }

    public function recentSoldItems()
    {
        try {
            $products = $this->productService->popularProducts();

            return view('website.pages.recent_sold_products', compact('products'));
        } catch (Exception $err) {
            dd($err);
            $this->storeSystemError('Website', 'WebsiteController', 'recentSoldItems', $err->getMessage());
            abort(404);
        }
    }

    public function specialProducts()
    {
        try {
            $products = $this->productService->specialProducts();

            return view('website.pages.special_products', compact('products'));
        } catch (Exception $err) {
            dd($err);
            $this->storeSystemError('Website', 'WebsiteController', 'specialProducts', $err->getMessage());
            abort(404);
        }
    }

    public function offersProducts()
    {
        try {
            $products = $this->productService->offersProducts();

            return view('website.pages.offer_products', compact('products'));
        } catch (Exception $err) {
            dd($err);
            $this->storeSystemError('Website', 'WebsiteController', 'offersProducts', $err->getMessage());
            abort(404);
        }
    }

    public function productCatalog(): View
    {
        $query = Product::where('status', 'Active');

        if (request()->filled('category')) {
            $query->where('category_id', request()->category);
        }
        if (request()->filled('brand')) {
            $query->where('brand_id', request()->brand);
        }
        if (request()->filled('q')) {
            $search = request()->q;
            $query->where(function ($sub) use ($search) {
                $sub->where('name', 'like', '%' . $search . '%')
                    ->orWhere('short_description', 'like', '%' . $search . '%');
            });
        }

        $products = $query->with(['brand', 'category'])->latest('id')->paginate(12)->withQueryString();

        $categoryList = $this->categoryRepository->mainActiveList();
        $brandList = $this->brandRepository->activeList();

        return view('website.pages.products', compact('products', 'categoryList', 'brandList'));
    }

    public function allBrands()
    {
        try {
            $brandList = $this->brandRepository->activeList();

            return view('website.pages.all_brands', compact('brandList'));
        } catch (Exception $err) {
            dd($err);
            $this->storeSystemError('Website', 'WebsiteController', 'allBrands', $err->getMessage());
            abort(404);
        }
    }

    public function termsConditon()
    {
        $blogInfo = $this->blogRepository->findBySlugAndType('terms-conditions', 'Content');

        return view('website.pages.terms_condition', compact('blogInfo'));
    }
}

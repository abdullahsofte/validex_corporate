<?php


use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Artisan;
use App\Http\Controllers\Website\AboutUsController;
use App\Http\Controllers\Website\WebsiteController;
use App\Http\Controllers\Website\ContactUsController;
use App\Http\Controllers\Website\ServiceRequestController;
use App\Http\Controllers\Website\NewsletterController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

// for system clear

Route::get('/system-clear', function() {
    Artisan::call('cache:clear');
    Artisan::call('route:clear');
    Artisan::call('config:clear');
    Artisan::call('view:clear');
    Artisan::call('clear-compiled');
    Artisan::call('optimize:clear');
    Artisan::call('storage:link');
    session()->flush('message','System Updated Successfully.');
    return redirect()->route('home');
});

// for websites end
Route::get('/', [WebsiteController::class, 'index'])->name('home');
Route::get('contact-us', [ContactUsController::class, 'contactUs'])->name('contactUs');
Route::post('/contact-us/store', [ContactUsController::class, 'store'])->name('contactUs.store');
// Roues/web.php
Route::get('/projects', [WebsiteController::class, 'projects'])->name('projects');
Route::get('/projects/{type}', [WebsiteController::class, 'projectType'])->name('projects.type');
Route::get('project/{slug}', [WebsiteController::class, 'projectDetails'])->name('projectDetails');

Route::get('/industries', [WebsiteController::class, 'industries'])->name('industries');
Route::get('/industries/{slug}', [WebsiteController::class, 'industryDynamic'])
    ->name('industry.dynamic');

Route::get('/solutions', [WebsiteController::class, 'services'])
    ->name('services');

Route::get('/solutions/{slug}', [WebsiteController::class, 'serviceDynamic'])
    ->name('services.dynamic');


Route::get('dealers', [WebsiteController::class, 'dealers'])->name('dealers');
Route::get('outlet-deals', [WebsiteController::class, 'outletDeals'])->name('outletDeals');
Route::get('online-catalog', [WebsiteController::class, 'onlineCatalog'])->name('onlineCatalog');

Route::get('sitemap.xml',[WebsiteController::class,'sitemap'])->name('sitemap');

Route::get('sitemap/{page}.xml',[WebsiteController::class,'sitemapPage'])->name('sitemap.page');

Route::get('popular-products',[WebsiteController::class,'popularProducts'])->name('popularProducts');

Route::get('recent-sold-items',[WebsiteController::class,'recentSoldItems'])->name('recentSoldItems');

Route::get('special-products',[WebsiteController::class,'specialProducts'])->name('specialProducts');

Route::get('offers-products',[WebsiteController::class,'offersProducts'])->name('offersProducts');

Route::get('brands',[WebsiteController::class,'allBrands'])->name('allBrands');

Route::get('products',[WebsiteController::class,'productCatalog'])->name('products.index');

Route::get('/disclaimer', [AboutUsController::class, 'disclaimer'])->name('disclaimer');

Route::post('/newsletter/subscribe', [NewsletterController::class, 'subscribe'])->name('newsletter.subscribe');

Route::get('all-departments',[WebsiteController::class,'departmentsPage'])->name('departmentsPage');

Route::get('/terms-conditions', [WebsiteController::class, 'termsConditon'])->name('terms-conditions');

Route::get('/request-for-services',[ServiceRequestController::class,'requestForServices'])->name('requestForServices');

Route::post('/request-for-services/store',[ServiceRequestController::class, 'store'])->name('requestForServices.store');
Route::get('/about-us', [AboutUsController::class, 'aboutUs'])->name('aboutUs');


Route::get('/privacy-policy', [AboutUsController::class, 'privacyPolicy'])->name('privacyPolicy');

Route::get('support',[WebsiteController::class,'support'])->name('support');
Route::get('support/{slug}',[WebsiteController::class,'supportdetails'])->name('supportdetails');

Route::get('blog',[WebsiteController::class,'blog'])->name('blog');
Route::get('{slug}',[WebsiteController::class,'blogPage'])->name('blog.details');
Route::get('articles/{slug}',[WebsiteController::class,'blogPage'])->name('article');

//for product filter by category
Route::post('/filter-products', [WebsiteController::class, 'productFilterByPrice'])->name('products.filter.by.price');

Route::post('/filter-products-for-category', [WebsiteController::class, 'productFilterByPriceForCategory'])->name('products.filter.by.price.category');

Route::post('/filter-products-by-category', [WebsiteController::class, 'productFilterByCategory'])->name('products.filter.by.category');

Route::post('/filter-products-by-brand', [WebsiteController::class, 'productFilterByBrand'])->name('products.filter.by.brand');
// for background calls start

Route::group(['prefix'=>'ajax','as'=>'ajax.'],function(){

    Route::get('child/categories',[WebsiteController::class,'getChildCategories'])->name('child.categories');

    Route::get('category/section',[WebsiteController::class,'getCategorySection'])->name('category.section');

    Route::get('brand/section',[WebsiteController::class,'getBrandSection'])->name('brand.section');

    Route::get('slider/section',[WebsiteController::class,'getSliderSection'])->name('slider.section');

    Route::get('child/categories',[WebsiteController::class,'getChildCategories'])->name('child.categories');

    Route::get('/load/child/category',[WebsiteController::class,'loadChildCategory'])->name('loadSubCategory');

    Route::get('/store/visitor/log',[WebsiteController::class,'storeVisitLog'])->name('storeVisitLog');

});

// for background calls end
Route::get('search/{search}',[WebsiteController::class,'searchProduct'])->name('productSearch');


Route::get('product/{slug}', [WebsiteController::class, 'productDetails'])->name('productDetails');
Route::get('{slug}', [WebsiteController::class, 'dynamicUrl'])->name('dynamicUrl');



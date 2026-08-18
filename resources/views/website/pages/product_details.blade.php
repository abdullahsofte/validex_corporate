@extends('website.layouts.tw')

@section('title', $productInfo->meta_title ?: $productInfo->name)
@section('description', $productInfo->meta_description ?: ($siteInfo->name . ' - ' . $productInfo->name))
@section('keyword', $productInfo->meta_key ?? '')
@section('body_class', 'page-product-detail')

@section('styles')
<style>
    body.page-product-detail { background-color: #0a0a0a; color: #ffffff; }
</style>
@endsection

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "primary-fixed": "#ffdf93",
                    "on-tertiary-fixed-variant": "#464747",
                    "on-error": "#ffffff",
                    "on-surface": "#1a1c1c",
                    "surface-tint": "#765b00",
                    "surface-container-highest": "#e2e2e2",
                    "secondary": "#5f5e5e",
                    "inverse-on-surface": "#f1f1f1",
                    "primary-fixed-dim": "#f5bf00",
                    "surface-container-high": "#e8e8e8",
                    "surface-container": "#eeeeee",
                    "tertiary-container": "#d0cfcf",
                    "secondary-fixed": "#e5e2e1",
                    "on-secondary-fixed": "#1c1b1b",
                    "tertiary": "#5e5e5e",
                    "on-primary": "#ffffff",
                    "surface-variant": "#e2e2e2",
                    "secondary-container": "#e2dfde",
                    "inverse-primary": "#f5bf00",
                    "surface-bright": "#f9f9f9",
                    "surface-container-low": "#f3f3f3",
                    "tertiary-fixed": "#e4e2e2",
                    "background": "#0a0a0a",
                    "error-container": "#ffdad6",
                    "primary": "#765b00",
                    "on-secondary-container": "#636262",
                    "outline": "#817660",
                    "inverse-surface": "#2f3131",
                    "error": "#ba1a1a",
                    "surface": "#f9f9f9",
                    "on-tertiary-fixed": "#1b1c1c",
                    "on-secondary-fixed-variant": "#474746",
                    "on-primary-container": "#6e5500",
                    "on-secondary": "#ffffff",
                    "outline-variant": "#d2c5ab",
                    "on-tertiary": "#ffffff",
                    "on-primary-fixed-variant": "#594400",
                    "on-error-container": "#93000a",
                    "on-background": "#1a1c1c",
                    "on-surface-variant": "#4f4632",
                    "secondary-fixed-dim": "#c8c6c5",
                    "surface-dim": "#dadada",
                    "primary-container": "#ffc810",
                    "on-tertiary-container": "#585858",
                    "tertiary-fixed-dim": "#c7c6c6",
                    "on-primary-fixed": "#241a00"
                },
                "borderRadius": {
                    "DEFAULT": "0.125rem",
                    "lg": "0.25rem",
                    "xl": "0.5rem",
                    "full": "0.75rem"
                },
                "spacing": {
                    "gutter": "24px",
                    "margin-desktop": "64px",
                    "max-width": "1440px",
                    "margin-mobile": "16px",
                    "unit": "4px"
                },
                "fontFamily": {
                    "body-lg": ["Hanken Grotesk"],
                    "label-mono": ["Geist"],
                    "display-lg": ["Montserrat"],
                    "headline-lg": ["Montserrat"],
                    "headline-md": ["Montserrat"],
                    "body-md": ["Hanken Grotesk"]
                },
                "fontSize": {
                    "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                    "label-mono": ["12px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "500"}],
                    "display-lg": ["64px", {"lineHeight": "72px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                    "headline-lg": ["40px", {"lineHeight": "48px", "letterSpacing": "-0.01em", "fontWeight": "700"}],
                    "headline-md": ["24px", {"lineHeight": "32px", "fontWeight": "600"}],
                    "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}]
                }
            }
        }
    }
</script>
@endsection

@section('content')

@php
    $galleryImages = collect($productInfo->productImages ?? []);
    if ($galleryImages->isEmpty()) {
        $galleryImages = collect($productInfo->productImage ?? []);
    }
    $firstImage = $galleryImages->first();
    $mainImage = ($firstImage->image ?? null) ?: ($productInfo->thumbnail ?: '');

    $relatedProducts = $productInfo->relatedProducts
        ?? \App\Models\Product::where('status', 'Active')
            ->where('category_id', $productInfo->category_id)
            ->where('id', '!=', $productInfo->id)
            ->take(4)
            ->get();
@endphp


<!-- Background Layer for Icons -->
<div class="fixed inset-0 z-[-1] overflow-hidden pointer-events-none" id="bg-layer">
    <span class="material-symbols-outlined absolute text-6xl top-1/4 left-[10%] floating-icon transition-all duration-300 text-surface/5">settings</span>
    <span class="material-symbols-outlined absolute text-8xl top-2/3 right-[15%] floating-icon transition-all duration-300 text-surface/5">architecture</span>
    <span class="material-symbols-outlined absolute text-surface/5 text-9xl bottom-1/4 left-[30%] floating-icon transition-all duration-300">square_foot</span>
    <span class="material-symbols-outlined absolute text-7xl top-[15%] right-[25%] floating-icon transition-all duration-300 text-surface/5">precision_manufacturing</span>
    <span class="material-symbols-outlined absolute text-6xl bottom-[10%] right-[40%] floating-icon transition-all duration-300 text-surface/5">handyman</span>
</div>

<main class="relative">

    {{-- Breadcrumb --}}
    <section class="px-margin-mobile md:px-margin-desktop py-6 w-full max-w-max-width mx-auto">
        <nav class="flex items-center gap-2 font-label-mono text-surface-variant uppercase tracking-widest text-[10px] flex-wrap">
            <a class="hover:text-inverse-primary transition-colors" href="{{ route('home') }}">Home</a>
            <span class="material-symbols-outlined text-[14px]">chevron_right</span>
            <a class="hover:text-inverse-primary transition-colors" href="{{ route('products.index') }}">Products</a>
            @if ($productInfo->category)
                <span class="material-symbols-outlined text-[14px]">chevron_right</span>
                <a class="hover:text-inverse-primary transition-colors" href="{{ $productInfo->category->url }}">{{ $productInfo->category->name }}</a>
            @endif
            @if ($productInfo->subCategory)
                <span class="material-symbols-outlined text-[14px]">chevron_right</span>
                <a class="hover:text-inverse-primary transition-colors" href="{{ $productInfo->subCategory->url }}">{{ $productInfo->subCategory->name }}</a>
            @endif
            <span class="material-symbols-outlined text-[14px]">chevron_right</span>
            <span class="text-inverse-primary font-bold">{{ $productInfo->name }}</span>
        </nav>
    </section>

    {{-- Product Hero --}}
    <section class="px-margin-mobile md:px-margin-desktop py-6 md:py-12 w-full max-w-max-width mx-auto relative">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-gutter items-start">

            {{-- Left: Image Section --}}
            <div class="lg:col-span-7 relative">
                <div class="bg-inverse-surface p-4 md:p-8 border border-outline/20 hard-shadow relative z-10 overflow-hidden">
                    <div class="absolute top-0 left-0 w-24 h-1 bg-inverse-primary"></div>
                    @if ($mainImage)
                        <img id="mainProductImage" class="w-full aspect-[4/3] object-cover grayscale-[20%] hover:grayscale-0 transition-all duration-700 bg-on-surface" src="{{ $mainImage }}" alt="{{ $productInfo->name }}" onerror="this.style.display='none'">
                    @else
                        <div class="w-full aspect-[4/3] flex items-center justify-center bg-on-surface text-surface-variant">
                            <span class="material-symbols-outlined text-6xl">image</span>
                        </div>
                    @endif

                    @if ($galleryImages->count() > 1)
                        <div class="mt-6 flex gap-3 overflow-x-auto hide-scrollbar">
                            @foreach ($galleryImages as $img)
                                @if ($img->image)
                                    <button type="button" class="thumb-btn shrink-0 w-20 h-20 border border-outline/30 overflow-hidden" data-full="{{ $img->image }}">
                                        <img src="{{ $img->image }}" alt="{{ $img->alt_name ?: $productInfo->name }}" class="w-full h-full object-cover" onerror="this.parentElement.style.display='none'">
                                    </button>
                                @endif
                            @endforeach
                        </div>
                    @endif
                </div>
                <div class="absolute -bottom-8 -right-8 w-48 h-48 technical-grid-pattern opacity-20 -z-10 hidden lg:block"></div>
            </div>

            {{-- Right: Content Section --}}
            <div class="lg:col-span-5 flex flex-col gap-8">
                <div>
                    <div class="flex items-center gap-3 mb-4 flex-wrap">
                        @if ($productInfo->brand)
                            <span class="text-surface-variant font-label-mono text-[10px] uppercase tracking-widest border border-outline/30 px-2 py-1 flex items-center gap-1"><span class="material-symbols-outlined text-[12px]">verified</span> {{ $productInfo->brand->name }}</span>
                        @endif
                        @if ($productInfo->category)
                            <span class="text-surface-variant font-label-mono text-[10px] uppercase tracking-widest border border-outline/30 px-2 py-1 flex items-center gap-1"><span class="material-symbols-outlined text-[12px]">category</span> {{ $productInfo->category->name }}</span>
                        @endif
                    </div>
                    <h1 class="font-display-lg text-[36px] leading-tight md:text-display-lg text-surface mb-6">{{ $productInfo->name }}</h1>
                    @if ($productInfo->meta_description)
                        <p class="font-body-lg text-surface-variant leading-relaxed mb-6">{{ $productInfo->meta_description }}</p>
                    @endif

                    @if ($productInfo->productRatting && $productInfo->productRatting->count())
                        @php $avgRating = round($productInfo->productRatting->avg('rating')); @endphp
                        <div class="flex items-center gap-2 mb-2">
                            <div class="flex gap-0.5 text-inverse-primary">
                                @for ($i = 1; $i <= 5; $i++)
                                    <span class="material-symbols-outlined text-[18px]" style="font-variation-settings: 'FILL' {{ $i <= $avgRating ? 1 : 0 }};">star</span>
                                @endfor
                            </div>
                            <span class="font-label-mono text-[11px] text-surface-variant">({{ $productInfo->productRatting->count() }} reviews)</span>
                        </div>
                    @endif
                </div>

                <div class="flex flex-col gap-4">
                    <a href="{{ route('requestForServices') }}"
                        class="bg-inverse-primary text-on-primary-fixed w-full py-5 font-display-lg text-lg uppercase tracking-widest font-bold hard-shadow hover:bg-inverse-primary/90 transition-all flex justify-between items-center px-8 group rounded-sm">
                        Request Technical Quote
                        <span
                            class="material-symbols-outlined group-hover:translate-x-2 transition-transform">arrow_forward</span>
                    </a>
                    <div class="grid grid-cols-2 gap-4">
                        <a href="#tech-specs-tabs"
                            class="border-2 border-surface text-surface w-full py-4 font-label-mono text-sm uppercase tracking-widest font-bold hover:bg-surface hover:text-on-surface transition-all rounded-sm flex items-center justify-center">
                            View Engineering Specs
                        </a>
                        <a class="border-2 border-[#25D366] text-[#25D366] w-full py-4 font-label-mono text-sm uppercase tracking-widest font-bold hover:bg-[#25D366] hover:text-on-primary-fixed transition-all rounded-sm flex items-center justify-center gap-2"
                            href="https://wa.me/1234567890" target="_blank">
                            <span class="material-symbols-outlined">chat</span>
                            WhatsApp Expert
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- Tabbed Interface --}}
    <section class="bg-on-surface py-0 border-y border-outline/20 mt-12" id="tech-specs-tabs">
        <div class="w-full">
            <div class="bg-inverse-surface border-b border-outline/30 overflow-x-auto hide-scrollbar sticky top-20 z-40">
                <div class="flex items-center px-margin-mobile md:px-margin-desktop min-w-max mx-auto max-w-max-width">
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2 active" data-tab="overview" type="button">
                        <span class="material-symbols-outlined text-[18px]">description</span> Overview
                    </button>
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2" data-tab="specs" type="button">
                        <span class="material-symbols-outlined text-[18px]">straighten</span> Specifications
                    </button>
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2" data-tab="features" type="button">
                        <span class="material-symbols-outlined text-[18px]">star</span> Key Features
                    </button>
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2" data-tab="includes" type="button">
                        <span class="material-symbols-outlined text-[18px]">inventory_2</span> Includes
                    </button>
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2" data-tab="accessories" type="button">
                        <span class="material-symbols-outlined text-[18px]">construction</span> Accessories
                    </button>
                    <button class="tab-btn px-6 py-5 font-label-mono text-xs uppercase tracking-widest font-bold text-surface-variant hover:text-surface flex items-center gap-2" data-tab="review" type="button">
                        <span class="material-symbols-outlined text-[18px]">reviews</span> Reviews
                    </button>
                </div>
            </div>

            <div class="px-margin-mobile md:px-margin-desktop py-16 w-full max-w-max-width mx-auto min-h-[300px]">

                <div class="tab-content active" id="tab-overview">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">Product Overview</h2>
                    @forelse ($productInfo->descriptions as $description)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4 font-body-md text-surface-variant leading-relaxed">
                            {!! $description->details_segment !!}
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md">Detailed overview for this product is being prepared. Please <a href="{{ route('contactUs') }}" class="text-inverse-primary underline">contact us</a> for more information.</p>
                    @endforelse
                </div>

                <div class="tab-content" id="tab-specs">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">Technical Specifications</h2>
                    @forelse ($productInfo->specifications as $spec)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4 font-body-md text-surface-variant leading-relaxed">
                            {!! $spec->details_segment !!}
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md">Specification details for this product are being finalized. Please <a href="{{ route('contactUs') }}" class="text-inverse-primary underline">contact us</a> for full technical data.</p>
                    @endforelse
                </div>

                <div class="tab-content" id="tab-features">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">Key Features</h2>
                    @forelse ($productInfo->features as $feature)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4 font-body-md text-surface-variant leading-relaxed">
                            {!! $feature->details_segment !!}
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md">Feature details for this product are coming soon.</p>
                    @endforelse
                </div>

                <div class="tab-content" id="tab-includes">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">What's Included</h2>
                    @forelse ($productInfo->includes as $include)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4 font-body-md text-surface-variant leading-relaxed">
                            {!! $include->details_segment !!}
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md">Package contents will be confirmed at quote stage.</p>
                    @endforelse
                </div>

                <div class="tab-content" id="tab-accessories">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">Available Accessories</h2>
                    @forelse ($productInfo->accessories as $accessory)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4 font-body-md text-surface-variant leading-relaxed">
                            {!! $accessory->details_segment !!}
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md">No optional accessories listed for this product yet.</p>
                    @endforelse
                </div>

                <div class="tab-content" id="tab-review">
                    <h2 class="font-headline-lg text-headline-lg text-surface mb-8 uppercase tracking-tighter">Client Reviews</h2>
                    @forelse ($productInfo->productRatting as $review)
                        <div class="bg-inverse-surface border border-outline/30 p-8 mb-4">
                            <div class="flex gap-1 text-inverse-primary mb-4">
                                @for ($i = 1; $i <= 5; $i++)
                                    <span class="material-symbols-outlined" style="font-variation-settings: 'FILL' {{ $i <= $review->rating ? 1 : 0 }};">star</span>
                                @endfor
                            </div>
                            @if ($review->review)
                                <p class="font-body-md text-surface-variant mb-2">"{{ $review->review }}"</p>
                            @endif
                            <p class="font-label-mono text-surface text-xs uppercase tracking-widest font-bold">Verified Customer &bull; {{ optional($review->created_at)->format('M Y') }}</p>
                        </div>
                    @empty
                        <p class="text-surface-variant font-body-md mb-6">No reviews yet for this product.</p>
                    @endforelse
                </div>

            </div>
        </div>
    </section>

    {{-- Related Products --}}
    @if ($relatedProducts && $relatedProducts->count())
        <section class="py-16 md:py-24 bg-on-surface border-t border-outline/20 overflow-hidden relative">
            <div class="px-margin-mobile md:px-margin-desktop w-full max-w-max-width mx-auto">
                <h2 class="font-headline-lg uppercase text-surface tracking-widest mb-12">Similar Engineering Solutions</h2>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-gutter">
                    @foreach ($relatedProducts as $related)
                        <a href="{{ route('productDetails', $related->slug) }}" class="bg-inverse-surface border border-outline/30 p-6 group hover:border-inverse-primary transition-all block">
                            <div class="aspect-square mb-6 overflow-hidden bg-on-surface">
                                @if ($related->thumbnail)
                                    <img alt="{{ $related->name }}" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all duration-500" src="{{ $related->thumbnail }}" onerror="this.style.display='none'">
                                @else
                                    <div class="w-full h-full flex items-center justify-center text-surface-variant">
                                        <span class="material-symbols-outlined text-4xl">image</span>
                                    </div>
                                @endif
                            </div>
                            <h4 class="font-headline-md text-base uppercase mb-4 text-surface group-hover:text-inverse-primary transition-colors">{{ $related->name }}</h4>
                            <span class="flex items-center gap-2 text-xs font-bold uppercase tracking-widest text-inverse-primary group-hover:gap-4 transition-all">View Product <span class="material-symbols-outlined text-sm">arrow_forward</span></span>
                        </a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Sticky CTA Bar --}}
    <div class="fixed bottom-0 left-0 w-full bg-inverse-surface text-surface z-40 transform translate-y-full transition-transform duration-500 border-t border-inverse-primary" id="sticky-bar">
        <div class="px-margin-mobile md:px-margin-desktop w-full max-w-max-width mx-auto h-20 flex items-center justify-between gap-4">
            <p class="hidden md:block font-headline-md text-sm uppercase font-bold text-inverse-primary truncate">{{ $productInfo->name }}</p>
            <a class="bg-inverse-primary text-on-primary-fixed px-10 h-12 flex items-center justify-center font-bold uppercase tracking-widest text-xs hover:bg-inverse-primary/90 transition-all w-full sm:w-auto rounded-sm" href="{{ route('contactUs') }}">Request a Quote</a>
        </div>
    </div>

</main>

@endsection

@section('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function () {
        // Tab switching
        var tabBtns = document.querySelectorAll('.tab-btn');
        var tabContents = document.querySelectorAll('.tab-content');
        tabBtns.forEach(function (btn) {
            btn.addEventListener('click', function () {
                tabBtns.forEach(function (b) { b.classList.remove('active'); });
                tabContents.forEach(function (c) { c.classList.remove('active'); });
                btn.classList.add('active');
                var tabId = btn.getAttribute('data-tab');
                var target = document.getElementById('tab-' + tabId);
                if (target) target.classList.add('active');
            });
        });

        // Gallery thumbnails
        var mainImage = document.getElementById('mainProductImage');
        document.querySelectorAll('.thumb-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var full = btn.getAttribute('data-full');
                if (mainImage && full) mainImage.src = full;
            });
        });

        // Sticky CTA reveal
        var stickyBar = document.getElementById('sticky-bar');
        if (stickyBar) {
            window.addEventListener('scroll', function () {
                if (window.scrollY > 800) {
                    stickyBar.classList.remove('translate-y-full');
                } else {
                    stickyBar.classList.add('translate-y-full');
                }
            });
        }

        // Background icon mouse tracking
        document.addEventListener('mousemove', function (e) {
            document.querySelectorAll('.floating-icon').forEach(function (icon) {
                var rect = icon.getBoundingClientRect();
                var iconX = rect.left + rect.width / 2;
                var iconY = rect.top + rect.height / 2;
                var distX = e.clientX - iconX;
                var distY = e.clientY - iconY;
                var distance = Math.sqrt(distX * distX + distY * distY);
                if (distance < 250 && distance > 0) {
                    var moveX = -(distX / distance) * 15;
                    var moveY = -(distY / distance) * 15;
                    icon.style.transform = 'translate(' + moveX + 'px, ' + moveY + 'px) scale(1.1)';
                    icon.classList.add('text-inverse-primary/30');
                    icon.classList.remove('text-surface/5');
                } else {
                    icon.style.transform = 'translate(0px, 0px) scale(1)';
                    icon.classList.remove('text-inverse-primary/30');
                    icon.classList.add('text-surface/5');
                }
            });
        });
    });
</script>
@endsection

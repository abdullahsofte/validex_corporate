@extends('website.layouts.tw')

@section('title', 'Products')
@section('description', $siteInfo->name . ' product catalogue - precision-engineered machinery, equipment and certified industrial spare parts.')
@section('body_class', 'page-products')

@section('tailwind_config')
<script id="tailwind-config">
  tailwind.config = {
    darkMode: "class",
    theme: {
      extend: {
        "colors": {
                "on-surface": "#1a1c1c",
                "error": "#ba1a1a",
                "secondary": "#5f5e5e",
                "surface-variant": "#e2e2e2",
                "primary-fixed": "#ffdf93",
                "on-tertiary-fixed": "#1b1c1c",
                "on-primary-fixed-variant": "#594400",
                "inverse-surface": "#2f3131",
                "on-background": "#1a1c1c",
                "inverse-on-surface": "#f1f1f1",
                "surface": "#f9f9f9",
                "on-primary": "#ffffff",
                "on-tertiary": "#ffffff",
                "on-surface-variant": "#4f4632",
                "on-error": "#ffffff",
                "on-primary-container": "#6e5500",
                "surface-tint": "#765b00",
                "surface-container-high": "#e8e8e8",
                "surface-bright": "#f9f9f9",
                "on-tertiary-fixed-variant": "#464747",
                "on-primary-fixed": "#241a00",
                "outline-variant": "#d2c5ab",
                "on-secondary-fixed": "#1c1b1b",
                "surface-container-low": "#f3f3f3",
                "inverse-primary": "#f5bf00",
                "secondary-container": "#e2dfde",
                "on-secondary": "#ffffff",
                "tertiary": "#5e5e5e",
                "primary-fixed-dim": "#f5bf00",
                "on-secondary-fixed-variant": "#474746",
                "on-secondary-container": "#636262",
                "surface-dim": "#dadada",
                "secondary-fixed": "#e5e2e1",
                "primary": "#765b00",
                "tertiary-fixed": "#e4e2e2",
                "surface-container": "#eeeeee",
                "tertiary-fixed-dim": "#c7c6c6",
                "outline": "#817660",
                "tertiary-container": "#d0cfcf",
                "primary-container": "#ffc810",
                "on-tertiary-container": "#585858",
                "error-container": "#ffdad6",
                "secondary-fixed-dim": "#c8c6c5",
                "background": "#f9f9f9",
                "surface-container-lowest": "#ffffff",
                "on-error-container": "#93000a",
                "surface-container-highest": "#e2e2e2"
        },
        "borderRadius": {
                "DEFAULT": "0.125rem",
                "lg": "0.25rem",
                "xl": "0.5rem",
                "full": "0.75rem"
        },
        "spacing": {
                "margin-mobile": "16px",
                "unit": "4px",
                "gutter": "24px",
                "max-width": "1440px",
                "margin-desktop": "64px"
        },
        "fontFamily": {
                "headline-md": ["Montserrat"],
                "headline-lg": ["Montserrat"],
                "display-lg": ["Montserrat"],
                "body-lg": ["Hanken Grotesk"],
                "label-mono": ["Geist"],
                "headline-lg-mobile": ["Montserrat"],
                "body-md": ["Hanken Grotesk"]
        },
        "fontSize": {
                "headline-md": ["24px", {"lineHeight": "32px", "fontWeight": "600"}],
                "headline-lg": ["40px", {"lineHeight": "48px", "letterSpacing": "-0.01em", "fontWeight": "700"}],
                "display-lg": ["64px", {"lineHeight": "72px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                "label-mono": ["12px", {"lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "500"}],
                "headline-lg-mobile": ["32px", {"lineHeight": "40px", "fontWeight": "700"}],
                "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}]
        }
      },
    },
  }
</script>
@endsection

@section('content')

@php
    // categoryRepository->mainActiveList() returns a query builder (no ->get() chained
    // in the repository) - normalize defensively here without touching the controller.
    $categoryListItems = $categoryList instanceof \Illuminate\Database\Eloquent\Builder
        ? $categoryList->get()
        : collect($categoryList);
@endphp

<main class="min-h-screen technical-grid bg-on-surface/80">

    {{-- Header --}}
    <header class="pt-12 pb-8 px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto border-b border-outline/20">
        <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
            <div>
                <span class="font-label-mono text-label-mono text-inverse-primary uppercase tracking-widest block mb-2">// PRODUCT_CATALOG</span>
                <h1 class="font-display-lg text-headline-lg-mobile md:text-display-lg leading-none text-inverse-primary">Our Products</h1>
                <p class="text-surface-variant max-w-2xl mt-4">Precision-engineered machinery, laboratory equipment, and certified industrial spare parts from {{ $siteInfo->name }}.</p>
            </div>
            <div class="font-label-mono text-[12px] text-surface-variant uppercase tracking-widest">
                {{ $products->total() }} {{ \Illuminate\Support\Str::plural('product', $products->total()) }} found
            </div>
        </div>
    </header>

    <div class="max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop py-12 grid grid-cols-1 md:grid-cols-12 gap-gutter">

        {{-- Sidebar Filters --}}
        <aside class="md:col-span-3 space-y-8">

            {{-- Search --}}
            <form action="{{ route('products.index') }}" method="GET" class="flex">
                <input type="text" name="q" value="{{ request('q') }}" placeholder="Search products..." class="w-full bg-inverse-surface border border-outline/30 px-4 py-2.5 text-surface placeholder:text-surface-variant/60 focus:ring-inverse-primary focus:border-inverse-primary rounded-sm">
                <button type="submit" class="bg-inverse-primary text-on-primary-fixed px-4 flex items-center justify-center rounded-sm ml-2">
                    <span class="material-symbols-outlined text-[20px]">search</span>
                </button>
            </form>

            @if ($categoryListItems->count())
                <section>
                    <h3 class="font-headline-md text-headline-md mb-4 border-l-4 border-inverse-primary pl-4 text-surface">Categories</h3>
                    <ul class="space-y-1">
                        <li>
                            <a href="{{ request()->fullUrlWithQuery(['category' => null]) }}" class="w-full text-left px-3 py-2 rounded-sm flex justify-between items-center transition-colors {{ !request()->filled('category') ? 'bg-inverse-primary text-on-primary-fixed font-semibold' : 'hover:bg-inverse-surface text-surface-variant' }}">
                                <span>All Categories</span>
                            </a>
                        </li>
                        @foreach ($categoryListItems as $cat)
                            <li>
                                <a href="{{ request()->fullUrlWithQuery(['category' => $cat->id]) }}" class="w-full text-left px-3 py-2 rounded-sm flex justify-between items-center transition-colors {{ (int) request('category') === $cat->id ? 'bg-inverse-primary text-on-primary-fixed font-semibold' : 'hover:bg-inverse-surface text-surface-variant' }}">
                                    <span>{{ $cat->name }}</span>
                                </a>
                            </li>
                        @endforeach
                    </ul>
                </section>
            @endif

            @if ($brandList && $brandList->count())
                <section class="border-t border-outline/20 pt-8">
                    <h3 class="font-label-mono text-label-mono text-surface-variant mb-4 flex items-center gap-2">
                        <span class="material-symbols-outlined text-[18px]">verified</span> BRAND PARTNERS
                    </h3>
                    <ul class="space-y-1">
                        <li>
                            <a href="{{ request()->fullUrlWithQuery(['brand' => null]) }}" class="w-full text-left px-3 py-2 rounded-sm flex justify-between items-center transition-colors text-body-md {{ !request()->filled('brand') ? 'bg-inverse-primary text-on-primary-fixed font-semibold' : 'hover:bg-inverse-surface text-surface-variant' }}">
                                <span>All Brands</span>
                            </a>
                        </li>
                        @foreach ($brandList as $brand)
                            <li>
                                <a href="{{ request()->fullUrlWithQuery(['brand' => $brand->id]) }}" class="w-full text-left px-3 py-2 rounded-sm flex justify-between items-center transition-colors text-body-md {{ (int) request('brand') === $brand->id ? 'bg-inverse-primary text-on-primary-fixed font-semibold' : 'hover:bg-inverse-surface text-surface-variant' }}">
                                    <span>{{ $brand->name }}</span>
                                </a>
                            </li>
                        @endforeach
                    </ul>
                </section>
            @endif

            @if (request()->filled('category') || request()->filled('brand') || request()->filled('q'))
                <a href="{{ route('products.index') }}" class="inline-flex items-center gap-2 font-label-mono text-[11px] text-inverse-primary uppercase tracking-widest border-b border-inverse-primary pb-1">
                    <span class="material-symbols-outlined text-[16px]">close</span> Clear all filters
                </a>
            @endif

            {{-- CTA --}}
            <div class="bg-inverse-surface text-surface p-6 hard-shadow border border-inverse-primary relative overflow-hidden group">
                <div class="absolute top-0 right-0 w-16 h-16 bg-inverse-primary transform translate-x-8 -translate-y-8 rotate-45"></div>
                <span class="font-label-mono text-[10px] text-inverse-primary block mb-2 uppercase">Need Help?</span>
                <h4 class="font-headline-md text-headline-md leading-tight mb-4 text-surface">Request 24/7 Technical Support</h4>
                <a class="inline-flex items-center font-label-mono text-inverse-primary group-hover:underline" href="{{ route('contactUs') }}">
                    GET IN TOUCH <span class="material-symbols-outlined ml-2 text-[16px]">arrow_forward</span>
                </a>
            </div>
        </aside>

        {{-- Main Content / Product Gallery --}}
        <div class="md:col-span-9">
            @if ($products->count())
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-gutter">
                    @foreach ($products as $product)
                        <div class="industrial-card bg-inverse-surface border border-outline/30 transition-all duration-300 flex flex-col group">
                            <div class="h-[2px] bg-inverse-primary w-full"></div>
                            <a href="{{ route('productDetails', $product->slug) }}" class="relative overflow-hidden h-56 bg-on-surface block">
                                @if ($product->thumbnail)
                                    <img class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110 opacity-90" src="{{ $product->thumbnail }}" alt="{{ $product->name }}" onerror="this.style.display='none'">
                                @else
                                    <div class="w-full h-full flex items-center justify-center text-surface-variant">
                                        <span class="material-symbols-outlined text-5xl">image</span>
                                    </div>
                                @endif
                                @if ($product->category)
                                    <div class="absolute top-4 left-4 bg-inverse-primary text-on-primary-fixed px-3 py-1 font-label-mono text-[10px] uppercase font-bold">{{ $product->category->name }}</div>
                                @endif
                            </a>
                            <div class="p-6 flex-grow flex flex-col">
                                <a href="{{ route('productDetails', $product->slug) }}">
                                    <h4 class="font-headline-md text-headline-md mb-2 text-inverse-primary transition-colors hover:underline">{{ $product->name }}</h4>
                                </a>
                                @if ($product->meta_description)
                                    <p class="text-surface-variant text-body-md mb-6 line-clamp-2">{{ \Illuminate\Support\Str::limit($product->meta_description, 110) }}</p>
                                @endif
                                <div class="mt-auto border-t border-outline/30 pt-4 space-y-2">
                                    @if ($product->brand)
                                        <div class="flex justify-between items-center text-body-md">
                                            <span class="text-surface-variant font-medium">Brand</span>
                                            <span class="font-label-mono text-surface">{{ $product->brand->name }}</span>
                                        </div>
                                    @endif
                                </div>
                                <div class="mt-6 flex gap-2 w-full">
                                    <a href="{{ route('productDetails', $product->slug) }}" class="flex-1 bg-inverse-primary text-on-primary-fixed py-3 rounded-sm font-bold flex items-center justify-center gap-1 hover:bg-inverse-primary/90 transition-colors text-sm">
                                        <span class="material-symbols-outlined text-[18px]">visibility</span> View Details
                                    </a>
                                    <a href="{{ route('contactUs') }}" class="flex-1 border border-inverse-primary text-inverse-primary py-3 rounded-sm font-bold flex items-center justify-center gap-1 hover:bg-inverse-primary hover:text-on-primary-fixed transition-colors text-sm">
                                        <span class="material-symbols-outlined text-[18px]">mail</span> Inquire
                                    </a>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>

                <div class="mt-12 pt-8 border-t border-outline/20 [&_.pagination]:flex [&_nav]:flex [&_nav]:justify-center">
                    {{ $products->links() }}
                </div>
            @else
                <div class="flex flex-col items-center justify-center text-center py-24 border border-dashed border-outline/30 bg-inverse-surface/40">
                    <span class="material-symbols-outlined text-6xl text-surface-variant mb-4">search_off</span>
                    <h3 class="font-headline-md text-headline-md text-surface mb-2">No products found</h3>
                    <p class="text-surface-variant max-w-md">
                        @if (request()->filled('q') || request()->filled('category') || request()->filled('brand'))
                            We couldn't find any products matching your filters. Try adjusting your search or
                            <a href="{{ route('products.index') }}" class="text-inverse-primary underline">clear all filters</a>.
                        @else
                            Our catalogue is being updated. Please check back soon, or
                            <a href="{{ route('contactUs') }}" class="text-inverse-primary underline">contact us</a> for current availability.
                        @endif
                    </p>
                </div>
            @endif
        </div>
    </div>

    {{-- CTA --}}
    <section class="bg-inverse-surface/90 backdrop-blur-sm border-t border-outline/30 py-16">
        <div class="max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop grid grid-cols-1 md:grid-cols-2 gap-gutter items-center">
            <div>
                <h2 class="font-headline-lg text-headline-lg mb-4 text-inverse-primary">Didn't find what you need?</h2>
                <p class="text-surface-variant text-body-lg">Our engineering team can source or advise on custom components according to your specific technical requirements.</p>
            </div>
            <div class="flex justify-start md:justify-end">
                <a class="bg-inverse-primary text-on-primary-fixed px-8 py-4 font-bold hover:bg-inverse-primary/90 transition-all" href="{{ route('contactUs') }}">Contact Our Team</a>
            </div>
        </div>
    </section>

</main>

@endsection

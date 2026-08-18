@extends('website.layouts.tw')

@section('title', $categoryInfo->meta_title ?: $categoryInfo->name)
@section('description', $categoryInfo->meta_description ?: \Illuminate\Support\Str::limit(strip_tags($categoryInfo->description ?? ''), 160))
@section('keyword', $categoryInfo->meta_keywords ?? '')
@section('image', $categoryInfo->image ?: $siteInfo->logo)
@section('body_class', 'page-category')

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "secondary": "#c8c6c5",
                    "on-secondary-container": "#b7b5b4",
                    "error": "#ffb4ab",
                    "inverse-primary": "#705d00",
                    "tertiary-fixed-dim": "#c8c6c6",
                    "on-primary-fixed-variant": "#544600",
                    "on-primary": "#3a3000",
                    "on-secondary": "#313030",
                    "secondary-container": "#474746",
                    "on-surface-variant": "#d0c6ab",
                    "on-error-container": "#ffdad6",
                    "surface-container-lowest": "#0e0e0e",
                    "surface": "#131313",
                    "primary": "#fff6df",
                    "on-tertiary": "#303030",
                    "tertiary-fixed": "#e4e2e1",
                    "on-tertiary-container": "#5f5f5f",
                    "on-primary-fixed": "#221b00",
                    "surface-container-low": "#1c1b1b",
                    "on-surface": "#e5e2e1",
                    "outline-variant": "#4d4732",
                    "primary-container": "#ffd700",
                    "on-tertiary-fixed": "#1b1c1c",
                    "inverse-on-surface": "#313030",
                    "tertiary-container": "#dcd9d9",
                    "tertiary": "#f8f6f5",
                    "on-error": "#690005",
                    "primary-fixed-dim": "#e9c400",
                    "on-secondary-fixed-variant": "#474746",
                    "surface-container-highest": "#353534",
                    "surface-container": "#201f1f",
                    "secondary-fixed-dim": "#c8c6c5",
                    "on-secondary-fixed": "#1c1b1b",
                    "error-container": "#93000a",
                    "secondary-fixed": "#e5e2e1",
                    "surface-bright": "#3a3939",
                    "outline": "#999077",
                    "on-primary-container": "#705e00",
                    "surface-variant": "#353534",
                    "background": "#131313",
                    "surface-tint": "#e9c400",
                    "surface-container-high": "#2a2a2a",
                    "on-tertiary-fixed-variant": "#474747",
                    "surface-dim": "#131313",
                    "primary-fixed": "#ffe16d",
                    "inverse-surface": "#e5e2e1",
                    "on-background": "#e5e2e1"
                },
                "borderRadius": { "DEFAULT": "0.5rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px" },
                "spacing": { "margin-mobile": "16px", "margin-desktop": "64px", "unit": "8px", "container-max": "1280px", "gutter": "24px" },
                "fontFamily": {
                    "headline-md": ["Montserrat"], "display-lg": ["Montserrat"], "label-sm": ["Inter"],
                    "label-md": ["Inter"], "headline-sm": ["Montserrat"], "display-lg-mobile": ["Montserrat"],
                    "body-lg": ["Inter"], "body-md": ["Inter"]
                },
                "fontSize": {
                    "headline-md": ["32px", { "lineHeight": "1.2", "letterSpacing": "-0.01em", "fontWeight": "600" }],
                    "display-lg": ["48px", { "lineHeight": "1.1", "letterSpacing": "-0.02em", "fontWeight": "700" }],
                    "label-sm": ["12px", { "lineHeight": "1.2", "letterSpacing": "0.05em", "fontWeight": "600" }],
                    "label-md": ["14px", { "lineHeight": "1.4", "letterSpacing": "0.05em", "fontWeight": "500" }],
                    "headline-sm": ["24px", { "lineHeight": "1.3", "fontWeight": "600" }],
                    "display-lg-mobile": ["32px", { "lineHeight": "1.2", "letterSpacing": "-0.02em", "fontWeight": "700" }],
                    "body-lg": ["18px", { "lineHeight": "1.6", "fontWeight": "400" }],
                    "body-md": ["16px", { "lineHeight": "1.6", "fontWeight": "400" }]
                }
            }
        }
    }
</script>
@endsection

@section('content')

    {{-- Breadcrumb --}}
    <div class="bg-surface-container-lowest border-b border-outline-variant px-margin-mobile md:px-margin-desktop py-4">
        <div class="max-w-container-max mx-auto">
            <nav class="flex items-center gap-2 font-label-sm text-label-sm text-on-surface-variant flex-wrap" aria-label="Breadcrumb">
                <a href="{{ route('home') }}" class="hover:text-primary-container transition-colors">Home</a>
                @if ($categoryInfo->parent)
                    <span class="material-symbols-outlined text-sm">chevron_right</span>
                    <a href="{{ $categoryInfo->parent->url }}" class="hover:text-primary-container transition-colors">{{ $categoryInfo->parent->name }}</a>
                @endif
                <span class="material-symbols-outlined text-sm">chevron_right</span>
                <span class="text-primary">{{ $categoryInfo->name }}</span>
            </nav>
        </div>
    </div>

    {{-- Split Hero --}}
    <section class="relative min-h-[60vh] flex flex-col md:flex-row bg-background">
        <div class="w-full md:w-1/2 flex items-center p-margin-mobile md:p-margin-desktop z-10">
            <div class="max-w-xl">
                <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-4 block">Category</span>
                <h1 class="font-display-lg-mobile md:font-display-lg text-primary leading-tight mb-6">{{ $categoryInfo->name }}</h1>
                @if ($categoryInfo->tagline)
                    <p class="font-body-lg text-on-surface-variant mb-8">{{ $categoryInfo->tagline }}</p>
                @endif
                <a href="#category-grid" class="btn-primary inline-flex px-8 py-3 rounded font-label-md text-label-md items-center gap-2">
                    Explore Categories
                    <span class="material-symbols-outlined text-sm">arrow_forward</span>
                </a>
            </div>
        </div>
        <div class="w-full md:w-1/2 h-[40vh] md:h-auto relative">
            @if ($categoryInfo->image)
                <div class="absolute inset-0 bg-cover bg-center" style="background-image: url('{{ $categoryInfo->image }}')"></div>
            @else
                <div class="absolute inset-0 bg-surface-container-low flex items-center justify-center">
                    <span class="material-symbols-outlined text-8xl text-outline">category</span>
                </div>
            @endif
            <div class="absolute inset-0 cinematic-overlay hidden md:block"></div>
            <div class="absolute inset-0 bg-gradient-to-t from-background to-transparent md:hidden"></div>
        </div>
    </section>

    {{-- About --}}
    @if ($categoryInfo->description)
        <section class="py-16 md:py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest">
            <div class="max-w-3xl mx-auto">
                <h2 class="font-headline-md text-headline-md text-primary mb-6">About {{ $categoryInfo->name }}</h2>
                <div class="font-body-lg text-on-surface-variant leading-relaxed">{!! $categoryInfo->description !!}</div>
            </div>
        </section>
    @endif

    {{-- Category Grid --}}
    @php $twMainChildCategories = $categoryInfo->childs; @endphp
    <section id="category-grid" class="py-16 md:py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-low">
        <div class="max-w-container-max mx-auto">
            <div class="text-center mb-16">
                <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-4 block">Browse</span>
                <h2 class="font-headline-md text-headline-md text-primary mb-4">Explore {{ $categoryInfo->name }}</h2>
            </div>

            @if ($twMainChildCategories && $twMainChildCategories->count())
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-8">
                    @foreach ($twMainChildCategories as $child)
                        <a href="{{ $child->url }}" class="product-card glow-border bg-surface-container rounded-xl overflow-hidden flex flex-col group">
                            <div class="aspect-[4/3] bg-surface-container-lowest overflow-hidden">
                                @if ($child->image)
                                    <img src="{{ $child->image }}" alt="{{ $child->name }}" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" onerror="this.style.display='none'">
                                @else
                                    <div class="w-full h-full flex items-center justify-center">
                                        <span class="material-symbols-outlined text-6xl text-outline">category</span>
                                    </div>
                                @endif
                            </div>
                            <div class="p-6 flex flex-col flex-grow">
                                <h3 class="font-headline-sm text-lg text-primary mb-2">{{ $child->name }}</h3>
                                @if ($child->tagline)
                                    <p class="font-body-md text-sm text-on-surface-variant mb-6 flex-grow">{{ $child->tagline }}</p>
                                @else
                                    <div class="flex-grow mb-6"></div>
                                @endif
                                <span class="inline-flex items-center gap-2 font-label-md text-sm text-primary-container">
                                    Explore
                                    <span class="material-symbols-outlined text-sm">arrow_forward</span>
                                </span>
                            </div>
                        </a>
                    @endforeach
                </div>
            @else
                <div class="text-center py-16">
                    <span class="material-symbols-outlined text-6xl text-outline mb-4 block">category</span>
                    <h3 class="font-headline-sm text-lg text-primary mb-2">No Subcategories Yet</h3>
                    <p class="font-body-md text-on-surface-variant">We're building out this section of our catalog. Please check back soon or get in touch with our team.</p>
                </div>
            @endif
        </div>
    </section>

    {{-- CTA --}}
    <section class="py-16 md:py-24 px-margin-mobile md:px-margin-desktop bg-background border-t border-surface-variant">
        <div class="max-w-3xl mx-auto text-center">
            <h2 class="font-headline-md text-headline-md text-primary mb-4">Need Help Finding the Right Product?</h2>
            <p class="font-body-md text-on-surface-variant mb-8">Our team can guide you to the right {{ $categoryInfo->name }} solution for your requirements.</p>
            <a href="{{ route('contactUs') }}" class="btn-primary inline-flex px-8 py-3 rounded font-label-md text-label-md items-center gap-2">
                Contact Us
                <span class="material-symbols-outlined text-sm">arrow_forward</span>
            </a>
        </div>
    </section>

@endsection

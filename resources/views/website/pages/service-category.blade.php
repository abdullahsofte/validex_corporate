@extends('website.layouts.tw')

@section('title', ($category->name ?? 'Solutions') . ' | ' . $siteInfo->name)
@section('description', $category->tagline ?: ($siteInfo->name . ' solutions for ' . $category->name))
@section('body_class', 'page-solutions')

@section('styles')
<style>
    body.page-solutions { background-color: #0a0a0a; color: #ffffff; }
</style>
@endsection

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "on-error-container": "#93000a",
                    "on-primary-container": "#6e5500",
                    "inverse-surface": "#2f3131",
                    "on-surface-variant": "#4f4632",
                    "on-background": "#1a1c1c",
                    "outline": "#817660",
                    "secondary": "#5f5e5e",
                    "error-container": "#ffdad6",
                    "primary": "#765b00",
                    "on-tertiary-fixed-variant": "#464747",
                    "secondary-container": "#e2dfde",
                    "on-primary": "#ffffff",
                    "surface-dim": "#dadada",
                    "on-error": "#ffffff",
                    "inverse-primary": "#f5bf00",
                    "on-surface": "#1a1c1c",
                    "on-tertiary": "#ffffff",
                    "on-secondary-fixed-variant": "#474746",
                    "primary-fixed": "#ffdf93",
                    "primary-container": "#ffc810",
                    "tertiary-container": "#d0cfcf",
                    "inverse-on-surface": "#f1f1f1",
                    "primary-fixed-dim": "#f5bf00",
                    "tertiary": "#5e5e5e",
                    "surface-variant": "#e2e2e2",
                    "tertiary-fixed": "#e4e2e2",
                    "secondary-fixed-dim": "#c8c6c5",
                    "surface-bright": "#f9f9f9",
                    "surface-container-high": "#e8e8e8",
                    "surface-tint": "#765b00",
                    "on-secondary-fixed": "#1c1b1b",
                    "surface": "#f9f9f9",
                    "on-tertiary-fixed": "#1b1c1c",
                    "secondary-fixed": "#e5e2e1",
                    "tertiary-fixed-dim": "#c7c6c6",
                    "surface-container": "#eeeeee",
                    "surface-container-low": "#f3f3f3",
                    "error": "#ba1a1a",
                    "outline-variant": "#d2c5ab",
                    "on-primary-fixed": "#241a00",
                    "on-primary-fixed-variant": "#594400",
                    "surface-container-highest": "#e2e2e2",
                    "surface-container-lowest": "#ffffff",
                    "on-secondary": "#ffffff",
                    "on-tertiary-container": "#585858",
                    "background": "#0a0a0a",
                    "on-secondary-container": "#636262"
                },
                "borderRadius": { "DEFAULT": "0.125rem", "lg": "0.25rem", "xl": "0.5rem", "full": "0.75rem" },
                "spacing": { "max-width": "1440px", "unit": "4px", "margin-mobile": "16px", "gutter": "24px", "margin-desktop": "64px" },
                "fontFamily": {
                    "headline-lg-mobile": ["Montserrat"], "body-lg": ["Hanken Grotesk"], "label-mono": ["Geist"],
                    "headline-md": ["Montserrat"], "display-lg": ["Montserrat"], "body-md": ["Hanken Grotesk"], "headline-lg": ["Montserrat"]
                },
                "fontSize": {
                    "headline-lg-mobile": ["32px", { "lineHeight": "40px", "fontWeight": "700" }],
                    "body-lg": ["18px", { "lineHeight": "28px", "fontWeight": "400" }],
                    "label-mono": ["12px", { "lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "500" }],
                    "headline-md": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                    "display-lg": ["64px", { "lineHeight": "72px", "letterSpacing": "-0.02em", "fontWeight": "800" }],
                    "body-md": ["16px", { "lineHeight": "24px", "fontWeight": "400" }],
                    "headline-lg": ["40px", { "lineHeight": "48px", "letterSpacing": "-0.01em", "fontWeight": "700" }]
                }
            }
        }
    }
</script>
@endsection

@section('content')

    @php
        $twServiceCategoryIcons = ['precision_manufacturing', 'science', 'biotech', 'devices', 'hardware', 'flight', 'category', 'ac_unit', 'router', 'straighten', 'health_and_safety', 'radar', 'factory', 'dns', 'vaccines', 'local_shipping', 'water_drop', 'air', 'checkroom', 'build'];
    @endphp

    {{-- Category Header --}}
    <header class="relative min-h-[45vh] flex items-center justify-center text-white overflow-hidden">
        <div class="absolute inset-0 z-0 opacity-30">
            @if ($category->image)
                <img class="w-full h-full object-cover grayscale brightness-50" alt="{{ $category->name }}" src="{{ $category->image }}" onerror="this.style.display='none'">
            @endif
            <div class="absolute inset-0 bg-gradient-to-b from-transparent to-[#0a0a0a]"></div>
        </div>
        <div class="relative z-10 w-full max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop">
            <nav class="font-label-mono text-white/60 uppercase tracking-widest mb-6 flex items-center gap-2 text-xs">
                <a href="{{ route('home') }}" class="hover:text-[#ffc810] transition-colors">Home</a>
                <span>/</span>
                <a href="{{ route('services') }}" class="hover:text-[#ffc810] transition-colors">Services</a>
                <span>/</span>
                <span class="text-[#ffc810]">{{ $category->name }}</span>
            </nav>
            <div class="max-w-3xl flex flex-col gap-6">
                <h1 class="font-headline-lg-mobile md:font-display-lg text-headline-lg-mobile md:text-display-lg text-white uppercase">{{ $category->name }}</h1>
                @if ($category->tagline)
                    <p class="font-body-lg text-body-lg text-white/80 border-l-2 border-[#ffc810] pl-4">{{ $category->tagline }}</p>
                @endif
            </div>
        </div>
    </header>

    @if ($category->description)
        <section class="w-full max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop py-12">
            <div class="max-w-4xl text-white/70 font-body-md text-body-md space-y-6">
                {!! $category->description !!}
            </div>
        </section>
    @endif

    <main class="w-full max-w-max-width mx-auto py-12 px-margin-mobile md:px-margin-desktop flex flex-col gap-16">
        <section class="flex flex-col gap-12">
            <div class="flex flex-col md:flex-row justify-between items-end gap-6 border-b border-white/20 pb-6">
                <h2 class="font-headline-lg-mobile md:font-headline-lg text-white">{{ strtoupper($category->name) }} DEPLOYMENTS</h2>
                <a href="{{ route('services') }}" class="font-label-mono text-white/50 hover:text-[#ffc810] transition-colors">ALL SOLUTIONS</a>
            </div>

            @if ($services && $services->count())
                <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-5 gap-4">
                    @foreach ($services as $index => $service)
                        <a href="{{ route('services.dynamic', $service->slug) }}" class="group relative flex flex-col items-center text-center p-6 bg-white/5 border border-white/10 rounded-sm hover:bg-[#ffc810] hover:text-black hover:-translate-y-1 transition-all duration-300 cursor-pointer">
                            <span class="material-symbols-outlined text-4xl mb-4 text-[#ffc810] group-hover:text-black transition-colors">{{ $twServiceCategoryIcons[$index % count($twServiceCategoryIcons)] }}</span>
                            <h3 class="font-label-mono text-sm tracking-wide uppercase">{{ $service->title }}</h3>
                            <div class="absolute inset-0 border border-[#ffc810] opacity-0 group-hover:opacity-100 transition-opacity"></div>
                        </a>
                    @endforeach
                </div>
            @else
                <div class="border border-white/10 bg-white/5 p-16 text-center rounded-sm">
                    <span class="material-symbols-outlined text-5xl text-[#ffc810] mb-4 inline-block">precision_manufacturing</span>
                    <p class="font-body-md text-white/70">No deployments have been published under {{ $category->name }} yet. Get in touch to discuss your requirements directly.</p>
                    <a href="{{ route('contactUs') }}" class="inline-block mt-8 bg-[#ffc810] text-black px-8 py-3 font-label-mono text-sm uppercase tracking-widest font-bold">Contact Us</a>
                </div>
            @endif
        </section>
    </main>

@endsection

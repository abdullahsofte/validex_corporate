@extends('website.layouts.tw')

@section('title', $service->meta_title ?: ($service->title . ' | ' . $siteInfo->name))
@section('description', $service->meta_description ?: $service->title)
@section('keyword', $service->meta_keywords)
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

    {{-- Service Header --}}
    <header class="relative min-h-[45vh] flex items-center justify-center text-white overflow-hidden">
        <div class="absolute inset-0 z-0 opacity-30">
            @if ($service->image)
                <img class="w-full h-full object-cover grayscale brightness-50" alt="{{ $service->title }}" src="{{ $service->image }}" onerror="this.style.display='none'">
            @endif
            <div class="absolute inset-0 bg-gradient-to-b from-transparent to-[#0a0a0a]"></div>
        </div>
        <div class="relative z-10 w-full max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop">
            <nav class="font-label-mono text-white/60 uppercase tracking-widest mb-6 flex items-center gap-2 text-xs">
                <a href="{{ route('home') }}" class="hover:text-[#ffc810] transition-colors">Home</a>
                <span>/</span>
                <a href="{{ route('services') }}" class="hover:text-[#ffc810] transition-colors">Services</a>
                <span>/</span>
                <span class="text-[#ffc810]">{{ $service->title }}</span>
            </nav>
            <h1 class="font-headline-lg-mobile md:font-display-lg text-headline-lg-mobile md:text-display-lg text-white uppercase max-w-3xl">{{ $service->title }}</h1>
        </div>
    </header>

    <main class="w-full max-w-max-width mx-auto py-16 px-margin-mobile md:px-margin-desktop">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-12">

            <div class="lg:col-span-8">
                @if ($service->contents && $service->contents->count())
                    <div class="font-body-md text-body-md text-white/70 space-y-6">
                        @foreach ($service->contents as $item)
                            {!! $item->details_segment !!}
                        @endforeach
                    </div>
                @else
                    <div class="border border-white/10 bg-white/5 p-10 rounded-sm">
                        <p class="font-body-md text-body-md text-white/70">Detailed technical information for this deployment is being prepared. Contact our engineering team for specifics on {{ $service->title }}.</p>
                    </div>
                @endif

                <div class="mt-12 flex flex-col sm:flex-row gap-4">
                    <a href="{{ route('contactUs') }}" class="bg-[#ffc810] text-black px-8 py-4 font-label-mono text-sm uppercase tracking-widest font-bold text-center">Request a Quote</a>
                    <a href="{{ route('services') }}" class="border border-white/30 text-white px-8 py-4 font-label-mono text-sm uppercase tracking-widest font-bold text-center hover:border-[#ffc810] hover:text-[#ffc810] transition-colors">Back to Solutions</a>
                </div>
            </div>

            {{-- Sidebar --}}
            <aside class="lg:col-span-4">
                <div class="border border-white/10 bg-white/5 p-8 mb-8 rounded-sm">
                    <h3 class="font-label-mono text-sm uppercase text-[#ffc810] mb-4 tracking-widest">Get In Touch</h3>
                    <ul class="space-y-3 font-body-md text-sm text-white/70">
                        @if ($siteInfo->phone)
                            <li class="flex items-center gap-2"><span class="material-symbols-outlined text-[#ffc810] text-lg">call</span>{{ $siteInfo->phone }}</li>
                        @endif
                        @if ($siteInfo->email)
                            <li class="flex items-center gap-2"><span class="material-symbols-outlined text-[#ffc810] text-lg">mail</span>{{ $siteInfo->email }}</li>
                        @endif
                    </ul>
                </div>

                @if ($serviceCategoryList && $serviceCategoryList->count())
                    <div class="border border-white/10 bg-white/5 p-8 rounded-sm">
                        <h3 class="font-label-mono text-sm uppercase text-[#ffc810] mb-6 tracking-widest">Solution Categories</h3>
                        <ul class="space-y-3">
                            @foreach ($serviceCategoryList as $key => $category)
                                <li>
                                    <a href="{{ route('services.dynamic', $category->slug) }}" class="flex items-center justify-between gap-2 font-body-md text-sm {{ $key == $currentKey ? 'text-[#ffc810]' : 'text-white/70' }} hover:text-[#ffc810] transition-colors group">
                                        {{ $category->name }}
                                        <span class="material-symbols-outlined text-sm group-hover:translate-x-1 transition-transform">arrow_forward</span>
                                    </a>
                                </li>
                            @endforeach
                        </ul>
                    </div>
                @endif
            </aside>
        </div>
    </main>

@endsection

@push('schema')
    <script type="application/ld+json">
{
    "@context": "http://schema.org",
    "@type": "Service",
    "name": "{{ $service->title }}",
    "description": "{{ $service->meta_description }}",
    "image": "{{ $service->image }}",
    "url": "{{ url()->current() }}",
    "provider": {
        "@type": "Organization",
        "name": "{{ $siteInfo->name ?? '' }}"
    }
}
</script>
@endpush

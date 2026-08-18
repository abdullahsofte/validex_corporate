@extends('website.layouts.tw')

@section('title', $industry->meta_title ?: ($industry->title . ' | ' . $siteInfo->name))
@section('description', $industry->meta_description ?: $industry->short_description)
@section('keyword', $industry->meta_keywords)
@section('body_class', 'page-industries')

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "secondary": "#c8c6c5",
                    "on-primary-fixed-variant": "#5c4300",
                    "primary-container": "#fbc02d",
                    "secondary-fixed": "#e5e2e1",
                    "tertiary-fixed": "#e4e2e1",
                    "error": "#ffb4ab",
                    "primary-fixed": "#ffdfa0",
                    "on-background": "#e5e2e1",
                    "on-primary-fixed": "#261a00",
                    "surface-container-high": "#2a2a2a",
                    "outline-variant": "#4f4633",
                    "tertiary": "#e7e5e4",
                    "surface-container": "#201f1f",
                    "on-tertiary-container": "#555454",
                    "outline": "#9c8f79",
                    "surface-bright": "#393939",
                    "on-secondary-container": "#b7b5b4",
                    "tertiary-fixed-dim": "#c8c6c6",
                    "secondary-container": "#474746",
                    "surface-variant": "#353534",
                    "secondary-fixed-dim": "#c8c6c5",
                    "on-tertiary-fixed": "#1b1c1c",
                    "background": "#131313",
                    "on-primary-container": "#6c5000",
                    "on-surface": "#e5e2e1",
                    "surface-container-lowest": "#0e0e0e",
                    "tertiary-container": "#cbc9c9",
                    "surface-container-low": "#1c1b1b",
                    "surface-container-highest": "#353534",
                    "inverse-surface": "#e5e2e1",
                    "error-container": "#93000a",
                    "on-error-container": "#ffdad6",
                    "on-secondary-fixed": "#1b1b1c",
                    "on-tertiary": "#303030",
                    "on-tertiary-fixed-variant": "#474747",
                    "on-secondary-fixed-variant": "#474746",
                    "surface": "#131313",
                    "on-secondary": "#303030",
                    "on-surface-variant": "#d3c5ad",
                    "on-primary": "#402d00",
                    "surface-tint": "#f8bd2a",
                    "inverse-primary": "#795900",
                    "inverse-on-surface": "#313030",
                    "primary-fixed-dim": "#f8bd2a",
                    "primary": "#ffe2aa",
                    "surface-dim": "#131313",
                    "on-error": "#690005"
                },
                "borderRadius": { "DEFAULT": "0.25rem", "lg": "0.5rem", "xl": "0.75rem", "full": "9999px" },
                "spacing": { "base": "8px", "margin-mobile": "16px", "gutter": "24px", "max-width": "1440px", "margin-desktop": "64px" },
                "fontFamily": {
                    "headline-xl": ["Montserrat"], "headline-lg": ["Montserrat"], "label-caps": ["JetBrains Mono"],
                    "body-md": ["Inter"], "body-sm": ["Inter"], "headline-lg-mobile": ["Montserrat"]
                },
                "fontSize": {
                    "headline-xl": ["48px", {"lineHeight": "1.1", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                    "headline-lg": ["32px", {"lineHeight": "1.2", "letterSpacing": "0.01em", "fontWeight": "700"}],
                    "label-caps": ["12px", {"lineHeight": "1.0", "letterSpacing": "0.1em", "fontWeight": "600"}],
                    "body-md": ["16px", {"lineHeight": "1.6", "fontWeight": "400"}],
                    "body-sm": ["14px", {"lineHeight": "1.5", "fontWeight": "400"}],
                    "headline-lg-mobile": ["24px", {"lineHeight": "1.2", "fontWeight": "700"}]
                }
            }
        }
    }
</script>
@endsection

@section('content')

    {{-- Detail Header --}}
    <section class="relative py-20 md:py-28 px-margin-mobile md:px-margin-desktop overflow-hidden bg-background border-b border-outline-variant">
        @if ($industry->image)
            <div class="absolute inset-0 z-0 opacity-25">
                <img src="{{ $industry->image }}" alt="{{ $industry->title }}" class="w-full h-full object-cover grayscale" onerror="this.style.display='none'">
                <div class="absolute inset-0 bg-gradient-to-b from-transparent to-background"></div>
            </div>
        @endif
        <div class="relative z-10 max-w-max-width mx-auto">
            <nav class="font-label-caps text-label-caps text-secondary uppercase tracking-widest mb-6 flex items-center gap-2">
                <a href="{{ route('home') }}" class="hover:text-primary-container transition-colors">Home</a>
                <span>/</span>
                <a href="{{ route('industries') }}" class="hover:text-primary-container transition-colors">Industries</a>
                <span>/</span>
                <span class="text-primary-container">{{ $industry->title }}</span>
            </nav>
            <h1 class="font-headline-lg-mobile md:font-headline-xl text-headline-lg-mobile md:text-headline-xl text-on-surface uppercase mb-6">{{ $industry->title }}</h1>
            @if ($industry->short_description)
                <p class="font-body-md text-body-md text-secondary max-w-2xl">{{ $industry->short_description }}</p>
            @endif
        </div>
    </section>

    {{-- Detail Body --}}
    <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest border-b border-outline-variant">
        <div class="max-w-max-width mx-auto grid grid-cols-1 lg:grid-cols-12 gap-12">

            <div class="lg:col-span-8">
                @if ($industry->contents && $industry->contents->count())
                    <div class="font-body-md text-body-md text-secondary space-y-6">
                        @foreach ($industry->contents as $item)
                            {!! $item->details_segment !!}
                        @endforeach
                    </div>
                @else
                    <div class="border border-outline-variant bg-surface-container-low p-10">
                        <p class="font-body-md text-body-md text-secondary">Detailed technical information for this sector is being prepared. Contact our team for specifics on how {{ $siteInfo->name }} supports {{ $industry->title }} operations.</p>
                    </div>
                @endif

                <div class="mt-12 flex flex-col sm:flex-row gap-4">
                    <a href="{{ route('services') }}" class="industrial-button-primary px-8 py-4 font-label-caps text-label-caps uppercase font-bold tracking-widest text-center">Explore Solutions</a>
                    <a href="{{ route('contactUs') }}" class="industrial-button-secondary px-8 py-4 font-label-caps text-label-caps uppercase font-bold tracking-widest text-center">Request a Quote</a>
                </div>
            </div>

            {{-- Sidebar --}}
            <aside class="lg:col-span-4">
                <div class="border border-outline-variant bg-surface-container-low p-8 mb-8">
                    <h3 class="font-label-caps text-label-caps uppercase text-primary-container mb-4">Get In Touch</h3>
                    <ul class="space-y-3 font-body-sm text-body-sm text-secondary">
                        @if ($siteInfo->phone)
                            <li class="flex items-center gap-2"><span class="material-symbols-outlined text-primary-container text-lg">call</span>{{ $siteInfo->phone }}</li>
                        @endif
                        @if ($siteInfo->email)
                            <li class="flex items-center gap-2"><span class="material-symbols-outlined text-primary-container text-lg">mail</span>{{ $siteInfo->email }}</li>
                        @endif
                    </ul>
                </div>

                @if ($industries && $industries->count() > 1)
                    <div class="border border-outline-variant bg-surface-container-low p-8">
                        <h3 class="font-label-caps text-label-caps uppercase text-primary-container mb-6">Other Industries</h3>
                        <ul class="space-y-3">
                            @foreach ($industries as $indus)
                                @if ($indus->id !== $industry->id)
                                    <li>
                                        <a href="{{ route('industry.dynamic', $indus->slug) }}" class="flex items-center justify-between gap-2 font-body-sm text-body-sm text-secondary hover:text-primary-container transition-colors group">
                                            {{ $indus->title }}
                                            <span class="material-symbols-outlined text-sm group-hover:translate-x-1 transition-transform">arrow_forward</span>
                                        </a>
                                    </li>
                                @endif
                            @endforeach
                        </ul>
                    </div>
                @endif
            </aside>
        </div>
    </section>

    {{-- Related Industries Strip --}}
    @if ($industries && $industries->count() > 1)
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-low">
            <div class="max-w-max-width mx-auto">
                <div class="mb-16 flex flex-col md:flex-row md:items-end justify-between gap-8">
                    <div>
                        <div class="font-label-caps text-label-caps text-primary-container mb-4 uppercase tracking-widest flex items-center gap-2">
                            <span class="w-8 h-1 bg-primary-container"></span> Explore More
                        </div>
                        <h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface uppercase">Related Sectors</h2>
                    </div>
                    <a href="{{ route('industries') }}" class="industrial-button-primary px-6 py-3 font-label-caps text-label-caps uppercase font-bold w-fit">View All Solutions</a>
                </div>
                <div class="flex overflow-x-auto gap-6 pb-8 hide-scrollbar snap-x">
                    @foreach ($industries->where('id', '!=', $industry->id)->take(6) as $indus)
                        <a href="{{ route('industry.dynamic', $indus->slug) }}" class="min-w-[260px] p-8 border border-outline-variant bg-background hover:border-primary-container transition-colors group snap-start">
                            <span class="material-symbols-outlined text-4xl text-secondary group-hover:text-primary-container mb-6 transition-colors">factory</span>
                            <h3 class="font-headline-lg-mobile text-lg font-black uppercase text-secondary group-hover:text-on-surface transition-colors">{{ $indus->title }}</h3>
                        </a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

@endsection

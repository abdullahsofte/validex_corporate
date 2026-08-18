@extends('website.layouts.tw')

@section('title', $siteInfo->name . ' | Industrial Engineering Solutions')
@section('description', $siteInfo->name . ' delivers reliable industrial engineering products, technical services and support across every major sector.')
@section('body_class', 'page-home')

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "on-background": "#191c1e",
                    "background": "#f7f9fb",
                    "secondary-container": "#e2dfde",
                    "on-error": "#ffffff",
                    "on-primary": "#ffffff",
                    "tertiary-fixed": "#d3e4fe",
                    "surface-bright": "#f7f9fb",
                    "outline": "#7e775f",
                    "primary-container": "#ffd700",
                    "on-tertiary": "#ffffff",
                    "tertiary-container": "#cadbf5",
                    "surface-variant": "#e0e3e5",
                    "inverse-on-surface": "#eff1f3",
                    "on-primary-fixed": "#221b00",
                    "surface-tint": "#705d00",
                    "on-primary-fixed-variant": "#544600",
                    "secondary": "#5f5e5e",
                    "inverse-surface": "#2d3133",
                    "on-primary-container": "#705e00",
                    "surface": "#f7f9fb",
                    "on-error-container": "#93000a",
                    "on-tertiary-fixed-variant": "#38485d",
                    "secondary-fixed-dim": "#c8c6c5",
                    "surface-container-low": "#f2f4f6",
                    "surface-container": "#eceef0",
                    "primary-fixed-dim": "#e9c400",
                    "tertiary-fixed-dim": "#b7c8e1",
                    "on-tertiary-fixed": "#0b1c30",
                    "primary-fixed": "#ffe16d",
                    "surface-container-lowest": "#ffffff",
                    "error": "#ba1a1a",
                    "secondary-fixed": "#e5e2e1",
                    "on-secondary": "#ffffff",
                    "on-surface-variant": "#4d4732",
                    "on-secondary-fixed-variant": "#474746",
                    "primary": "#705d00",
                    "surface-dim": "#d8dadc",
                    "outline-variant": "#d0c6ab",
                    "surface-container-high": "#e6e8ea",
                    "error-container": "#ffdad6",
                    "tertiary": "#505f76",
                    "on-surface": "#191c1e",
                    "on-secondary-container": "#636262",
                    "on-secondary-fixed": "#1c1b1b",
                    "inverse-primary": "#e9c400",
                    "surface-container-highest": "#e0e3e5",
                    "on-tertiary-container": "#506076"
                },
                "borderRadius": { "DEFAULT": "0px", "lg": "0px", "xl": "0px", "full": "9999px" },
                "spacing": { "gutter": "24px", "margin-desktop": "64px", "max-width": "1440px", "margin-mobile": "16px", "unit": "8px" },
                "fontFamily": {
                    "headline-md": ["Inter"], "body-lg": ["Inter"], "caption": ["Inter"],
                    "display-lg-mobile": ["Inter"], "headline-sm": ["Inter"], "label-caps": ["JetBrains Mono"],
                    "body-md": ["Inter"], "display-lg": ["Inter"]
                },
                "fontSize": {
                    "headline-md": ["30px", {"lineHeight": "38px", "fontWeight": "700"}],
                    "body-lg": ["18px", {"lineHeight": "28px", "fontWeight": "400"}],
                    "caption": ["12px", {"lineHeight": "16px", "fontWeight": "500"}],
                    "display-lg-mobile": ["36px", {"lineHeight": "42px", "letterSpacing": "-0.02em", "fontWeight": "800"}],
                    "headline-sm": ["24px", {"lineHeight": "32px", "fontWeight": "700"}],
                    "label-caps": ["14px", {"lineHeight": "20px", "letterSpacing": "0.05em", "fontWeight": "600"}],
                    "body-md": ["16px", {"lineHeight": "24px", "fontWeight": "400"}],
                    "display-lg": ["48px", {"lineHeight": "56px", "letterSpacing": "-0.02em", "fontWeight": "800"}]
                }
            }
        }
    }
</script>
@endsection

@section('content')

    @php
        $twMoreIndustries = $industriesList ? $industriesList->slice(4, 3) : collect();
        $twEvolutionImage = optional($projectList->slice(1, 1)->first() ?? $projectList->first())->image;
        $twHeroSlides = $sliderList ? $sliderList->take(5) : collect();
        $twFeaturedService = $serviceList ? $serviceList->slice(0, 1)->first() : null;
        $twSideServices = $serviceList ? $serviceList->slice(1, 2) : collect();
        $twSupportHighlights = $supportList ? $supportList->take(3) : collect();
    @endphp

    {{-- Hero --}}
    <section class="relative min-h-screen md:min-h-[900px] lg:min-h-[1024px] flex flex-col justify-center pt-12 pb-16 md:pt-20 md:pb-24 px-margin-mobile md:px-margin-desktop overflow-hidden bg-on-background hero-mask">
        <div class="absolute inset-0 z-0">
            @if ($bannerLarge && count($bannerLarge))
                <img alt="{{ $siteInfo->name }}" class="w-full h-full object-cover opacity-40 mix-blend-luminosity" src="{{ $bannerLarge[0]->image }}">
            @else
                <div class="w-full h-full bg-on-background"></div>
            @endif
            <div class="absolute inset-0 bg-gradient-to-r from-on-background via-on-background/80 to-transparent"></div>
        </div>
        <div class="relative z-10 grid grid-cols-12 gap-gutter items-center max-w-max-width mx-auto w-full">
            <div class="col-span-12 md:col-span-7">
                <span class="font-label-caps text-label-caps text-primary-container block mb-4 border-l-4 border-primary-container pl-4">INTEGRATED ENGINEERING PRECISION</span>
                <h1 class="font-display-lg text-display-lg-mobile md:text-display-lg text-white mb-6 leading-tight">
                    Indestructible<br><span class="text-primary-container">Industrial Solutions</span>
                </h1>
                <p class="font-body-lg text-body-lg text-surface-variant max-w-xl mb-10">
                    {{ $aboutUs->title ?? 'Deploying multi-layered expertise across products, technical services and support. From day-to-day maintenance to full-scale infrastructure, we build the foundations of modern industry.' }}
                </p>
                <div class="flex flex-col sm:flex-row flex-wrap gap-4 sm:gap-6">
                    <a class="w-full sm:w-auto bg-primary-container text-on-primary-container px-8 py-4 md:px-10 md:py-5 font-label-caps text-label-caps font-bold hard-shadow hover:translate-y-[-2px] transition-all" href="{{ route('services') }}">Explore Services</a>
                    <a class="w-full sm:w-auto bg-transparent border-2 border-primary-container text-primary-container px-8 py-4 md:px-10 md:py-5 font-label-caps text-label-caps font-bold hover:bg-primary-container hover:text-on-background transition-all" href="{{ route('contactUs') }}">Get a Quote</a>
                </div>
            </div>
              <div class="hidden md:block col-span-5 relative">
                <div class="relative w-full aspect-square floating">
                    <div class="absolute inset-0 border-2 border-primary-container translate-x-4 translate-y-4"></div>
                    <div
                        class="relative z-10 w-full h-full border-2 border-primary-container overflow-hidden bg-on-background/50 backdrop-blur-sm">
                        @if ($twHeroSlides->count())
                            <div id="heroSlider" class="relative w-full h-full">
                                @foreach ($twHeroSlides as $index => $twProject)
                                    <div class="hero-slide absolute inset-0 transition-opacity duration-1000 {{ $index === 0 ? 'opacity-100 z-10' : 'opacity-0 z-0' }}">
                                        <img alt="{{ $twProject->title ?? 'Featured project' }}" class="w-full h-full object-cover grayscale opacity-80"
                                            src="{{ $twProject->slider ?? '' }}">
                                        <div
                                            class="absolute bottom-0 left-0 w-full p-6 bg-primary-container text-on-background font-label-caps text-caption">
                                            {{ $twProject->title ?? '' }}
                                        </div>
                                    </div>
                                @endforeach
                                @if ($twHeroSlides->count() > 1)
                                    <div class="absolute bottom-6 right-6 z-20 flex gap-2">
                                        @foreach ($twHeroSlides as $index => $twProject)
                                            <button type="button"
                                                class="hero-slide-dot w-2.5 h-2.5 rounded-full border border-primary-container transition-colors {{ $index === 0 ? 'bg-primary-container' : 'bg-transparent' }}"
                                                data-index="{{ $index }}" aria-label="Go to slide {{ $index + 1 }}"></button>
                                        @endforeach
                                    </div>
                                @endif
                            </div>
                        @else
                            <img alt="Engineering Detail" class="w-full h-full object-cover grayscale opacity-80"
                                src="https://lh3.googleusercontent.com/aida-public/AB6AXuAs7-eZjMDokN1HGWPTXODBQISKZjGxRh8zoJoj5YwvdJQComHx5mgdTHMxNfyndb0QHexMaM26-jy03TzbkmUIcOK0BAy6aSYjkgRqQb6dGd-7Px3xNOD3x856j9vJOHaY3lUN4C4mjtTDFUUD2F8Uw51x4H_sBUP2H0FECxwkEoPrJ4OAJY9s--vSKmfGvGuyu_5TWfky86qZg6VZgORoo1SuYIiUgS7Ht9rjlnCF4FNFbdgE_GFfNUCIzkdcwnnl1wq9PHTfjp4">
                            <div
                                class="absolute bottom-0 left-0 w-full p-6 bg-primary-container text-on-background font-label-caps text-caption">
                                Project Alpha: Smart Substation Integration
                            </div>
                        @endif
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- Brand Showcase --}}
    @if ($brandList && $brandList->count())
        <section class="w-full py-12 md:py-24 bg-white border-b border-outline overflow-hidden">
            <div class="max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop mb-10 md:mb-16 flex justify-between items-end">
                <div>
                    <span class="font-label-caps text-label-caps text-primary mb-2 block tracking-widest uppercase">Precision Partnerships</span>
                    <h2 class="font-headline-md text-headline-md">Industry Leading Brands</h2>
                </div>
                <a href="{{ route('allBrands') }}" class="hidden sm:inline-flex items-center gap-2 font-label-caps text-label-caps text-on-background border-b-2 border-on-background hover:text-primary hover:border-primary transition-all pb-1">View All Brands</a>
            </div>
            <div class="flex overflow-x-auto no-scrollbar gap-8 px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto pb-8">
                @foreach ($brandList as $brand)
                    <div class="min-w-[220px] sm:min-w-[260px] p-8 border border-on-background bg-primary-container group hover:bg-white transition-all hard-shadow flex flex-col justify-between">
                        @if ($brand->logo)
                            <img src="{{ $brand->logo }}" alt="{{ $brand->name }}" class="h-10 object-contain mb-6" onerror="this.style.display='none'">
                        @else
                            <span class="text-2xl font-black text-on-background mb-6 block tracking-tighter">{{ $brand->name }}</span>
                        @endif
                        <p class="font-body-md text-body-md text-on-background mb-6 line-clamp-3">{{ $brand->description ?? 'Trusted partner in delivering high-quality industrial solutions and services.' }}</p>
                        <a class="font-label-caps text-label-caps text-on-background flex items-center gap-2 group-hover:gap-4 transition-all" href="{{ $brand->url }}">View Brand <span class="material-symbols-outlined">arrow_forward</span></a>
                    </div>
                @endforeach
            </div>
        </section>
    @endif

    {{-- Who We Are --}}
    <section class="py-12 md:py-24 px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto">
        <div class="grid grid-cols-12 gap-gutter items-center">
            <div class="col-span-12 md:col-span-6 border-l-8 border-primary-container pl-6 md:pl-12 py-8">
                <h2 class="font-headline-md text-headline-md mb-8">Integrated Engineering for Global Industry Standards</h2>
                <p class="font-body-lg text-body-lg text-secondary mb-6">
                    {{ $aboutUs->description ?? ($siteInfo->name . ' operates at the intersection of traditional engineering and modern efficiency, providing reliable solutions for complex infrastructures.') }}
                </p>
                <div class="grid grid-cols-2 gap-4 sm:gap-8">
                    <div>
                        <span class="block font-display-lg text-display-lg-mobile md:text-display-lg text-on-background">{{ $categoryList->count() }}+</span>
                        <span class="font-label-caps text-label-caps text-primary">Product Categories</span>
                    </div>
                    <div>
                        <span class="block font-display-lg text-display-lg-mobile md:text-display-lg text-on-background">{{ $brandList->count() }}+</span>
                        <span class="font-label-caps text-label-caps text-primary">Brand Partners</span>
                    </div>
                </div>
            </div>
            <div class="col-span-12 md:col-span-6 grid grid-cols-2 gap-4">
                @foreach ($bannerSmall->take(2) as $twBanner)
                    <div class="aspect-square bg-surface-container overflow-hidden border border-outline {{ $loop->last ? 'mt-8' : '' }}">
                        @if ($twBanner->banner)
                            <img alt="{{ $twBanner->title ?? $siteInfo->name }}" class="w-full h-full object-cover grayscale hover:grayscale-0 transition-all duration-500" src="{{ $twBanner->banner }}" onerror="this.style.opacity=0">
                        @endif
                    </div>
                @endforeach
            </div>
        </div>
    </section>

    {{-- Our Evolution --}}
    <section class="py-12 md:py-24 bg-on-background text-white px-margin-mobile md:px-margin-desktop border-y border-white/10">
        <div class="max-w-max-width mx-auto grid grid-cols-12 gap-gutter items-center">
            <div class="col-span-12 md:col-span-5 mb-12 md:mb-0">
                <span class="font-label-caps text-label-caps text-primary-container mb-4 block uppercase tracking-widest">Growth Story</span>
                <h2 class="font-display-lg text-display-lg-mobile md:text-headline-md lg:text-display-lg mb-8 text-white">
                    Our Evolution:<br>Reliability That Scales With You
                </h2>
                <p class="font-body-lg text-body-lg text-surface-variant mb-6">
                    {{ $aboutUs->description ?? ($siteInfo->name . ' has grown by staying close to the industries we serve, building a catalogue and partner network shaped by real operational needs rather than guesswork.') }}
                </p>
                <div class="space-y-6 mb-10">
                    <div class="flex items-start gap-4">
                        <div class="w-12 h-12 bg-primary-container/10 border border-primary-container flex items-center justify-center shrink-0">
                            <span class="material-symbols-outlined text-primary-container">verified</span>
                        </div>
                        <div>
                            <h4 class="font-headline-sm text-[20px] text-white">Built on Trust</h4>
                            <p class="font-body-md text-surface-variant">{{ $brandList->count() }}+ brand partners integrated into our sourcing and service network.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-4">
                        <div class="w-12 h-12 bg-primary-container/10 border border-primary-container flex items-center justify-center shrink-0">
                            <span class="material-symbols-outlined text-primary-container">public</span>
                        </div>
                        <div>
                            <h4 class="font-headline-sm text-[20px] text-white">Growing Reach</h4>
                            <p class="font-body-md text-surface-variant">Now supporting {{ $industriesList->count() }}+ industry sectors across {{ $projectList->count() }}+ completed projects.</p>
                        </div>
                    </div>
                </div>
                <a class="w-full sm:w-auto inline-block bg-primary-container text-on-background px-10 py-5 font-label-caps text-label-caps font-bold hard-shadow hover:bg-white transition-all" href="{{ route('aboutUs') }}">Learn More About Us</a>
            </div>
            <div class="col-span-12 md:col-span-7">
                <div class="border-2 border-primary-container p-2 hard-shadow relative group">

                        <img alt="{{ $siteInfo->name }} at work" class="w-full h-auto object-cover aspect-video" src="https://c4.wallpaperflare.com/wallpaper/218/834/373/3-316-16-9-aspect-ratio-s-sfw-wallpaper-preview.jpg">

                    <div class="absolute inset-0 bg-primary-container/10 opacity-0 group-hover:opacity-100 transition-opacity pointer-events-none"></div>
                </div>
            </div>
        </div>
    </section>

    {{-- Specialized Solutions --}}
    @if (($serviceCategoryList && $serviceCategoryList->count()) || $twFeaturedService)
        <section class="py-12 md:py-24 bg-on-background text-white px-margin-mobile md:px-margin-desktop border-y border-white/10">
            <div class="max-w-max-width mx-auto">
                <div class="mb-10 md:mb-16">
                    <span class="font-label-caps text-label-caps text-primary-container mb-2 block uppercase tracking-widest">Advanced Capabilities</span>
                    <h2 class="font-headline-md text-headline-md text-white">Specialized Solutions &amp; Technical Services</h2>
                </div>
                <div class="grid grid-cols-12 gap-8">
                    @if ($serviceCategoryList && $serviceCategoryList->count())
                        <div class="col-span-12 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-8 reveal-on-scroll active">
                            @php $twServiceIcons = ['bolt', 'lan', 'straighten', 'fact_check', 'settings_suggest', 'factory']; @endphp
                            @foreach ($serviceCategoryList->take(4) as $index => $serviceCategory)
                                <a href="{{ route('services.dynamic', $serviceCategory->slug) }}" class="p-8 border border-white/10 bg-white/5 hover:border-primary-container transition-all group cursor-pointer hover:bg-white/10 block">
                                    <span class="material-symbols-outlined text-4xl text-primary-container mb-6 group-hover:scale-110 transition-transform">{{ $twServiceIcons[$index % count($twServiceIcons)] }}</span>
                                    <h4 class="font-bold text-lg mb-2">{{ $serviceCategory->name }}</h4>
                                    <p class="text-surface-variant text-body-md">{{ $serviceCategory->tagline ?: 'Technical expertise delivered to specification, on schedule.' }}</p>
                                </a>
                            @endforeach
                        </div>
                    @endif

                    @if ($twFeaturedService)
                        <article class="col-span-12 md:col-span-8 group cursor-pointer relative overflow-hidden border border-on-background">
                            <a href="{{ route('services.dynamic', $twFeaturedService->slug) }}">
                                <div class="aspect-[21/9] bg-surface-container overflow-hidden">
                                    @if ($twFeaturedService->image)
                                        <img alt="{{ $twFeaturedService->title }}" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 grayscale group-hover:grayscale-0" src="{{ $twFeaturedService->image }}">
                                    @endif
                                </div>
                                <div class="absolute bottom-0 left-0 w-full p-5 md:p-8 bg-on-background/90 backdrop-blur-sm text-white transform translate-y-2 group-hover:translate-y-0 transition-transform">
                                    <span class="font-label-caps text-caption text-primary-container mb-2 block">FEATURED SERVICE</span>
                                    <h3 class="font-headline-md text-headline-sm md:text-headline-md mb-4">{{ $twFeaturedService->title }}</h3>
                                    <p class="font-body-md text-surface-variant mb-6 max-w-2xl">{{ \Illuminate\Support\Str::limit(strip_tags($twFeaturedService->meta_description ?? ''), 160) }}</p>
                                    <span class="font-label-caps text-label-caps text-primary-container font-bold flex items-center gap-2">View Service <span class="material-symbols-outlined">arrow_forward</span></span>
                                </div>
                            </a>
                        </article>
                        @if ($twSideServices->count())
                            <div class="col-span-12 md:col-span-4 space-y-8">
                                @foreach ($twSideServices as $sideService)
                                    <article class="group cursor-pointer {{ !$loop->last ? 'border-b border-outline pb-8' : '' }}">
                                        <a href="{{ route('services.dynamic', $sideService->slug) }}">
                                            <div class="aspect-video bg-surface-container overflow-hidden mb-4">
                                                @if ($sideService->image)
                                                    <img alt="{{ $sideService->title }}" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all" src="{{ $sideService->image }}">
                                                @endif
                                            </div>
                                            <h4 class="font-bold text-lg group-hover:text-primary transition-colors">{{ $sideService->title }}</h4>
                                            <p class="text-secondary text-body-md line-clamp-2">{{ \Illuminate\Support\Str::limit(strip_tags($sideService->meta_description ?? ''), 90) }}</p>
                                        </a>
                                    </article>
                                @endforeach
                            </div>
                        @endif
                    @endif
                </div>
            </div>
        </section>
    @endif

    {{-- Support at Scale --}}
    <section class="relative py-16 md:py-32 bg-black overflow-hidden">
        <div class="absolute inset-0 w-full h-full">
            <canvas height="602" id="shader-canvas-home" style="display:block;width:100%;height:100%" width="1280"></canvas>
            <script>
                (function () {
                    const canvas = document.getElementById('shader-canvas-home');
                    if (!canvas) return;
                    function syncSize() {
                        const w = canvas.clientWidth || 1280;
                        const h = canvas.clientHeight || 720;
                        if (canvas.width !== w || canvas.height !== h) {
                            canvas.width = w;
                            canvas.height = h;
                        }
                    }
                    if (typeof ResizeObserver !== 'undefined') {
                        new ResizeObserver(syncSize).observe(canvas);
                    }
                    syncSize();
                    const gl = canvas.getContext('webgl') || canvas.getContext('experimental-webgl');
                    if (!gl) return;
                    const vs = `attribute vec2 a_position;
        varying vec2 v_texCoord;
        void main() {
          v_texCoord = a_position * 0.5 + 0.5;
          gl_Position = vec4(a_position, 0.0, 1.0);
        }`;
                    const fs = `precision highp float;
        uniform float u_time;
        uniform vec2 u_resolution;
        void main() {
            vec2 uv = gl_FragCoord.xy / u_resolution.xy;
            float noise = sin(uv.x * 10.0 + u_time) * cos(uv.y * 10.0 - u_time) * 0.1;
            vec3 color1 = vec3(1.0, 0.84, 0.0);
            vec3 color2 = vec3(0.05, 0.05, 0.05);
            vec3 finalColor = mix(color2, color1, uv.y + noise);
            gl_FragColor = vec4(finalColor * 0.15, 1.0);
        }`;
                    function cs(type, src) {
                        const s = gl.createShader(type);
                        gl.shaderSource(s, src);
                        gl.compileShader(s);
                        return s;
                    }
                    const prog = gl.createProgram();
                    gl.attachShader(prog, cs(gl.VERTEX_SHADER, vs));
                    gl.attachShader(prog, cs(gl.FRAGMENT_SHADER, fs));
                    gl.linkProgram(prog);
                    gl.useProgram(prog);
                    const buf = gl.createBuffer();
                    gl.bindBuffer(gl.ARRAY_BUFFER, buf);
                    gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 1, -1, -1, 1, 1, 1]), gl.STATIC_DRAW);
                    const pos = gl.getAttribLocation(prog, 'a_position');
                    gl.enableVertexAttribArray(pos);
                    gl.vertexAttribPointer(pos, 2, gl.FLOAT, false, 0, 0);
                    const uTime = gl.getUniformLocation(prog, 'u_time');
                    const uRes = gl.getUniformLocation(prog, 'u_resolution');
                    function render(t) {
                        if (typeof ResizeObserver === 'undefined') syncSize();
                        gl.viewport(0, 0, canvas.width, canvas.height);
                        if (uTime) gl.uniform1f(uTime, t * 0.001);
                        if (uRes) gl.uniform2f(uRes, canvas.width, canvas.height);
                        gl.drawArrays(gl.TRIANGLE_STRIP, 0, 4);
                        requestAnimationFrame(render);
                    }
                    render(0);
                })();
            </script>
        </div>
        <div class="relative z-10 px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto text-center">
            <span class="font-label-caps text-label-caps text-primary-container mb-6 block uppercase">Engineering Excellence</span>
            <h2 class="font-display-lg text-display-lg-mobile md:text-display-lg text-white mb-8">Support at Scale</h2>
            <p class="font-body-lg text-body-lg text-surface-variant max-w-3xl mx-auto mb-12">Designed for facility owners and infrastructure leads, our engineering methodology integrates high-tech precision with heavy-duty mechanical implementation.</p>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-8 md:gap-12 text-left max-w-4xl mx-auto">
                @if ($twSupportHighlights->count())
                    @foreach ($twSupportHighlights as $twSupport)
                        <a href="{{ route('supportdetails', $twSupport->slug) }}" class="border-l border-primary-container/30 pl-6 block hover:border-primary-container transition-colors">
                            <h4 class="font-headline-sm text-[20px] text-white mb-2">{{ $twSupport->title }}</h4>
                            <p class="font-body-md text-surface-variant">{{ \Illuminate\Support\Str::limit(strip_tags($twSupport->description ?? ''), 100) ?: 'Dedicated support built around your operational needs.' }}</p>

                        </a>
                    @endforeach

                @endif
            </div>
        </div>
    </section>

    {{-- Industrial Segments --}}
    @if ($industriesList && $industriesList->count())
        <section class="py-12 md:py-24 bg-surface-container px-margin-mobile md:px-margin-desktop">
            <div class="max-w-max-width mx-auto">
                <div class="flex flex-col md:flex-row justify-between items-start md:items-end mb-10 md:mb-16 gap-6">
                    <div>
                        <span class="font-label-caps text-label-caps text-primary mb-2 block">EXPERTISE ACROSS SECTORS</span>
                        <h2 class="font-headline-md text-headline-md">Industrial Segments</h2>
                    </div>
                    <a class="font-label-caps text-label-caps text-on-background border-b-2 border-on-background hover:text-primary hover:border-primary transition-all pb-1" href="{{ route('industries') }}">View All Segments</a>
                </div>
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                    @foreach ($industriesList->take(4) as $index => $industry)
                        <a href="{{ route('industry.dynamic', $industry->slug) }}" class="p-8 {{ $index % 2 == 1 ? 'bg-on-background text-white' : 'bg-background' }} border border-outline hover-lift flex flex-col justify-between h-[280px] sm:h-[320px] transition-all">
                            <span class="material-symbols-outlined text-4xl {{ $index % 2 == 1 ? 'text-primary-container' : 'text-on-background' }}">factory</span>
                            <div>
                                <h3 class="font-headline-sm text-headline-sm mb-2 {{ $index % 2 == 1 ? 'text-primary-container' : '' }}">{{ $industry->title }}</h3>
                                <p class="font-body-md text-body-md {{ $index % 2 == 1 ? 'text-surface-variant' : 'text-secondary' }}">{{ \Illuminate\Support\Str::limit($industry->short_description, 90) }}</p>
                            </div>
                        </a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Why Choose Us --}}
    @if ($whyChooseUsList && $whyChooseUsList->count())
        <section class="py-12 md:py-24 bg-background px-margin-mobile md:px-margin-desktop">
            <div class="max-w-max-width mx-auto">
                <div class="text-center mb-10 md:mb-16">
                    <span class="font-label-caps text-label-caps text-primary mb-2 block uppercase tracking-widest">The {{ $siteInfo->name }} Edge</span>
                    <h2 class="font-headline-md text-headline-md">Why Businesses Choose Us</h2>
                </div>
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
                    @foreach ($whyChooseUsList as $twWhyChooseUs)
                        <div class="p-8 border border-outline bg-white hover:border-primary-container transition-colors group">
                            @if ($twWhyChooseUs->icon)
                                <img src="{{ $twWhyChooseUs->icon }}" alt="{{ $twWhyChooseUs->title }}" class="h-12 w-12 object-contain mb-6 group-hover:scale-110 transition-transform">
                            @endif
                            <h3 class="font-headline-sm text-[20px] mb-4">{{ $twWhyChooseUs->title }}</h3>
                            <p class="text-secondary font-body-md">{{ $twWhyChooseUs->description }}</p>
                        </div>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Industrial Insights --}}
    @if ($twMoreIndustries->count())
        <section class="py-12 md:py-24 bg-white px-margin-mobile md:px-margin-desktop">
            <div class="max-w-max-width mx-auto">
                <div class="flex justify-between items-end mb-10 md:mb-16">
                    <div>
                        <span class="font-label-caps text-label-caps text-primary mb-2 block">SECTOR SPOTLIGHT</span>
                        <h2 class="font-headline-md text-headline-md">Industrial Insights</h2>
                    </div>
                    <a href="{{ route('industries') }}" class="hidden sm:inline-flex font-label-caps text-label-caps text-on-background border-b-2 border-on-background hover:text-primary hover:border-primary transition-all pb-1">View All</a>
                </div>
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-8">
                    @foreach ($twMoreIndustries as $industry)
                        <article class="group cursor-pointer transition-all">
                            <a href="{{ route('industry.dynamic', $industry->slug) }}">
                                <div class="aspect-[16/9] bg-surface-container overflow-hidden mb-6 border border-outline">
                                    @if ($industry->image)
                                        <img alt="{{ $industry->title }}" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500 grayscale group-hover:grayscale-0" src="{{ $industry->image }}">
                                    @endif
                                </div>
                                <h3 class="font-headline-sm text-headline-sm mb-3 group-hover:text-primary transition-colors">{{ $industry->title }}</h3>
                                <span class="font-label-caps text-label-caps text-on-background font-bold border-b-2 border-primary-container pb-1 group-hover:bg-primary-container transition-all inline-block">Learn More</span>
                            </a>
                        </article>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Request Full Capabilities Overview --}}
    <section class="py-16 bg-primary-container">
        <div class="max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop flex flex-col md:flex-row items-center justify-between gap-8">
            <div class="flex flex-col sm:flex-row items-center gap-4 sm:gap-6 text-center sm:text-left">
                <div class="w-16 h-16 bg-on-background text-primary-container flex items-center justify-center shrink-0">
                    <span class="material-symbols-outlined text-4xl">fact_check</span>
                </div>
                <div>
                    <h3 class="font-headline-sm text-on-background">Complete Capabilities Overview</h3>
                    <p class="font-body-md text-on-background/70">Talk to our team for a full breakdown of our product range, technical services and support capacity.</p>
                </div>
            </div>
            <a href="{{ route('contactUs') }}" class="w-full sm:w-auto bg-on-background text-primary-container px-10 py-4 font-label-caps text-label-caps font-bold hard-shadow hover:bg-white hover:text-on-background transition-all flex items-center justify-center gap-2">
                Request Overview <span class="material-symbols-outlined">arrow_forward</span>
            </a>
        </div>
    </section>

    {{-- Engagement CTA --}}
    <section class="relative py-16 md:py-24 bg-on-background text-white overflow-hidden">
        <div class="relative z-10 px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto text-center">
            <h2 class="font-display-lg text-display-lg-mobile md:text-display-lg mb-8">Ready to Optimize Your Industrial Core?</h2>
            <p class="font-body-lg text-body-lg text-surface-variant max-w-2xl mx-auto mb-12">Whether you need immediate maintenance or a full-scale engineering overhaul, our team is ready to help.</p>
            <div class="flex flex-col sm:flex-row gap-6 justify-center">
                <a class="w-full sm:w-auto bg-primary-container text-on-background px-12 py-5 font-label-caps text-label-caps font-bold hard-shadow hover:bg-white transition-all" href="{{ route('contactUs') }}">Hire Our Team</a>
                <a class="w-full sm:w-auto bg-transparent border-2 border-white px-12 py-5 font-label-caps text-label-caps font-bold hover:bg-white hover:text-on-background transition-all" href="{{ route('contactUs') }}">Request Consultation</a>
            </div>
        </div>
    </section>

@endsection

@section('scripts')
<script>
    (function () {
        var slider = document.getElementById('heroSlider');
        if (!slider) return;

        var slides = slider.querySelectorAll('.hero-slide');
        var dots = slider.querySelectorAll('.hero-slide-dot');
        if (slides.length <= 1) return;

        var current = 0;
        var timer;

        function goTo(index) {
            slides[current].classList.remove('opacity-100', 'z-10');
            slides[current].classList.add('opacity-0', 'z-0');
            if (dots[current]) {
                dots[current].classList.remove('bg-primary-container');
                dots[current].classList.add('bg-transparent');
            }

            current = index;

            slides[current].classList.remove('opacity-0', 'z-0');
            slides[current].classList.add('opacity-100', 'z-10');
            if (dots[current]) {
                dots[current].classList.remove('bg-transparent');
                dots[current].classList.add('bg-primary-container');
            }
        }

        function next() {
            goTo((current + 1) % slides.length);
        }

        function start() {
            timer = setInterval(next, 4000);
        }

        dots.forEach(function (dot) {
            dot.addEventListener('click', function () {
                clearInterval(timer);
                goTo(parseInt(dot.dataset.index, 10));
                start();
            });
        });

        start();
    })();
</script>
@endsection

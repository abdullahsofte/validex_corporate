@extends('website.layouts.tw')

@section('title', $siteInfo->name . ' | Industries & Solutions')
@section('description', $siteInfo->name . ' delivers precision-engineered products and technical services across every major industrial segment.')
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

    @php
        $twSolutionCategories = \App\Models\ServiceCategory::whereNull('deleted_at')->where('status', 'Active')->orderBy('sorting')->get();
        $twIndustryBrands = \App\Models\Brand::where('status', 'Active')->orderBy('sorting')->get();
        $twIndustryIcons = ['factory', 'bolt', 'science', 'landscape', 'precision_manufacturing', 'construction', 'local_shipping', 'biotech'];
    @endphp

    {{-- Interactive Hero Section --}}
    <section class="relative min-h-[716px] flex items-center justify-center overflow-hidden bg-background border-b border-outline-variant">
        <canvas id="hero-canvas"></canvas>
        <div class="hero-content text-center px-margin-mobile md:px-margin-desktop max-w-max-width mx-auto w-full py-20 pointer-events-none">
            <h1 class="font-headline-lg-mobile md:font-headline-xl text-headline-lg-mobile md:text-headline-xl text-on-surface mb-6 uppercase">
                Powering <span class="text-primary-container">Global</span> Infrastructure
            </h1>
            <p class="font-body-md text-body-md text-secondary max-w-2xl mx-auto mb-4 pointer-events-auto">
                Delivering precision-engineered solutions across core industrial segments. We provide the technology, equipment, and expertise required for mission-critical operations.
            </p>
            <p class="font-body-md text-body-md text-secondary max-w-3xl mx-auto mb-10 pointer-events-auto">
                From automation to energy management, {{ $siteInfo->name }} is at the forefront of industrial support. We engineer resilience and efficiency into every facet of heavy industry.
            </p>
            <div class="flex flex-col sm:flex-row gap-4 justify-center pointer-events-auto">
                <a href="{{ route('services') }}" class="industrial-button-primary px-8 py-4 font-label-caps text-label-caps uppercase font-bold tracking-widest">Explore Solutions</a>
                <a href="#industry-grid" class="industrial-button-secondary px-8 py-4 font-label-caps text-label-caps uppercase font-bold tracking-widest flex items-center justify-center gap-2">
                    View Matrix <span class="material-symbols-outlined">grid_view</span>
                </a>
            </div>
        </div>
    </section>

    {{-- Industry Grid --}}
    <section id="industry-grid" class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest border-b border-outline-variant">
        <div class="max-w-max-width mx-auto">
            <div class="mb-16 flex flex-col md:flex-row md:items-end justify-between gap-8">
                <div>
                    <div class="font-label-caps text-label-caps text-primary-container mb-4 uppercase tracking-widest flex items-center gap-2">
                        <span class="w-8 h-1 bg-primary-container"></span> Sector Matrix
                    </div>
                    <h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface uppercase">Operational Domains</h2>
                </div>
                <a href="{{ route('services') }}" class="industrial-button-primary px-6 py-3 font-label-caps text-label-caps uppercase font-bold w-fit">View All Solutions</a>
            </div>

            @if ($industries && $industries->count())
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
                    @foreach ($industries as $index => $industry)
                        <a href="{{ route('industry.dynamic', $industry->slug) }}" class="bg-surface-container-low border border-outline-variant flex flex-col group hover:border-primary-container transition-colors relative overflow-hidden h-full">
                            <div class="h-40 overflow-hidden relative bg-surface-container">
                                @if ($industry->image)
                                    <img src="{{ $industry->image }}" alt="{{ $industry->title }}" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500 grayscale group-hover:grayscale-0" onerror="this.style.display='none'">
                                @endif
                                <div class="absolute inset-0 bg-background/60 group-hover:bg-background/20 transition-colors duration-300"></div>
                            </div>
                            <div class="p-6 flex flex-col flex-grow">
                                <div class="flex items-center gap-3 mb-3">
                                    <span class="material-symbols-outlined text-3xl text-secondary group-hover:text-primary-container transition-colors">{{ $twIndustryIcons[$index % count($twIndustryIcons)] }}</span>
                                    <h3 class="font-label-caps text-label-caps uppercase text-on-surface font-bold">{{ $industry->title }}</h3>
                                </div>
                                <p class="font-body-sm text-body-sm text-secondary mb-6 flex-grow">{{ \Illuminate\Support\Str::limit($industry->short_description, 90) }}</p>
                                <span class="industrial-button-secondary w-full py-2 font-label-caps text-label-caps uppercase flex justify-center items-center gap-2 mt-auto">
                                    View Sector <span class="material-symbols-outlined text-sm">arrow_forward</span>
                                </span>
                            </div>
                        </a>
                    @endforeach
                </div>
            @else
                <div class="border border-outline-variant bg-surface-container-low p-16 text-center">
                    <span class="material-symbols-outlined text-5xl text-secondary mb-4 inline-block">factory</span>
                    <p class="font-body-md text-body-md text-secondary">Our industry segment directory is being updated. Please check back soon, or get in touch to discuss your sector directly.</p>
                    <a href="{{ route('contactUs') }}" class="industrial-button-primary inline-block mt-8 px-8 py-3 font-label-caps text-label-caps uppercase font-bold">Contact Us</a>
                </div>
            @endif
        </div>
    </section>

    {{-- Solutions Carousel --}}
    @if ($twSolutionCategories && $twSolutionCategories->count())
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-low border-b border-outline-variant">
            <div class="max-w-max-width mx-auto">
                <div class="mb-16 flex flex-col md:flex-row md:items-end justify-between gap-8">
                    <div>
                        <div class="font-label-caps text-label-caps text-primary-container mb-4 uppercase tracking-widest flex items-center gap-2">
                            <span class="w-8 h-1 bg-primary-container"></span> Core Capabilities
                        </div>
                        <h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface uppercase">Our Solutions</h2>
                    </div>
                    <a href="{{ route('services') }}" class="industrial-button-primary px-6 py-3 font-label-caps text-label-caps uppercase font-bold w-fit">View All Solutions</a>
                </div>
                <div class="flex overflow-x-auto gap-8 pb-8 hide-scrollbar snap-x">
                    @php $twSolutionIcons = ['precision_manufacturing', 'settings_suggest', 'route', 'electric_meter', 'straighten', 'bolt']; @endphp
                    @foreach ($twSolutionCategories as $index => $item)
                        <a href="{{ route('services.dynamic', $item->slug) }}" class="min-w-[300px] md:min-w-[400px] h-64 flex flex-col items-start justify-center p-8 border border-outline-variant bg-background hover:border-primary-container transition-colors group cursor-pointer snap-start relative overflow-hidden">
                            <div class="absolute top-0 left-0 w-1 h-full bg-primary-container transform -translate-x-full group-hover:translate-x-0 transition-transform duration-300"></div>
                            <span class="material-symbols-outlined text-4xl text-secondary group-hover:text-primary-container mb-6 transition-colors">{{ $twSolutionIcons[$index % count($twSolutionIcons)] }}</span>
                            <h3 class="font-headline-lg-mobile text-headline-lg-mobile font-black uppercase text-secondary group-hover:text-on-surface transition-colors">{{ $item->name }}</h3>
                            <p class="font-body-sm text-body-sm text-secondary mt-2 opacity-0 group-hover:opacity-100 transition-opacity duration-300">{{ $item->tagline ?: 'Technical expertise delivered to specification.' }}</p>
                        </a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Company Details Section --}}
    <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest border-b border-outline-variant">
        <div class="max-w-max-width mx-auto">
            <div class="font-label-caps text-label-caps text-primary-container mb-4 uppercase tracking-widest flex items-center gap-2">
                <span class="w-8 h-1 bg-primary-container"></span> Corporate Overview
            </div>
            <h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface uppercase mb-8">Engineering the Future</h2>
            <div class="max-w-4xl text-secondary space-y-6 font-body-md text-body-md">
                <p>
                    At {{ $siteInfo->name }}, we believe that the backbone of modern industry relies on dependable technical infrastructure. Our teams deploy proven products and hands-on expertise to the demanding environments our clients operate in daily.
                </p>
                <p>
                    We work to ensure legacy equipment can interface reliably with modern operational needs, helping traditional industries reduce downtime and improve efficiency across the board. We are not just a supplier; we are a technical partner in your operations.
                </p>
            </div>
        </div>
    </section>

    {{-- Brands Section --}}
    @if ($twIndustryBrands && $twIndustryBrands->count())
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-background border-b border-outline-variant">
            <div class="max-w-max-width mx-auto">
                <div class="flex flex-col md:flex-row md:items-end justify-between gap-8 mb-16">
                    <div class="max-w-3xl">
                        <h2 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface uppercase mb-6">Strategic Partnerships</h2>
                        <p class="font-body-md text-body-md text-secondary">
                            We maintain distribution and service relationships with trusted manufacturing and technology brands, ensuring reliable, warranty-backed products.
                        </p>
                    </div>
                    <a href="{{ route('allBrands') }}" class="industrial-button-primary px-6 py-3 font-label-caps text-label-caps uppercase font-bold w-fit">View All Brands</a>
                </div>
                <div class="flex flex-wrap justify-center md:justify-start gap-8 md:gap-16 opacity-50 grayscale hover:grayscale-0 transition-all duration-500">
                    @foreach ($twIndustryBrands as $brand)
                        <a href="{{ $brand->url }}" class="flex items-center justify-center p-4 border border-outline-variant w-48 h-24 hover:border-primary-container transition-colors">
                            @if ($brand->logo)
                                <img src="{{ $brand->logo }}" alt="{{ $brand->name }}" class="max-h-16 max-w-full object-contain" onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                                <span class="font-headline-lg text-headline-lg font-black uppercase text-secondary" style="display:none;">{{ $brand->name }}</span>
                            @else
                                <span class="font-headline-lg text-headline-lg font-black uppercase text-secondary">{{ $brand->name }}</span>
                            @endif
                        </a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

@endsection

@section('scripts')
<script>
    // Simple Particle System for Hero Background
    (function () {
        const canvas = document.getElementById('hero-canvas');
        if (!canvas) return;
        const ctx = canvas.getContext('2d');

        let width, height;
        let particles = [];

        function resize() {
            width = canvas.width = window.innerWidth;
            height = canvas.height = canvas.closest('section').offsetHeight;
        }

        window.addEventListener('resize', resize);
        resize();

        class Particle {
            constructor() {
                this.x = Math.random() * width;
                this.y = Math.random() * height;
                this.size = Math.random() * 2 + 1;
                this.speedX = Math.random() * 1 - 0.5;
                this.speedY = Math.random() * 1 - 0.5;
                this.color = '#333333';
            }
            update(mouse) {
                this.x += this.speedX;
                this.y += this.speedY;

                if (this.x > width) this.x = 0;
                if (this.x < 0) this.x = width;
                if (this.y > height) this.y = 0;
                if (this.y < 0) this.y = height;

                if (mouse.x != null && mouse.y != null) {
                    let dx = mouse.x - this.x;
                    let dy = mouse.y - (this.y + canvas.getBoundingClientRect().top);
                    let distance = Math.sqrt(dx * dx + dy * dy);

                    if (distance < 100) {
                        this.color = '#fbc02d';
                        this.x -= dx * 0.05;
                        this.y -= dy * 0.05;
                    } else {
                        this.color = '#333333';
                    }
                }
            }
            draw() {
                ctx.fillStyle = this.color;
                ctx.beginPath();
                ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
                ctx.fill();
            }
        }

        for (let i = 0; i < 100; i++) {
            particles.push(new Particle());
        }

        let mouse = { x: null, y: null };
        canvas.addEventListener('mousemove', (e) => {
            mouse.x = e.x;
            mouse.y = e.y;
        });
        canvas.addEventListener('mouseleave', () => {
            mouse.x = null;
            mouse.y = null;
        });

        function animate() {
            ctx.clearRect(0, 0, width, height);

            for (let i = 0; i < particles.length; i++) {
                for (let j = i; j < particles.length; j++) {
                    let dx = particles[i].x - particles[j].x;
                    let dy = particles[i].y - particles[j].y;
                    let distance = Math.sqrt(dx * dx + dy * dy);

                    if (distance < 100) {
                        ctx.beginPath();
                        ctx.strokeStyle = `rgba(51, 51, 51, ${1 - distance / 100})`;
                        ctx.lineWidth = 0.5;
                        ctx.moveTo(particles[i].x, particles[i].y);
                        ctx.lineTo(particles[j].x, particles[j].y);
                        ctx.stroke();
                    }
                }
                particles[i].update(mouse);
                particles[i].draw();
            }
            requestAnimationFrame(animate);
        }

        animate();
    })();
</script>
@endsection

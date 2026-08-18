@extends('website.layouts.tw')

@section('title', $siteInfo->name . ' | Solutions')
@section('description', $siteInfo->name . ' provides end-to-end technical solutions across critical industrial sectors, engineered to maximize operational efficiency.')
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
        $twServiceBrands = \App\Models\Brand::where('status', 'Active')->orderBy('sorting')->get();
        $twServiceBlogs = \App\Models\Blog::where('status', 'Active')->latest()->take(3)->get();
        $twServiceIcons = ['precision_manufacturing', 'science', 'biotech', 'devices', 'hardware', 'flight', 'category', 'ac_unit', 'router', 'straighten', 'health_and_safety', 'radar', 'factory', 'dns', 'vaccines', 'local_shipping', 'water_drop', 'air', 'checkroom', 'build'];
    @endphp

    {{-- Shader Background Container --}}
    <div class="fixed inset-0 z-[-1] pointer-events-none">
        <canvas class="w-full h-full" id="bg-canvas"></canvas>
    </div>

    {{-- Hero Section --}}
    <header class="relative min-h-[70vh] flex items-center justify-center text-white overflow-hidden animate-fade-in-up">
        <div class="absolute inset-0 z-0 opacity-30">
            @if ($serviceList && $serviceList->count() && $serviceList->first()->image)
                <img class="w-full h-full object-cover grayscale brightness-50" alt="{{ $siteInfo->name }}" src="{{ $serviceList->first()->image }}">
            @endif
            <div class="absolute inset-0 bg-gradient-to-b from-transparent to-[#0a0a0a]"></div>
        </div>
        <div class="relative z-10 w-full max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop">
            <div class="max-w-3xl flex flex-col gap-6">
                <div class="font-label-mono text-[#ffc810] uppercase tracking-widest flex items-center gap-2">
                    <span class="w-8 h-[1px] bg-[#ffc810]"></span> Comprehensive Industrial Hub
                </div>
                <h1 class="font-display-lg text-display-lg text-white">
                    SYSTEMS FOR<br>
                    <span class="text-[#ffc810]">SCALE</span>
                </h1>
                <p class="font-body-lg text-body-lg text-white/80 border-l-2 border-[#ffc810] pl-4">
                    The complete ecosystem for industrial advancement. {{ $siteInfo->name }} provides end-to-end technical solutions engineered to maximize operational efficiency and structural integrity.
                </p>
            </div>
        </div>
    </header>

    {{-- Main Content Canvas --}}
    <main class="w-full max-w-max-width mx-auto py-12 px-margin-mobile md:px-margin-desktop flex flex-col gap-32">

        {{-- Catalog of Deployments --}}
        <section class="flex flex-col gap-12 animate-fade-in-up delay-100">
            <div class="flex flex-col md:flex-row justify-between items-end gap-6 border-b border-white/20 pb-6">
                <div>
                    <h2 class="font-headline-lg-mobile md:font-headline-lg text-white">CATALOG OF DEPLOYMENTS</h2>
                    <p class="font-body-md text-white/70 mt-2">Integrated systems ready for immediate industrial application.</p>
                </div>
            </div>

            @if ($serviceList && $serviceList->count())
                <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-5 gap-4">
                    @foreach ($serviceList as $index => $service)
                        <a href="{{ route('services.dynamic', $service->slug) }}" class="group relative flex flex-col items-center text-center p-6 bg-white/5 border border-white/10 rounded-sm hover:bg-[#ffc810] hover:text-black hover:-translate-y-1 transition-all duration-300 cursor-pointer">
                            <span class="material-symbols-outlined text-4xl mb-4 text-[#ffc810] group-hover:text-black transition-colors">{{ $twServiceIcons[$index % count($twServiceIcons)] }}</span>
                            <h3 class="font-label-mono text-sm tracking-wide uppercase">{{ $service->title }}</h3>
                            <div class="absolute inset-0 border border-[#ffc810] opacity-0 group-hover:opacity-100 transition-opacity"></div>
                        </a>
                    @endforeach
                </div>
            @else
                <div class="border border-white/10 bg-white/5 p-16 text-center rounded-sm">
                    <span class="material-symbols-outlined text-5xl text-[#ffc810] mb-4 inline-block">precision_manufacturing</span>
                    <p class="font-body-md text-white/70">Our deployment catalog is being updated. Get in touch to discuss the systems you need.</p>
                    <a href="{{ route('contactUs') }}" class="inline-block mt-8 bg-[#ffc810] text-black px-8 py-3 font-label-mono text-sm uppercase tracking-widest font-bold">Contact Us</a>
                </div>
            @endif
        </section>

        {{-- Brand Carousel --}}
        @if ($twServiceBrands && $twServiceBrands->count())
            <section class="flex flex-col gap-8 animate-fade-in-up">
                <div class="flex justify-between items-center border-b border-white/20 pb-4">
                    <h2 class="font-headline-md text-white">BRANDS WE REPRESENT</h2>
                </div>
                <div class="carousel-track hide-scrollbar gap-6 pb-4">
                    @foreach ($twServiceBrands as $brand)
                        <a href="{{ $brand->url }}" class="carousel-item flex-none w-72 bg-white/5 border border-white/10 p-6 flex flex-col gap-8 hover:border-[#ffc810] transition-colors group">
                            @if ($brand->logo)
                                <img src="{{ $brand->logo }}" alt="{{ $brand->name }}" class="h-10 object-contain" onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                                <div class="text-2xl font-display-lg text-white/40 group-hover:text-white transition-colors" style="display:none;">{{ $brand->name }}</div>
                            @else
                                <div class="text-3xl font-display-lg text-white/40 group-hover:text-white transition-colors">{{ $brand->name }}</div>
                            @endif
                        </a>
                    @endforeach
                </div>
            </section>
        @endif

        {{-- Engineering Insights Blog Strip --}}
        @if ($twServiceBlogs && $twServiceBlogs->count())
            <section class="flex flex-col gap-8 animate-fade-in-up">
                <div class="border-b border-white/20 pb-4">
                    <h2 class="font-headline-md text-white">ENGINEERING INSIGHTS</h2>
                </div>
                <div class="carousel-track hide-scrollbar gap-6 pb-4">
                    @foreach ($twServiceBlogs as $post)
                        <a href="{{ route('article', $post->slug) }}" class="carousel-item flex-none w-80 group cursor-pointer">
                            <div class="h-48 bg-white/10 mb-4 overflow-hidden relative">
                                <div class="absolute inset-0 bg-[#ffc810]/0 group-hover:bg-[#ffc810]/20 transition-colors z-10"></div>
                                @if ($post->image)
                                    <img src="{{ $post->image }}" alt="{{ $post->title }}" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all duration-500" onerror="this.style.display='none'">
                                @endif
                            </div>
                            <h3 class="font-headline-md text-lg text-white group-hover:text-[#ffc810] transition-colors leading-tight">{{ $post->title }}</h3>
                        </a>
                    @endforeach
                </div>
            </section>
        @endif

        {{-- Dedicated Content Section --}}
        <section class="py-16 border-y border-white/10 animate-fade-in-up delay-300">
            <div class="max-w-4xl mx-auto text-center">
                <h2 class="font-headline-lg text-white mb-6">ENGINEERING FOR THE UNCOMPROMISING</h2>
                <p class="font-body-lg text-white/70 leading-relaxed mb-8 text-justify md:text-center">
                    {{ $siteInfo->name }} does not just supply tools; we support the operational backbone of modern industry. Our mission is to bridge the gap between mechanical systems and the day-to-day realities of running a facility, giving enterprises the products and technical support they need to scale with confidence.
                </p>
                <div class="w-16 h-1 bg-[#ffc810] mx-auto"></div>
            </div>
        </section>

        {{-- Final Inquiry CTA --}}
        <section class="py-24 flex flex-col items-center justify-center text-center bg-[#ffc810] text-black rounded-sm animate-fade-in-up mt-12 relative overflow-hidden group">
            <div class="absolute inset-0 bg-[linear-gradient(to_right,#00000012_1px,transparent_1px),linear-gradient(to_bottom,#00000012_1px,transparent_1px)] bg-[size:40px_40px] opacity-20"></div>
            <div class="relative z-10 flex flex-col items-center max-w-2xl px-6">
                <h2 class="font-display-lg text-4xl md:text-5xl font-black mb-4">INITIATE DEPLOYMENT</h2>
                <p class="font-body-md text-black/80 mb-8 font-medium">
                    Connect with our engineering specialists to spec out your custom industrial solution. We provide nationwide delivery, integration support, and rigorous lifecycle maintenance.
                </p>
                <a href="{{ route('contactUs') }}" class="bg-black text-[#ffc810] px-12 py-4 font-headline-md uppercase tracking-widest text-sm hover:bg-black/80 transition-colors flex items-center gap-3">
                    SUBMIT TECHNICAL INQUIRY <span class="material-symbols-outlined">arrow_forward</span>
                </a>
            </div>
        </section>

    </main>

@endsection

@section('scripts')
<script>
    // Background shader for #bg-canvas
    (function () {
        var canvas = document.getElementById('bg-canvas');
        if (!canvas) return;

        var gl = canvas.getContext('webgl') || canvas.getContext('experimental-webgl');
        if (!gl) return;

        function syncSize() {
            var w = canvas.clientWidth || window.innerWidth;
            var h = canvas.clientHeight || window.innerHeight;
            if (canvas.width !== w || canvas.height !== h) {
                canvas.width = w;
                canvas.height = h;
            }
        }

        if (typeof ResizeObserver !== 'undefined') {
            new ResizeObserver(syncSize).observe(canvas);
        } else {
            window.addEventListener('resize', syncSize);
        }
        syncSize();

        var vertexSource = [
            'attribute vec2 a_position;',
            'varying vec2 v_texCoord;',
            'void main() {',
            '    v_texCoord = a_position * 0.5 + 0.5;',
            '    gl_Position = vec4(a_position, 0.0, 1.0);',
            '}'
        ].join('\n');

        var fragmentSource = [
            'precision highp float;',
            'uniform float u_time;',
            'uniform vec2 u_resolution;',
            'varying vec2 v_texCoord;',
            'void main() {',
            '    vec2 uv = v_texCoord;',
            '    float time = u_time * 0.2;',
            '    vec2 grid = fract(uv * 40.0);',
            '    float gridLine = step(0.98, grid.x) + step(0.98, grid.y);',
            '    vec3 color = vec3(0.05, 0.05, 0.05);',
            '    color += gridLine * 0.03;',
            '    float glow = smoothstep(0.4, 0.5, sin(uv.x * 2.0 + uv.y * 1.5 + time)) * 0.05;',
            '    color += vec3(1.0, 0.78, 0.06) * glow;',
            '    float vignette = 1.0 - length(uv - 0.5) * 0.8;',
            '    color *= vignette;',
            '    gl_FragColor = vec4(color, 1.0);',
            '}'
        ].join('\n');

        function compile(type, source) {
            var shader = gl.createShader(type);
            gl.shaderSource(shader, source);
            gl.compileShader(shader);
            if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
                console.error(gl.getShaderInfoLog(shader));
                gl.deleteShader(shader);
                return null;
            }
            return shader;
        }

        var vertexShader = compile(gl.VERTEX_SHADER, vertexSource);
        var fragmentShader = compile(gl.FRAGMENT_SHADER, fragmentSource);
        if (!vertexShader || !fragmentShader) return;

        var program = gl.createProgram();
        gl.attachShader(program, vertexShader);
        gl.attachShader(program, fragmentShader);
        gl.linkProgram(program);
        if (!gl.getProgramParameter(program, gl.LINK_STATUS)) {
            console.error(gl.getProgramInfoLog(program));
            return;
        }
        gl.useProgram(program);

        var buffer = gl.createBuffer();
        gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
        gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 1, -1, -1, 1, 1, 1]), gl.STATIC_DRAW);

        var position = gl.getAttribLocation(program, 'a_position');
        gl.enableVertexAttribArray(position);
        gl.vertexAttribPointer(position, 2, gl.FLOAT, false, 0, 0);

        var uTime = gl.getUniformLocation(program, 'u_time');
        var uResolution = gl.getUniformLocation(program, 'u_resolution');

        var reduceMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

        function render(t) {
            gl.viewport(0, 0, canvas.width, canvas.height);
            if (uTime) gl.uniform1f(uTime, reduceMotion ? 0 : t * 0.001);
            if (uResolution) gl.uniform2f(uResolution, canvas.width, canvas.height);
            gl.drawArrays(gl.TRIANGLE_STRIP, 0, 4);
            if (!reduceMotion) requestAnimationFrame(render);
        }
        render(0);
    })();
</script>
@endsection

@extends('website.layouts.tw')

@section('title', $siteInfo->name . ' | Brand Partners')
@section('description', 'Explore the trusted brand partners and manufacturers behind ' . $siteInfo->name . "'s industrial product catalogue.")
@section('body_class', 'page-brands')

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
                "borderRadius": {
                    "DEFAULT": "0.5rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
                },
                "spacing": {
                    "margin-mobile": "16px",
                    "margin-desktop": "64px",
                    "unit": "8px",
                    "container-max": "1280px",
                    "gutter": "24px"
                },
                "fontFamily": {
                    "headline-md": ["Montserrat"],
                    "display-lg": ["Montserrat"],
                    "label-sm": ["Inter"],
                    "label-md": ["Inter"],
                    "headline-sm": ["Montserrat"],
                    "display-lg-mobile": ["Montserrat"],
                    "body-lg": ["Inter"],
                    "body-md": ["Inter"]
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

    @php
        $twCategoryList = \App\Models\Category::where('type', 'Main')->where('status', 'Active')->orderBy('sorting')->get();
        $twServiceCategoryList = \App\Models\ServiceCategory::where('status', 'Active')->orderBy('sorting')->get();
        $twIndustriesList = \App\Models\Industry::where('status', 'Active')->orderBy('sorting')->get();
    @endphp

    <main>

        {{-- Hero --}}
        <section class="relative py-24 md:py-36 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest overflow-hidden border-b border-surface-variant">
            <div class="absolute inset-0 opacity-20" style="background-image: radial-gradient(circle at 20% 20%, rgba(255,215,0,0.25), transparent 45%), radial-gradient(circle at 80% 60%, rgba(255,215,0,0.15), transparent 40%);"></div>
            <div class="relative z-10 max-w-container-max mx-auto text-center">
                <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container">Precision Partnerships</span>
                <h1 class="font-display-lg-mobile md:font-display-lg text-primary max-w-3xl mx-auto leading-tight mt-6">
                    Trusted by Industry. Backed by Global Brands.
                </h1>
                <p class="font-body-lg text-on-surface-variant max-w-2xl mx-auto mt-6">
                    {{ $siteInfo->name }} sources genuine, warranty-backed products from a curated network of manufacturers &mdash; giving your operations reliable performance from day one.
                </p>
                <div class="flex flex-col sm:flex-row gap-4 justify-center mt-10">
                    <a href="{{ route('products.index') }}" class="btn-primary px-8 py-3 rounded font-label-md text-label-md inline-flex items-center justify-center gap-2">
                        Explore Products
                        <span class="material-symbols-outlined text-sm">arrow_forward</span>
                    </a>
                    <a href="{{ route('contactUs') }}" class="px-8 py-3 rounded font-label-md text-label-md inline-flex items-center justify-center gap-2 border border-surface-variant text-primary hover:border-primary-container transition-colors">
                        Get a Quote
                    </a>
                </div>
            </div>
        </section>

        {{-- Why Partner With Us --}}
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest">
            <div class="max-w-container-max mx-auto">
                <div class="text-center mb-16">
                    <h2 class="font-headline-md text-headline-md text-primary mb-4">Why Partner With Us</h2>
                    <p class="font-body-md text-on-surface-variant max-w-2xl mx-auto">Built on quality assurance, responsive support and a growing catalogue of specification-grade products.</p>
                </div>
                <div class="relative">
                    <div class="hidden md:block absolute left-1/2 top-0 bottom-0 w-px bg-surface-variant -translate-x-1/2"></div>
                    <div class="space-y-16">
                        <div class="flex flex-col md:flex-row items-center justify-between gap-8 w-full">
                            <div class="md:w-5/12 text-center md:text-right">
                                <h3 class="font-headline-sm text-headline-sm text-primary mb-2">Quality Assured</h3>
                                <p class="font-body-md text-on-surface-variant">Genuine, warranty-backed products sourced directly from trusted manufacturers &mdash; no grey-market substitutes.</p>
                            </div>
                            <div class="w-12 h-12 rounded-full bg-surface-container border-2 border-primary-container flex items-center justify-center z-10 flex-shrink-0">
                                <span class="material-symbols-outlined text-primary-container">verified</span>
                            </div>
                            <div class="md:w-5/12"></div>
                        </div>
                        <div class="flex flex-col md:flex-row-reverse items-center justify-between gap-8 w-full">
                            <div class="md:w-5/12 text-center md:text-left">
                                <h3 class="font-headline-sm text-headline-sm text-primary mb-2">Expert Support</h3>
                                <p class="font-body-md text-on-surface-variant">Responsive technical assistance for procurement, specification and after-sales maintenance.</p>
                            </div>
                            <div class="w-12 h-12 rounded-full bg-surface-container border-2 border-primary-container flex items-center justify-center z-10 flex-shrink-0">
                                <span class="material-symbols-outlined text-primary-container">support_agent</span>
                            </div>
                            <div class="md:w-5/12"></div>
                        </div>
                        <div class="flex flex-col md:flex-row items-center justify-between gap-8 w-full">
                            <div class="md:w-5/12 text-center md:text-right">
                                <h3 class="font-headline-sm text-headline-sm text-primary mb-2">Wide Selection</h3>
                                <p class="font-body-md text-on-surface-variant">A growing catalogue spanning {{ $twCategoryList->count() }}+ product categories and {{ $brandList->count() }}+ brand partners.</p>
                            </div>
                            <div class="w-12 h-12 rounded-full bg-surface-container border-2 border-primary-container flex items-center justify-center z-10 flex-shrink-0">
                                <span class="material-symbols-outlined text-primary-container">inventory_2</span>
                            </div>
                            <div class="md:w-5/12"></div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        {{-- Product Categories --}}
        @if ($twCategoryList->count())
            <section class="py-24 px-margin-mobile md:px-margin-desktop bg-background">
                <div class="max-w-container-max mx-auto">
                    <div class="flex justify-between items-end mb-12">
                        <div>
                            <h2 class="font-headline-md text-headline-md text-primary mb-2">Product Categories</h2>
                            <p class="font-body-md text-on-surface-variant">Engineered for specific applications, backed by our full brand network.</p>
                        </div>
                        <a href="{{ route('departmentsPage') }}" class="hidden sm:flex items-center gap-2 text-primary-container hover:text-primary-fixed transition-colors font-label-md">
                            View All Categories <span class="material-symbols-outlined text-sm">arrow_forward</span>
                        </a>
                    </div>
                    <div class="carousel-container flex gap-6 pb-4">
                        @foreach ($twCategoryList as $category)
                            <a href="{{ $category->url }}" class="carousel-item w-[280px] md:w-1/4 flex-shrink-0 group relative aspect-square rounded-lg overflow-hidden bg-surface-container glow-border">
                                @if ($category->image)
                                    <img alt="{{ $category->name }}" class="w-full h-full object-cover opacity-60 group-hover:opacity-80 transition-opacity duration-300" src="{{ $category->image }}" onerror="this.style.display='none'">
                                @endif
                                <div class="absolute inset-0 bg-gradient-to-t from-background/90 to-transparent flex flex-col justify-end p-6">
                                    <h3 class="font-headline-sm text-headline-sm text-primary mb-1">{{ $category->name }}</h3>
                                    <span class="text-primary-container text-sm font-medium opacity-0 group-hover:opacity-100 transition-opacity translate-y-2 group-hover:translate-y-0">Explore <span class="material-symbols-outlined align-middle text-sm">arrow_right_alt</span></span>
                                </div>
                            </a>
                        @endforeach
                    </div>
                </div>
            </section>
        @endif

        {{-- Solutions & Industries Carousels --}}
        @if ($twServiceCategoryList->count() || $twIndustriesList->count())
            <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest">
                <div class="max-w-container-max mx-auto space-y-20">
                    @if ($twServiceCategoryList->count())
                        <div>
                            <div class="flex justify-between items-end mb-8">
                                <h2 class="font-headline-md text-headline-md text-primary">Our Solutions</h2>
                                <a href="{{ route('services') }}" class="btn-primary px-4 py-2 rounded text-sm">View All</a>
                            </div>
                            <div class="carousel-container flex gap-6 pb-4">
                                @foreach ($twServiceCategoryList as $service)
                                    <a href="{{ route('services.dynamic', $service->slug) }}" class="carousel-item w-72 flex-shrink-0 bg-surface-container-high rounded-lg p-6 glow-border block">
                                        <span class="material-symbols-outlined text-4xl text-primary-container mb-4">settings_suggest</span>
                                        <h4 class="font-headline-sm text-primary mb-2">{{ $service->name }}</h4>
                                        <p class="font-body-md text-on-surface-variant text-sm">{{ $service->tagline ?: 'Technical expertise delivered to specification, on schedule.' }}</p>
                                    </a>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    @if ($twIndustriesList->count())
                        <div>
                            <div class="flex justify-between items-end mb-8">
                                <h2 class="font-headline-md text-headline-md text-primary">Industries We Represent</h2>
                                <a href="{{ route('industries') }}" class="btn-primary px-4 py-2 rounded text-sm">View All</a>
                            </div>
                            <div class="carousel-container flex gap-6 pb-4">
                                @foreach ($twIndustriesList as $industry)
                                    <a href="{{ route('industry.dynamic', $industry->slug) }}" class="carousel-item w-64 h-40 flex-shrink-0 relative rounded-lg overflow-hidden group">
                                        <div class="absolute inset-0 bg-surface-container group-hover:bg-primary-container/20 transition-colors z-10 mix-blend-overlay"></div>
                                        <div class="absolute inset-0 border border-surface-variant group-hover:border-primary-container rounded-lg z-20 transition-colors"></div>
                                        <div class="h-full flex items-center justify-center relative z-30 px-4 text-center">
                                            <span class="font-headline-sm text-primary">{{ $industry->title }}</span>
                                        </div>
                                    </a>
                                @endforeach
                            </div>
                        </div>
                    @endif
                </div>
            </section>
        @endif

        {{-- Brand Logos --}}
        @if ($brandList && $brandList->count())
            <section class="py-16 border-y border-surface-variant bg-background overflow-hidden">
                <div class="max-w-container-max mx-auto px-margin-mobile md:px-margin-desktop">
                    <p class="text-center font-label-sm text-on-surface-variant uppercase tracking-widest mb-10">Our Brand Partners</p>
                    <div class="carousel-container flex gap-6 pb-4">
                        @foreach ($brandList as $brand)
                            <a href="{{ $brand->url }}" class="carousel-item w-64 h-32 flex-shrink-0 bg-surface-container border border-surface-variant rounded-lg flex items-center justify-center hover:scale-105 hover:border-primary-container hover:brightness-125 transition-all duration-300 group p-6">
                                @if ($brand->logo)
                                    <img src="{{ $brand->logo }}" alt="{{ $brand->name }}" class="max-h-full max-w-full object-contain opacity-70 group-hover:opacity-100 transition-opacity" onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                                    <span class="font-headline-md text-primary opacity-50 group-hover:opacity-100 transition-opacity" style="display:none;">{{ $brand->name }}</span>
                                @else
                                    <span class="font-headline-md text-primary opacity-50 group-hover:opacity-100 transition-opacity">{{ $brand->name }}</span>
                                @endif
                            </a>
                        @endforeach
                    </div>
                </div>
            </section>
        @endif

        {{-- Request for Quotation --}}
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-lowest">
            <div class="max-w-3xl mx-auto">
                <div class="bg-surface-container-high rounded-xl p-8 md:p-12 glow-border">
                    <div class="text-center mb-10">
                        <h2 class="font-headline-md text-headline-md text-primary mb-4">Request for Quotation</h2>
                        <p class="font-body-md text-on-surface-variant">Connect with our team for bulk orders, specialized products, or partnership inquiries.</p>
                    </div>
                    <form id="quoteForm" action="{{ route('contactUs.store') }}" method="POST" class="space-y-6">
                        @csrf
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qName">Full Name</label>
                                <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qName" name="name" placeholder="Your full name" type="text" required>
                            </div>
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qPhone">Phone</label>
                                <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qPhone" name="phone" placeholder="Contact number" type="tel" required>
                            </div>
                        </div>
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qEmail">Email</label>
                                <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qEmail" name="email" placeholder="you@company.com" type="email" required>
                            </div>
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qCompany">Company Name</label>
                                <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qCompany" name="company" placeholder="Enter company name" type="text">
                            </div>
                        </div>
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qIndustry">Industry</label>
                                <select class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qIndustry" name="industry">
                                    <option value="">Select an industry</option>
                                    @foreach ($twIndustriesList as $industry)
                                        <option value="{{ $industry->title }}">{{ $industry->title }}</option>
                                    @endforeach
                                    <option value="Other">Other</option>
                                </select>
                            </div>
                            <div>
                                <label class="block font-label-md text-on-surface-variant mb-2" for="qSubject">Product/Solution Needed</label>
                                <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qSubject" name="subject" placeholder="e.g. Bulk order, private label inquiry" type="text" required>
                            </div>
                        </div>
                        <div>
                            <label class="block font-label-md text-on-surface-variant mb-2" for="qMessage">Project Requirements / Message</label>
                            <textarea class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="qMessage" name="message" placeholder="Provide details about volumes, technical specifications, or operational challenges..." rows="4" required></textarea>
                        </div>
                        <button class="btn-primary w-full py-4 rounded-md text-lg" type="submit">Submit Request</button>
                        <p class="text-center font-label-md text-on-surface-variant" id="quoteNote"></p>
                    </form>
                </div>
            </div>
        </section>

        {{-- Closing copy --}}
        <section class="py-24 px-margin-mobile md:px-margin-desktop bg-background border-t border-surface-variant">
            <div class="max-w-4xl mx-auto text-center">
                <h2 class="font-headline-md text-headline-md text-primary mb-8">The {{ $siteInfo->name }} Standard</h2>
                <p class="font-body-lg text-on-surface-variant leading-relaxed mb-6">
                    At {{ $siteInfo->name }}, every brand we represent is chosen for proven reliability and technical fit &mdash; not just catalogue breadth. We work directly with manufacturers to keep our product range genuine, current and properly supported.
                </p>
                <p class="font-body-lg text-on-surface-variant leading-relaxed">
                    Whether you need a single component or a bulk supply agreement, our team pairs the right brand with the right application, backed by responsive technical support from first enquiry through to after-sales service.
                </p>
            </div>
        </section>

    </main>

@endsection

@section('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var form = document.getElementById('quoteForm');
        if (!form) return;
        form.addEventListener('submit', function (e) {
            e.preventDefault();
            var note = document.getElementById('quoteNote');
            var btn = form.querySelector('button[type="submit"]');
            var company = form.company.value.trim();
            var industry = form.industry.value.trim();
            var originalMessage = form.message.value.trim();

            var parts = [];
            if (company) parts.push('Company: ' + company);
            if (industry) parts.push('Industry: ' + industry);
            parts.push(originalMessage);

            var formData = new FormData(form);
            formData.set('message', parts.join('\n'));

            btn.disabled = true;
            fetch(form.action, {
                method: 'POST',
                headers: {
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                    'Accept': 'application/json'
                },
                body: formData
            })
                .then(function (res) { return res.json(); })
                .then(function (data) {
                    note.textContent = data.message || data.errorMessage || 'Thank you for your request. Our team will be in touch shortly.';
                    if (data.status) form.reset();
                })
                .catch(function () {
                    note.textContent = 'Something went wrong. Please try again.';
                })
                .finally(function () { btn.disabled = false; });
        });
    });
</script>
@endsection

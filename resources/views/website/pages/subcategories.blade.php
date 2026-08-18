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
                <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-4 block">{{ $categoryInfo->parent->name ?? 'Category' }}</span>
                <h1 class="font-display-lg-mobile md:font-display-lg text-primary leading-tight mb-6">{{ $categoryInfo->name }}</h1>
                @if ($categoryInfo->tagline)
                    <p class="font-body-lg text-on-surface-variant mb-8">{{ $categoryInfo->tagline }}</p>
                @endif
                <a href="#quote-form" class="btn-primary inline-flex px-8 py-3 rounded font-label-md text-label-md items-center gap-2">
                    Request a Quote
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

    {{-- Child Category Filter --}}
    @if ($childCategories && $childCategories->count())
        <section class="py-10 px-margin-mobile md:px-margin-desktop bg-background border-t border-surface-variant">
            <div class="max-w-container-max mx-auto">
                <h3 class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-6">Filter by Type</h3>
                <div class="flex flex-wrap gap-3">
                    <a href="{{ url()->current() }}" class="px-5 py-2 rounded-full border font-label-md text-sm transition-colors {{ !$filterChildId ? 'bg-primary-container text-on-background border-primary-container' : 'border-outline text-primary hover:bg-surface-variant' }}">All</a>
                    @foreach ($childCategories as $child)
                        <a href="{{ url()->current() }}?child={{ $child->id }}" class="px-5 py-2 rounded-full border font-label-md text-sm transition-colors {{ $filterChildId == $child->id ? 'bg-primary-container text-on-background border-primary-container' : 'border-outline text-primary hover:bg-surface-variant' }}">{{ $child->name }}</a>
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- Product Grid --}}
    <section class="py-16 md:py-24 px-margin-mobile md:px-margin-desktop bg-surface-container-low">
        <div class="max-w-container-max mx-auto">
            <div class="text-center mb-16">
                <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-4 block">Product Catalog</span>
                <h2 class="font-headline-md text-headline-md text-primary mb-4">Explore {{ $categoryInfo->name }}</h2>
            </div>

            @if ($products->count())
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8 mb-16">
                    @foreach ($products as $product)
                        <div class="product-card bg-surface-container rounded-xl overflow-hidden flex flex-col h-full">
                            <div class="aspect-square bg-surface-container-lowest p-6 flex justify-center items-center">
                                @if ($product->thumbnail)
                                    <img alt="{{ $product->name }}" class="w-full h-full object-contain" src="{{ $product->thumbnail }}" onerror="this.style.display='none'">
                                @else
                                    <span class="material-symbols-outlined text-6xl text-outline">science</span>
                                @endif
                            </div>
                            <div class="p-6 flex flex-col flex-grow">
                                @if ($product->brand)
                                    <span class="font-label-sm text-label-sm uppercase tracking-widest text-primary-container mb-2 block">{{ $product->brand->name }}</span>
                                @endif
                                <h3 class="font-headline-sm text-lg text-primary mb-2">{{ $product->name }}</h3>
                                @if ($product->short_description)
                                    <p class="font-body-md text-sm text-on-surface-variant mb-6 flex-grow">{{ \Illuminate\Support\Str::limit($product->short_description, 100) }}</p>
                                @else
                                    <div class="flex-grow mb-6"></div>
                                @endif
                                <div class="flex flex-col gap-3">
                                    <a href="{{ route('productDetails', $product->slug) }}" class="w-full text-center py-2 px-4 border border-outline text-primary hover:bg-surface-variant transition-colors rounded font-label-md text-sm">View Details</a>
                                    <a href="{{ route('contactUs') }}" class="btn-primary w-full text-center py-2 px-4 rounded font-label-md text-sm">Request Quote</a>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>
                <div class="flex justify-center">
                    {{ $products->appends(['child' => $filterChildId])->links() }}
                </div>
            @else
                <div class="text-center py-16">
                    <span class="material-symbols-outlined text-6xl text-outline mb-4 block">inventory_2</span>
                    <h3 class="font-headline-sm text-lg text-primary mb-2">No Products Yet</h3>
                    <p class="font-body-md text-on-surface-variant">We're preparing our catalog for this category. Please check back soon or contact us for available options.</p>
                </div>
            @endif
        </div>
    </section>

    {{-- Request for Quote --}}
    <section id="quote-form" class="py-16 md:py-24 px-margin-mobile md:px-margin-desktop bg-background border-t border-surface-variant">
        <div class="max-w-3xl mx-auto">
            <div class="bg-surface-container rounded-xl p-8 md:p-12 glow-border shadow-2xl">
                <div class="text-center mb-10">
                    <h2 class="font-headline-md text-headline-md text-primary mb-4">Request for Quotation</h2>
                    <p class="font-body-md text-on-surface-variant">Connect with our team for pricing and availability on {{ $categoryInfo->name }} products.</p>
                </div>
                <form id="categoryQuoteForm" class="space-y-6">
                    @csrf
                    <input type="hidden" name="subject" value="Quotation Request - {{ $categoryInfo->name }}">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div>
                            <label class="block font-label-md text-on-surface-variant mb-2" for="cq_name">Full Name</label>
                            <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="cq_name" name="name" placeholder="Enter your name" type="text" required>
                        </div>
                        <div>
                            <label class="block font-label-md text-on-surface-variant mb-2" for="cq_phone">Phone Number</label>
                            <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="cq_phone" name="phone" placeholder="Enter phone number" type="text" required>
                        </div>
                    </div>
                    <div>
                        <label class="block font-label-md text-on-surface-variant mb-2" for="cq_email">Email Address</label>
                        <input class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="cq_email" name="email" placeholder="Enter email address" type="email" required>
                    </div>
                    <div>
                        <label class="block font-label-md text-on-surface-variant mb-2" for="cq_message">Requirements</label>
                        <textarea class="w-full bg-surface border border-surface-variant rounded-md px-4 py-3 text-primary focus:outline-none focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-colors" id="cq_message" name="message" placeholder="Provide details about the products or quantities you need..." rows="4" required></textarea>
                    </div>
                    <button class="btn-primary w-full py-4 rounded-md text-lg" type="submit" id="cq_submit">Submit Request</button>
                    <p id="cq_note" class="text-center font-body-md text-sm text-on-surface-variant"></p>
                </form>
            </div>
        </div>
    </section>

@endsection

@section('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var form = document.getElementById('categoryQuoteForm');
        if (!form) return;
        form.addEventListener('submit', function (e) {
            e.preventDefault();
            var note = document.getElementById('cq_note');
            var btn = document.getElementById('cq_submit');
            btn.disabled = true;
            fetch('{{ route('contactUs.store') }}', {
                method: 'POST',
                headers: {
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                    'Accept': 'application/json'
                },
                body: new FormData(form)
            })
                .then(function (res) { return res.json(); })
                .then(function (data) {
                    note.textContent = data.message || data.errorMessage || 'Thank you. We will contact you shortly.';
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

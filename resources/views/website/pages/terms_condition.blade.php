@extends('website.layouts.tw')

@section('title', 'Terms & Conditions')
@section('description', 'Read the Terms & Conditions of ' . $siteInfo->name . ', including product usage, orders, payments, shipping, warranty, liability, and legal guidelines.')
@section('keyword', $siteInfo->name . ' terms, ' . $siteInfo->name . ' conditions, terms and conditions, ' . $siteInfo->name . ' policy, ' . $siteInfo->name . ' warranty, ' . $siteInfo->name . ' return policy')
@section('body_class', 'page-terms')

@section('tailwind_config')
<script id="tailwind-config">
    tailwind.config = {
        darkMode: "class",
        theme: {
            extend: {
                "colors": {
                    "secondary-fixed": "#e5e2e1",
                    "on-tertiary": "#303030",
                    "tertiary-container": "#dadada",
                    "on-background": "#e3e2e2",
                    "primary-fixed-dim": "#e9c400",
                    "on-secondary": "#313030",
                    "surface-tint": "#e9c400",
                    "background": "#121414",
                    "surface-variant": "#343535",
                    "on-secondary-fixed": "#1c1b1b",
                    "error": "#ffb4ab",
                    "secondary-fixed-dim": "#c8c6c5",
                    "surface-bright": "#383939",
                    "error-container": "#93000a",
                    "inverse-surface": "#e3e2e2",
                    "on-tertiary-fixed-variant": "#474747",
                    "surface-container-high": "#292a2a",
                    "surface-container-highest": "#343535",
                    "primary-fixed": "#ffe16d",
                    "primary-container": "#ffd700",
                    "inverse-on-surface": "#303031",
                    "primary": "#fff6df",
                    "on-tertiary-fixed": "#1b1b1b",
                    "secondary-container": "#474746",
                    "on-primary-fixed-variant": "#544600",
                    "outline-variant": "#4d4732",
                    "outline": "#999077",
                    "surface-container-low": "#1b1c1c",
                    "on-secondary-fixed-variant": "#474746",
                    "on-error": "#690005",
                    "tertiary-fixed": "#e2e2e2",
                    "tertiary-fixed-dim": "#c6c6c6",
                    "surface-container": "#1f2020",
                    "secondary": "#c8c6c5",
                    "on-secondary-container": "#b7b5b4",
                    "surface-container-lowest": "#0d0e0f",
                    "on-tertiary-container": "#5f5f5f",
                    "on-surface": "#e3e2e2",
                    "inverse-primary": "#705d00",
                    "surface-dim": "#121414",
                    "on-primary-fixed": "#221b00",
                    "on-primary-container": "#705e00",
                    "tertiary": "#f6f6f6",
                    "on-error-container": "#ffdad6",
                    "on-surface-variant": "#d0c6ab",
                    "on-primary": "#3a3000",
                    "surface": "#121414"
                },
                "borderRadius": {
                    "DEFAULT": "0.25rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
                },
                "spacing": {
                    "stack-md": "16px",
                    "margin-desktop": "48px",
                    "margin-mobile": "16px",
                    "stack-lg": "32px",
                    "gutter": "24px",
                    "stack-sm": "8px",
                    "base": "4px"
                },
                "fontFamily": {
                    "display-lg": ["Inter"],
                    "label-mono": ["JetBrains Mono"],
                    "body-md": ["Inter"],
                    "body-lg": ["Inter"],
                    "headline-md": ["Inter"],
                    "headline-lg-mobile": ["Inter"],
                    "headline-lg": ["Inter"]
                },
                "fontSize": {
                    "display-lg": ["48px", { "lineHeight": "1.1", "letterSpacing": "-0.02em", "fontWeight": "800" }],
                    "label-mono": ["14px", { "lineHeight": "1.4", "letterSpacing": "0.05em", "fontWeight": "500" }],
                    "body-md": ["16px", { "lineHeight": "1.6", "fontWeight": "400" }],
                    "body-lg": ["18px", { "lineHeight": "1.6", "fontWeight": "400" }],
                    "headline-md": ["24px", { "lineHeight": "1.3", "fontWeight": "700" }],
                    "headline-lg-mobile": ["28px", { "lineHeight": "1.2", "fontWeight": "700" }],
                    "headline-lg": ["32px", { "lineHeight": "1.2", "letterSpacing": "-0.01em", "fontWeight": "700" }]
                }
            },
        },
    }
</script>
@endsection

@section('styles')
<style>
    .article-body h1, .article-body h2, .article-body h3, .article-body h4 {
        color: #fff6df;
        font-weight: 700;
        margin-top: 1.5em;
        margin-bottom: 0.5em;
        line-height: 1.3;
    }
    .article-body h1 { font-size: 28px; }
    .article-body h2 { font-size: 24px; }
    .article-body h3 { font-size: 20px; }
    .article-body p { margin-bottom: 1.2em; line-height: 1.7; }
    .article-body a { color: #e9c400; text-decoration: underline; }
    .article-body ul, .article-body ol { margin: 1em 0 1.2em 1.5em; }
    .article-body li { margin-bottom: 0.5em; }
    .article-body img { max-width: 100%; height: auto; margin: 1.5em 0; border: 1px solid #4d4732; }
    .article-body blockquote { border-left: 4px solid #ffe16d; padding-left: 1em; margin: 1.5em 0; color: #c8c6c5; font-style: italic; }
    .article-body strong { color: #fff6df; }
</style>
@endsection

@section('content')

    <div class="hazard-stripe-top"></div>

    <main class="flex-grow w-full max-w-5xl mx-auto px-margin-mobile md:px-margin-desktop py-stack-lg mt-stack-lg">

        {{-- Header Section --}}
        <header class="border-b-2 border-outline-variant pb-stack-md mb-stack-lg">
            <div class="flex items-center gap-4 mb-2">
                <span class="material-symbols-outlined text-primary-fixed" style="font-size: 32px; font-variation-settings: 'FILL' 1;">gavel</span>
                <p class="font-label-mono text-label-mono text-primary-fixed tracking-widest uppercase">Legal Protocol</p>
            </div>
            <h1 class="font-display-lg text-display-lg font-black text-on-surface uppercase mb-4">Terms &amp; Conditions</h1>
            <div class="flex flex-wrap items-center justify-between gap-4 bg-surface-container p-4 border border-outline-variant">
                <p class="font-label-mono text-label-mono text-on-surface-variant">{{ strtoupper($siteInfo->name) }}</p>
                <div class="flex items-center gap-2">
                    <span class="material-symbols-outlined text-surface-tint text-sm">verified</span>
                    <span class="font-label-mono text-label-mono text-surface-tint">ACTIVE</span>
                </div>
            </div>
        </header>

        {{-- Content Canvas --}}
        <div class="grid grid-cols-1 md:grid-cols-12 gap-gutter">

            {{-- Related Sidebar (Desktop) / Top (Mobile) --}}
            <nav class="md:col-span-4 lg:col-span-3 sticky top-gutter h-fit hidden md:block">
                <div class="bg-surface-container-low border-2 border-outline-variant p-4">
                    <h3 class="font-label-mono text-label-mono text-primary-fixed mb-4 border-b border-outline-variant pb-2 uppercase tracking-widest">Related</h3>
                    <ul class="space-y-3 font-label-mono text-label-mono text-sm text-on-surface-variant">
                        <li><a class="hover:text-primary-fixed transition-colors flex items-center gap-2" href="{{ route('disclaimer') }}"><span class="material-symbols-outlined text-[16px]">description</span> Disclaimer</a></li>
                        <li><a class="hover:text-primary-fixed transition-colors flex items-center gap-2" href="{{ route('privacyPolicy') }}"><span class="material-symbols-outlined text-[16px]">shield</span> Privacy Policy</a></li>
                        <li><a class="hover:text-primary-fixed transition-colors flex items-center gap-2" href="{{ route('contactUs') }}"><span class="material-symbols-outlined text-[16px]">contact_support</span> Contact Us</a></li>
                    </ul>
                </div>
            </nav>

            {{-- Legal Text Area --}}
            <article class="md:col-span-8 lg:col-span-9 bg-surface p-stack-md md:p-stack-lg border border-outline-variant shadow-none">

                <div class="mb-stack-lg article-body font-body-md text-body-md text-on-surface-variant">
                    @if ($blogInfo && $blogInfo->contents && $blogInfo->contents->count())
                        @foreach ($blogInfo->contents as $segment)
                            {!! $segment->details_segment !!}
                        @endforeach
                    @else
                        <p>Our full Terms &amp; Conditions are being prepared. Please contact us if you have any questions in the meantime.</p>
                    @endif
                </div>

                {{-- Contact --}}
                <div class="mt-stack-lg pt-stack-md border-t-2 border-outline-variant">
                    <p class="font-label-mono text-label-mono text-primary-fixed uppercase tracking-widest mb-3">Contact Us</p>
                    <p class="font-body-md text-body-md text-on-surface-variant mb-2">If you have any questions about these Terms, please contact us at:</p>
                    <div class="flex flex-col sm:flex-row sm:items-center gap-2 sm:gap-6 font-body-md text-body-md text-on-surface">
                        @if ($siteInfo->email)
                            <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="mailto:{{ $siteInfo->email }}"><span class="material-symbols-outlined text-[18px]">mail</span>{{ $siteInfo->email }}</a>
                        @endif
                        @if ($siteInfo->phone)
                            <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="tel:{{ preg_replace('/\s+/', '', $siteInfo->phone) }}"><span class="material-symbols-outlined text-[18px]">call</span>{{ $siteInfo->phone }}</a>
                        @endif
                    </div>
                </div>

            </article>
        </div>
    </main>

@endsection

@section('scripts')
<script>
    document.querySelectorAll('nav a[href^="#"]').forEach(function (anchor) {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            var target = document.querySelector(this.getAttribute('href'));
            if (target) target.scrollIntoView({ behavior: 'smooth' });
        });
    });
</script>
@endsection

@extends('website.layouts.tw')

@section('title', 'Disclaimer')
@section('description', 'Read the legal disclaimer for ' . $siteInfo->name . ' covering technical advice, product use liability, and regional regulatory compliance.')
@section('body_class', 'page-disclaimer')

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
                    "display-lg": ["Inter", "sans-serif"],
                    "label-mono": ["JetBrains Mono", "monospace"],
                    "body-md": ["Inter", "sans-serif"],
                    "body-lg": ["Inter", "sans-serif"],
                    "headline-md": ["Inter", "sans-serif"],
                    "headline-lg-mobile": ["Inter", "sans-serif"],
                    "headline-lg": ["Inter", "sans-serif"]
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
            }
        }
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

    <main class="flex-grow w-full max-w-[1200px] mx-auto px-margin-mobile md:px-margin-desktop py-stack-lg">

        {{-- Header Section --}}
        <div class="mb-stack-lg border-b-2 border-outline-variant pb-stack-md relative">
            <div class="absolute top-0 right-0 w-32 h-4 hazard-stripes"></div>
            <h1 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg text-on-surface mb-stack-sm uppercase">Legal Disclaimer</h1>
            <p class="font-label-mono text-label-mono text-primary-fixed uppercase">{{ $siteInfo->name }}</p>
        </div>

        {{-- Bento Grid Layout for Legal Content --}}
        <div class="grid grid-cols-1 md:grid-cols-12 gap-gutter">

            {{-- Primary Content Area --}}
            <div class="md:col-span-8 space-y-gutter">

                <div class="bg-surface-container-low border border-outline-variant p-stack-md relative group">
                    <div class="absolute inset-0 bg-primary-fixed opacity-0 group-hover:opacity-5 transition-opacity duration-300 pointer-events-none"></div>
                    <h2 class="font-headline-md text-headline-md text-on-surface mb-stack-md flex items-center gap-2 border-b border-outline-variant pb-2">
                        <span class="material-symbols-outlined text-primary-fixed">gavel</span>
                        Legal Disclaimer
                    </h2>
                    <div class="article-body font-body-md text-body-md text-on-surface-variant">
                        @if ($blogInfo && $blogInfo->contents && $blogInfo->contents->count())
                            @foreach ($blogInfo->contents as $segment)
                                {!! $segment->details_segment !!}
                            @endforeach
                        @else
                            <p>Our full legal disclaimer is being prepared. For any questions, please reach out using the contact details on this page.</p>
                        @endif
                    </div>
                </div>

            </div>

            {{-- Sidebar Context --}}
            <div class="md:col-span-4 space-y-gutter">
                <div class="bg-surface-container border border-outline-variant p-stack-md">
                    <h3 class="font-label-mono text-label-mono text-primary-fixed uppercase mb-4 border-b border-outline-variant pb-2">Quick Reference</h3>
                    <ul class="font-label-mono text-label-mono text-on-surface-variant space-y-3">
                        <li class="flex items-center gap-2">
                            <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="{{ route('terms-conditions') }}">
                                <span class="material-symbols-outlined text-sm">description</span>
                                <span>Terms &amp; Conditions</span>
                            </a>
                        </li>
                        <li class="flex items-center gap-2">
                            <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="{{ route('contactUs') }}">
                                <span class="material-symbols-outlined text-sm">contact_support</span>
                                <span>Contact Us</span>
                            </a>
                        </li>
                    </ul>
                </div>

                @if ($siteInfo->email || $siteInfo->phone)
                    <div class="bg-surface-container border border-outline-variant p-stack-md">
                        <h3 class="font-label-mono text-label-mono text-primary-fixed uppercase mb-4 border-b border-outline-variant pb-2">Have Questions?</h3>
                        <div class="font-body-md text-body-md text-on-surface-variant space-y-3">
                            @if ($siteInfo->email)
                                <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="mailto:{{ $siteInfo->email }}"><span class="material-symbols-outlined text-[18px]">mail</span>{{ $siteInfo->email }}</a>
                            @endif
                            @if ($siteInfo->phone)
                                <a class="flex items-center gap-2 hover:text-primary-fixed transition-colors" href="tel:{{ preg_replace('/\s+/', '', $siteInfo->phone) }}"><span class="material-symbols-outlined text-[18px]">call</span>{{ $siteInfo->phone }}</a>
                            @endif
                        </div>
                    </div>
                @endif
            </div>

        </div>
    </main>

@endsection

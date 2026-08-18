@extends('website.layouts.tw')

@section('title', $siteInfo->name . ' | Engineering Log')
@section('description', 'Technical dispatches, product updates and industry insights from ' . $siteInfo->name . '.')
@section('body_class', 'page-blog')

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

@section('content')

    @php
        $twTypeIcons = [
            'Article' => 'article',
            'Learning' => 'school',
            'Review' => 'rate_review',
        ];
        $twFeaturedLogs = \App\Models\Blog::whereNull('deleted_at')
            ->where('status', 'Active')
            ->whereIn('type', ['Article', 'Learning', 'Review'])
            ->latest()
            ->take(5)
            ->get();
    @endphp

    <main class="flex-grow w-full max-w-[1440px] mx-auto px-margin-mobile md:px-margin-desktop py-margin-desktop">

        {{-- Page Header --}}
        <div class="mb-margin-desktop border-l-4 border-primary-fixed pl-stack-md">
            <h1 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg uppercase text-on-surface mb-stack-sm">
                Engineering Log
            </h1>
            <p class="font-body-lg text-body-lg text-on-surface-variant max-w-2xl">
                Technical dispatches, product updates and industry insights from {{ $siteInfo->name }}.
            </p>
        </div>

        <div class="flex flex-col lg:flex-row gap-gutter">

            {{-- Main Content Area --}}
            <div class="w-full lg:w-3/4">
                @if ($articles->count())
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-gutter">
                        @foreach ($articles as $post)
                            <article class="bg-surface-container border border-outline-variant group interactive-card transition-colors duration-200 flex flex-col h-full">
                                <div class="hazard-stripe-top"></div>
                                <a href="{{ route('article', $post->slug) }}" class="aspect-square w-full border-b border-outline-variant overflow-hidden relative block bg-surface">
                                    @if ($post->image)
                                        <img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500 grayscale group-hover:grayscale-0" src="{{ $post->image }}" alt="{{ $post->title }}" onerror="this.style.display='none'">
                                    @else
                                        <div class="w-full h-full flex items-center justify-center">
                                            <span class="material-symbols-outlined text-9xl text-outline-variant">{{ $twTypeIcons[$post->type] ?? 'article' }}</span>
                                        </div>
                                    @endif
                                    <div class="absolute top-4 left-4 bg-primary-fixed text-on-primary-fixed px-2 py-1 font-label-mono text-label-mono uppercase font-bold text-xs">
                                        {{ $post->type }}
                                    </div>
                                </a>
                                <div class="p-stack-md flex flex-col gap-stack-sm flex-grow">
                                    <div class="flex items-center gap-2 text-on-surface-variant font-label-mono text-xs flex-wrap">
                                        <span class="material-symbols-outlined text-[16px]">calendar_today</span>
                                        <span>{{ $post->date_time }}</span>
                                        @if ($post->writer_name)
                                            <span class="mx-1">|</span>
                                            <span class="material-symbols-outlined text-[16px]">person</span>
                                            <span>{{ $post->writer_name }}</span>
                                        @endif
                                    </div>
                                    <a class="focus:outline-none flex-grow" href="{{ route('article', $post->slug) }}">
                                        <h2 class="font-headline-md text-headline-md text-on-surface uppercase group-hover:text-primary-fixed transition-colors">
                                            {{ $post->title }}
                                        </h2>
                                    </a>
                                    @if ($post->segment)
                                        <p class="font-body-md text-body-md text-on-surface-variant line-clamp-3 mt-2">
                                            {{ \Illuminate\Support\Str::limit(strip_tags($post->segment), 140) }}
                                        </p>
                                    @endif
                                    <a class="mt-4 font-label-mono text-label-mono text-primary-fixed uppercase flex items-center gap-1 hover:underline" href="{{ route('article', $post->slug) }}">
                                        READ_LOG <span class="material-symbols-outlined text-[18px]">arrow_forward</span>
                                    </a>
                                </div>
                            </article>
                        @endforeach
                    </div>

                    <div class="mt-stack-lg">
                        {{ $articles->links() }}
                    </div>
                @else
                    <div class="border border-outline-variant bg-surface-container p-stack-lg text-center">
                        <span class="material-symbols-outlined text-6xl text-outline-variant">inbox</span>
                        <h3 class="font-headline-md text-headline-md text-on-surface uppercase mt-4">No Logs Published Yet</h3>
                        <p class="font-body-md text-on-surface-variant mt-2">Check back soon for technical dispatches and industry insights.</p>
                    </div>
                @endif
            </div>

            {{-- Sidebar --}}
            <aside class="w-full lg:w-1/4 flex flex-col gap-stack-lg">
                @if ($twFeaturedLogs->count())
                    <div class="border-t-2 border-outline-variant pt-stack-md">
                        <h3 class="font-label-mono text-label-mono text-on-surface-variant uppercase mb-4 tracking-widest font-bold">Featured Logs</h3>
                        <div class="flex flex-col gap-4">
                            @foreach ($twFeaturedLogs as $featured)
                                <a href="{{ route('article', $featured->slug) }}" class="group flex gap-3 items-center">
                                    <div class="w-12 h-12 border border-outline-variant overflow-hidden flex-shrink-0 bg-surface flex items-center justify-center">
                                        @if ($featured->image)
                                            <img src="{{ $featured->image }}" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all" alt="{{ $featured->title }}" onerror="this.style.display='none'">
                                        @else
                                            <span class="material-symbols-outlined text-lg text-outline-variant">{{ $twTypeIcons[$featured->type] ?? 'article' }}</span>
                                        @endif
                                    </div>
                                    <div class="flex flex-col">
                                        <span class="font-label-mono text-[10px] text-outline uppercase">{{ $featured->date_time }}</span>
                                        <span class="font-label-mono text-sm text-on-surface group-hover:text-primary-fixed transition-colors uppercase">{{ \Illuminate\Support\Str::limit($featured->title, 40) }}</span>
                                    </div>
                                </a>
                            @endforeach
                        </div>
                    </div>
                @endif

                <div class="border-t-2 border-outline-variant pt-stack-md">
                    <h3 class="font-label-mono text-label-mono text-on-surface-variant uppercase mb-4 tracking-widest font-bold">Explore</h3>
                    <div class="flex flex-col gap-3">
                        <a href="{{ route('services') }}" class="flex items-center gap-2 font-label-mono text-xs text-on-surface-variant hover:text-primary-fixed transition-colors">
                            <span class="material-symbols-outlined text-[16px]">settings_suggest</span> SOLUTIONS
                        </a>
                        <a href="{{ route('industries') }}" class="flex items-center gap-2 font-label-mono text-xs text-on-surface-variant hover:text-primary-fixed transition-colors">
                            <span class="material-symbols-outlined text-[16px]">factory</span> INDUSTRIES
                        </a>
                        <a href="{{ route('products.index') }}" class="flex items-center gap-2 font-label-mono text-xs text-on-surface-variant hover:text-primary-fixed transition-colors">
                            <span class="material-symbols-outlined text-[16px]">inventory_2</span> PRODUCTS
                        </a>
                        <a href="{{ route('contactUs') }}" class="flex items-center gap-2 font-label-mono text-xs text-on-surface-variant hover:text-primary-fixed transition-colors">
                            <span class="material-symbols-outlined text-[16px]">support_agent</span> GET_A_QUOTE
                        </a>
                    </div>
                </div>
            </aside>
        </div>
    </main>

@endsection

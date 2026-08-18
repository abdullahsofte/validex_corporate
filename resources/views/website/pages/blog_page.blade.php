@extends('website.layouts.tw')

@section('title', $blogInfo->meta_title ?: $blogInfo->title)
@section('description', $blogInfo->meta_description ?: \Illuminate\Support\Str::limit(strip_tags($blogInfo->segment ?? ''), 160))
@section('keyword', $blogInfo->meta_keywords)
@section('image', $blogInfo->image)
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
    .article-body p { margin-bottom: 1.2em; line-height: 1.7; color: #d0c6ab; }
    .article-body a { color: #e9c400; text-decoration: underline; }
    .article-body ul, .article-body ol { margin: 1em 0 1.2em 1.5em; color: #d0c6ab; }
    .article-body li { margin-bottom: 0.5em; }
    .article-body img { max-width: 100%; height: auto; margin: 1.5em 0; border: 1px solid #4d4732; }
    .article-body blockquote { border-left: 4px solid #ffe16d; padding-left: 1em; margin: 1.5em 0; color: #c8c6c5; font-style: italic; }
    .article-body strong { color: #fff6df; }
</style>
@endsection

@section('content')

    <main class="flex-grow w-full max-w-[1440px] mx-auto px-margin-mobile md:px-margin-desktop py-margin-desktop">

        {{-- Breadcrumb --}}
        <div class="font-label-mono text-xs text-on-surface-variant uppercase mb-stack-md flex items-center gap-2 flex-wrap">
            <a href="{{ route('home') }}" class="hover:text-primary-fixed transition-colors">Home</a>
            <span>/</span>
            <a href="{{ route('blog') }}" class="hover:text-primary-fixed transition-colors">Engineering Log</a>
            <span>/</span>
            <span class="text-on-surface">{{ \Illuminate\Support\Str::limit($blogInfo->title, 50) }}</span>
        </div>

        {{-- Header --}}
        <div class="mb-stack-lg border-l-4 border-primary-fixed pl-stack-md">
            @if ($blogInfo->type)
                <span class="inline-block bg-primary-fixed text-on-primary-fixed px-2 py-1 font-label-mono text-label-mono uppercase font-bold text-xs mb-stack-sm">
                    {{ $blogInfo->type }}
                </span>
            @endif
            <h1 class="font-headline-lg-mobile md:font-headline-lg text-headline-lg-mobile md:text-headline-lg uppercase text-on-surface mb-stack-sm">
                {{ $blogInfo->title }}
            </h1>
            <div class="flex items-center gap-2 text-on-surface-variant font-label-mono text-xs flex-wrap">
                <span class="material-symbols-outlined text-[16px]">calendar_today</span>
                <span>{{ $blogInfo->date_time }}</span>
                @if ($blogInfo->writer_name)
                    <span class="mx-1">|</span>
                    <span class="material-symbols-outlined text-[16px]">person</span>
                    <span>{{ $blogInfo->writer_name }}</span>
                @endif
            </div>
        </div>

        @if ($blogInfo->image)
            <div class="w-full aspect-[21/9] border border-outline-variant overflow-hidden mb-stack-lg bg-surface-container">
                <img src="{{ $blogInfo->image }}" alt="{{ $blogInfo->title }}" class="w-full h-full object-cover" onerror="this.parentElement.style.display='none'">
            </div>
        @endif

        <div class="flex flex-col lg:flex-row gap-gutter">

            {{-- Main Content --}}
            <article class="w-full lg:w-3/4 article-body">
                @forelse ($blogInfo->contents as $segment)
                    {!! $segment->details_segment !!}
                @empty
                    <p class="text-on-surface-variant">No additional content has been published for this log.</p>
                @endforelse

                <a href="{{ route('blog') }}" class="mt-stack-lg font-label-mono text-label-mono text-primary-fixed uppercase flex items-center gap-1 hover:underline w-max">
                    <span class="material-symbols-outlined text-[18px]">arrow_back</span> BACK_TO_LOG
                </a>
            </article>

            {{-- Sidebar --}}
            <aside class="w-full lg:w-1/4 flex flex-col gap-stack-lg">
                @if ($relatedBlogs && $relatedBlogs->count())
                    <div class="border-t-2 border-outline-variant pt-stack-md">
                        <h3 class="font-label-mono text-label-mono text-on-surface-variant uppercase mb-4 tracking-widest font-bold">Related Logs</h3>
                        <div class="flex flex-col gap-4">
                            @foreach ($relatedBlogs as $related)
                                <a href="{{ route('article', $related->slug) }}" class="group flex gap-3 items-center">
                                    <div class="w-12 h-12 border border-outline-variant overflow-hidden flex-shrink-0 bg-surface flex items-center justify-center">
                                        @if ($related->image)
                                            <img src="{{ $related->image }}" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all" alt="{{ $related->title }}" onerror="this.style.display='none'">
                                        @else
                                            <span class="material-symbols-outlined text-lg text-outline-variant">article</span>
                                        @endif
                                    </div>
                                    <div class="flex flex-col">
                                        <span class="font-label-mono text-[10px] text-outline uppercase">{{ $related->date_time }}</span>
                                        <span class="font-label-mono text-sm text-on-surface group-hover:text-primary-fixed transition-colors uppercase">{{ \Illuminate\Support\Str::limit($related->title, 40) }}</span>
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
                        <a href="{{ route('contactUs') }}" class="flex items-center gap-2 font-label-mono text-xs text-on-surface-variant hover:text-primary-fixed transition-colors">
                            <span class="material-symbols-outlined text-[16px]">support_agent</span> GET_A_QUOTE
                        </a>
                    </div>
                </div>
            </aside>
        </div>
    </main>

@endsection

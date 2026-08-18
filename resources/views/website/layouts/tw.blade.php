<!DOCTYPE html>
<html lang="en" class="@yield('html_class', 'light')">

<head>
    <meta charset="utf-8">
    <meta content="width=device-width, initial-scale=1.0" name="viewport">

    <title>@yield('title', $siteInfo->name)@hasSection('title') | {{ $siteInfo->name }}@endif</title>
    <meta name="description" content="@yield('description', $siteInfo->name)">
    <meta name="keywords" content="@yield('keyword', '')">
    <meta name="author" content="{{ $siteInfo->name }}">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    {{-- Open Graph / Twitter --}}
    <meta property="og:title" content="@yield('title', $siteInfo->name)">
    <meta property="og:description" content="@yield('description', $siteInfo->name)">
    <meta property="og:image" content="@yield('image', $siteInfo->logo)">
    <meta property="og:url" content="{{ url()->current() }}">
    <meta name="twitter:card" content="summary_large_image">

    @if ($siteInfo->favicon)
        <link rel="shortcut icon" href="{{ $siteInfo->favicon }}" type="image/x-icon">
    @endif

    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>

    @yield('tailwind_config')

    <link href="https://fonts.googleapis.com" rel="preconnect">
    <link crossorigin href="https://fonts.gstatic.com" rel="preconnect">
    <link
        href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;600&family=Montserrat:wght@400;500;600;700;800&family=Hanken+Grotesk:wght@400;500;700&family=Geist:wght@400;500;600;700&family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap"
        rel="stylesheet">

    <link href="{{ asset('frontend/css/site.css') }}" rel="stylesheet">

    @yield('styles')
</head>

<body class="@yield('body_class', 'page-default') bg-background text-on-surface overflow-x-hidden">

    @include('website.layouts.partials.tw-header')

    @yield('content')

    @include('website.layouts.partials.tw-footer')

    <script defer src="{{ asset('frontend/js/site.js') }}"></script>
    @yield('scripts')
</body>

</html>

@php
    $twNavItems = [
        ['label' => 'Home', 'route' => route('home'), 'active' => request()->routeIs('home')],
        ['label' => 'Products', 'route' => route('products.index'), 'active' => request()->routeIs('products.index') || request()->routeIs('productDetails')],
        ['label' => 'Solutions', 'route' => route('services'), 'active' => request()->routeIs('services') || request()->routeIs('services.dynamic')],
        ['label' => 'Industries', 'route' => route('industries'), 'active' => request()->routeIs('industries') || request()->routeIs('industry.dynamic')],
        ['label' => 'Brands', 'route' => route('allBrands'), 'active' => request()->routeIs('allBrands')],
        ['label' => 'Blog', 'route' => route('blog'), 'active' => request()->routeIs('blog') || request()->routeIs('blog.details') || request()->routeIs('article')],
        ['label' => 'Contact', 'route' => route('contactUs'), 'active' => request()->routeIs('contactUs')],
    ];
@endphp
<!-- ==== Shared site header - styled by assets/css/site.css (.site-header) ==== -->
<header class="site-header">
    <div class="site-topbar">
        <div class="site-topbar__inner">
            <div class="site-topbar__contact">
                @if ($siteInfo->email)
                    <a href="mailto:{{ $siteInfo->email }}"><span class="material-symbols-outlined">mail</span> {{ $siteInfo->email }}</a>
                @endif
                @if ($siteInfo->phone)
                    <a href="tel:{{ preg_replace('/\s+/', '', $siteInfo->phone) }}"><span class="material-symbols-outlined">call</span> {{ $siteInfo->phone }}</a>
                @endif
            </div>
            <div class="site-topbar__news">
                <span class="site-topbar__news-label">Latest:</span>
                <div class="site-ticker">
                    <span>Free technical consultation for new projects &bull; Nationwide delivery &amp; installation support &bull; Genuine, warranty-backed products &bull;</span>
                    <span aria-hidden="true">Free technical consultation for new projects &bull; Nationwide delivery &amp; installation support &bull; Genuine, warranty-backed products &bull;</span>
                </div>
            </div>
        </div>
    </div>
    <div class="site-bar">
        <a class="site-logo uppercase" href="{{ route('home') }}">
            @if ($siteInfo->logo)
                <img src="{{ $siteInfo->logo }}" alt="{{ $siteInfo->name }}" style="height:34px;width:auto;display:inline-block;vertical-align:middle;">
            @else
                {{ $siteInfo->name }}
            @endif
        </a>
        <nav class="site-nav" aria-label="Main navigation">
            @foreach ($twNavItems as $item)
                <a href="{{ $item['route'] }}" class="{{ $item['active'] ? 'is-active' : '' }}">{{ $item['label'] }}</a>
            @endforeach
        </nav>
        <div class="site-bar__actions">
            <a class="site-cta" href="{{ route('contactUs') }}">Get a Quote</a>
            <button aria-controls="site-drawer" aria-expanded="false" aria-label="Toggle navigation menu" class="site-burger" id="site-burger" type="button">
                <span class="material-symbols-outlined" id="site-burger-icon">menu</span>
            </button>
        </div>
    </div>
    <div class="site-drawer" id="site-drawer">
        <nav class="site-drawer__nav" aria-label="Mobile navigation">
            @foreach ($twNavItems as $item)
                <a href="{{ $item['route'] }}" class="{{ $item['active'] ? 'is-active' : '' }}">{{ $item['label'] }}</a>
            @endforeach
            <a class="site-cta" href="{{ route('contactUs') }}">Get a Quote</a>
        </nav>
    </div>
</header>
<!-- ==== /Shared site header ==== -->

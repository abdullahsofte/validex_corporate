@php
    $twFooterMainCategory = \App\Models\Category::whereNull('deleted_at')
        ->where('status', 'Active')
        ->where('type', 'Main')
        ->orderBy('sorting', 'asc')
        ->first();

    $twFooterFeaturedProduct = \App\Models\Product::where('status', 'Active')
        ->whereNotNull('slug')
        ->latest('id')
        ->first();
@endphp
<!-- ==== Shared site footer - styled by assets/css/site.css (.site-footer) ==== -->
<footer class="site-footer">
    <div class="site-footer__inner">
        <div class="site-footer__brand">
            <a class="site-footer__brand-name uppercase" href="{{ route('home') }}">{{ $siteInfo->name }}</a>
            <p>{{ $siteInfo->address ?: 'Reliable, quality-assured technical products and expert support you can count on.' }}</p>
            <div class="site-social">
                @if ($siteInfo->facebook_url)
                    <a href="{{ $siteInfo->facebook_url }}" target="_blank" rel="noopener" aria-label="Facebook">
                        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M22 12a10 10 0 1 0-11.6 9.9v-7H7.9V12h2.5V9.8c0-2.5 1.5-3.9 3.8-3.9 1.1 0 2.2.2 2.2.2v2.4h-1.2c-1.2 0-1.6.8-1.6 1.6V12h2.8l-.4 2.9h-2.4v7A10 10 0 0 0 22 12z"/></svg>
                    </a>
                @endif
                @if ($siteInfo->linkedin_url)
                    <a href="{{ $siteInfo->linkedin_url }}" target="_blank" rel="noopener" aria-label="LinkedIn">
                        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M20.4 20.4h-3.5v-5.6c0-1.3 0-3-1.8-3s-2.1 1.4-2.1 3v5.6H9.5V9h3.4v1.6h.1c.5-.9 1.6-1.8 3.3-1.8 3.5 0 4.1 2.3 4.1 5.3v6.3zM5.3 7.4A2 2 0 1 1 5.3 3.4a2 2 0 0 1 0 4zM7 20.4H3.5V9H7v11.4z"/></svg>
                    </a>
                @endif
                @if ($siteInfo->twitter_url)
                    <a href="{{ $siteInfo->twitter_url }}" target="_blank" rel="noopener" aria-label="X (Twitter)">
                        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M18.9 3H22l-7.5 8.6L23 21h-6.9l-5.4-6.6L4.5 21H1.4l8-9.2L1 3h7l4.9 6 6-6z"/></svg>
                    </a>
                @endif
                @if ($siteInfo->instagram_url)
                    <a href="{{ $siteInfo->instagram_url }}" target="_blank" rel="noopener" aria-label="Instagram">
                        <svg viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2c2.7 0 3.1 0 4.1.1 1 .1 1.7.2 2.3.5.6.2 1.1.6 1.6 1.1.5.5.8.9 1.1 1.6.2.6.4 1.3.5 2.3.1 1 .1 1.4.1 4.1s0 3.1-.1 4.1c-.1 1-.2 1.7-.5 2.3-.2.6-.6 1.1-1.1 1.6-.5.5-.9.8-1.6 1.1-.6.2-1.3.4-2.3.5-1 .1-1.4.1-4.1.1s-3.1 0-4.1-.1c-1-.1-1.7-.2-2.3-.5-.6-.2-1.1-.6-1.6-1.1-.5-.5-.8-.9-1.1-1.6-.2-.6-.4-1.3-.5-2.3C2 15.1 2 14.7 2 12s0-3.1.1-4.1c.1-1 .2-1.7.5-2.3.2-.6.6-1.1 1.1-1.6.5-.5.9-.8 1.6-1.1.6-.2 1.3-.4 2.3-.5C8.9 2 9.3 2 12 2zm0 1.8c-2.6 0-2.9 0-4 .1-.9 0-1.4.2-1.7.3-.4.2-.7.3-1 .6-.3.3-.5.6-.6 1-.1.3-.3.8-.3 1.7-.1 1.1-.1 1.4-.1 4s0 2.9.1 4c0 .9.2 1.4.3 1.7.2.4.3.7.6 1 .3.3.6.5 1 .6.3.1.8.3 1.7.3 1.1.1 1.4.1 4 .1s2.9 0 4-.1c.9 0 1.4-.2 1.7-.3.4-.2.7-.3 1-.6.3-.3.5-.6.6-1 .1-.3.3-.8.3-1.7.1-1.1.1-1.4.1-4s0-2.9-.1-4c0-.9-.2-1.4-.3-1.7-.2-.4-.3-.7-.6-1-.3-.3-.6-.5-1-.6-.3-.1-.8-.3-1.7-.3-1.1-.1-1.4-.1-4-.1zm0 4.5a5.7 5.7 0 1 1 0 11.4 5.7 5.7 0 0 1 0-11.4zm0 1.8a3.9 3.9 0 1 0 0 7.8 3.9 3.9 0 0 0 0-7.8zm5.9-2a1.3 1.3 0 1 1-2.7 0 1.3 1.3 0 0 1 2.7 0z"/></svg>
                    </a>
                @endif
            </div>
        </div>
        <div class="site-footer__col">
            <h4>Company</h4>
            <ul>
                <li><a href="{{ route('home') }}"><span class="material-symbols-outlined">home</span>Home</a></li>
                <li><a href="{{ route('aboutUs') }}"><span class="material-symbols-outlined">info</span>About Us</a></li>
                <li><a href="{{ route('services') }}"><span class="material-symbols-outlined">settings_suggest</span>Solutions</a></li>
                <li><a href="{{ route('industries') }}"><span class="material-symbols-outlined">factory</span>Industries</a></li>
                <li><a href="{{ route('allBrands') }}"><span class="material-symbols-outlined">verified</span>Brands</a></li>
                <li><a href="{{ route('blog') }}"><span class="material-symbols-outlined">article</span>Insights</a></li>
            </ul>
        </div>
        <div class="site-footer__col">
            <h4>Catalogue</h4>
            <ul>
                <li><a href="{{ route('products.index') }}"><span class="material-symbols-outlined">inventory_2</span>All Products</a></li>
                @if ($twFooterMainCategory)
                    <li><a href="{{ $twFooterMainCategory->url }}"><span class="material-symbols-outlined">category</span>{{ $twFooterMainCategory->name }}</a></li>
                @endif
                @if ($twFooterFeaturedProduct)
                    <li><a href="{{ route('productDetails', $twFooterFeaturedProduct->slug) }}"><span class="material-symbols-outlined">precision_manufacturing</span>Featured Product</a></li>
                @endif
                <li><a href="{{ route('contactUs') }}"><span class="material-symbols-outlined">support_agent</span>Request a Quote</a></li>
            </ul>
        </div>
        <div class="site-footer__col">
            <h4>Insights</h4>
            <form id="newsletterForm" class="site-newsletter" action="{{ route('newsletter.subscribe') }}" method="POST">
                @csrf
                <input aria-label="Work email" placeholder="Work email" type="email" name="email" required>
                <button aria-label="Subscribe" type="submit"><span class="material-symbols-outlined">arrow_forward</span></button>
            </form>
            <p class="site-footer__note" id="newsletterNote">Quarterly white papers and industrial technical insights.</p>
        </div>
    </div>
    <div class="site-footer__bottom">
        <p>&copy; {{ date('Y') }} {{ $siteInfo->name }}. All rights reserved.</p>
        <nav aria-label="Legal">
            <a href="{{ route('terms-conditions') }}">Terms &amp; Conditions</a>
            <a href="{{ route('disclaimer') }}">Disclaimer</a>
            <a href="{{ route('contactUs') }}">Contact</a>
        </nav>
    </div>
</footer>
<!-- ==== /Shared site footer ==== -->

<script>
    document.addEventListener('DOMContentLoaded', function () {
        var form = document.getElementById('newsletterForm');
        if (!form) return;
        form.addEventListener('submit', function (e) {
            e.preventDefault();
            var note = document.getElementById('newsletterNote');
            var btn = form.querySelector('button[type="submit"]');
            btn.disabled = true;
            fetch(form.action, {
                method: 'POST',
                headers: {
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                    'Accept': 'application/json'
                },
                body: new FormData(form)
            })
                .then(function (res) { return res.json(); })
                .then(function (data) {
                    note.textContent = data.message || data.errorMessage || 'Thank you for subscribing.';
                    if (data.status) form.reset();
                })
                .catch(function () {
                    note.textContent = 'Something went wrong. Please try again.';
                })
                .finally(function () { btn.disabled = false; });
        });
    });
</script>

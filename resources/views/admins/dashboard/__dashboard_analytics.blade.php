@php
    $twStatCards = [
        [
            'label' => 'Total Products',
            'value' => $Products ?? 0,
            'icon' => 'box',
            'color' => 'primary',
            'route' => 'admin.product.index',
        ],
        [
            'label' => 'Categories',
            'value' => $Categories ?? 0,
            'icon' => 'grid',
            'color' => 'info',
            'route' => 'admin.category.main.index',
        ],
        [
            'label' => 'Brands',
            'value' => $Brands ?? 0,
            'icon' => 'tag',
            'color' => 'success',
            'route' => 'admin.brand.index',
        ],
        [
            'label' => 'Blog Articles',
            'value' => $Blogs ?? 0,
            'icon' => 'file-text',
            'color' => 'warning',
            'route' => 'admin.blog.index',
        ],
        [
            'label' => 'Industries Covered',
            'value' => $Industries ?? 0,
            'icon' => 'trending-up',
            'color' => 'danger',
            'route' => 'admin.industry.index',
        ],
        [
            'label' => 'Services Offered',
            'value' => $Services ?? 0,
            'icon' => 'briefcase',
            'color' => 'primary',
            'route' => 'admin.services.index',
        ],
        [
            'label' => 'Active Projects',
            'value' => $Projects ?? 0,
            'icon' => 'folder',
            'color' => 'info',
            'route' => 'admin.project.index',
        ],
        [
            'label' => 'Contact Enquiries',
            'value' => $ContactEnquiries ?? 0,
            'icon' => 'mail',
            'color' => 'success',
            'route' => 'admin.contactUs.index',
        ],
        [
            'label' => 'Service Requests',
            'value' => $ServiceRequests ?? 0,
            'icon' => 'inbox',
            'color' => 'warning',
            'route' => 'admin.serviceRequest.index',
        ],
    ];
@endphp

<section id="dashboard-ecommerce">
    <div class="row match-height">
        @foreach ($twStatCards as $twCard)
            <div class="col-xl-4 col-md-6 col-sm-6 col-12">
                <a href="{{ Route::has($twCard['route']) ? route($twCard['route']) : '#' }}"
                   class="text-decoration-none">
                    <div class="card stat-card-corporate shadow-none border">
                        <div class="card-body d-flex align-items-center justify-content-between py-2">
                            <div>
                                <p class="text-muted mb-50 text-uppercase font-small-2 font-weight-bold">
                                    {{ $twCard['label'] }}
                                </p>
                                <h2 class="font-weight-bolder mb-0 text-dark">
                                    {{ number_format($twCard['value']) }}
                                </h2>
                            </div>
                            <div class="avatar bg-light-{{ $twCard['color'] }} p-75 m-0">
                                <div class="avatar-content">
                                    <i data-feather="{{ $twCard['icon'] }}" class="font-medium-4"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </a>
            </div>
        @endforeach
    </div>
</section>

<style>
    .stat-card-corporate {
        border-radius: 0.6rem;
        transition: transform .15s ease, box-shadow .15s ease;
    }

    .stat-card-corporate:hover {
        transform: translateY(-3px);
        box-shadow: 0 0.25rem 1rem rgba(34, 41, 47, .1) !important;
    }
</style>

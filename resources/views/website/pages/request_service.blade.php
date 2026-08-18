@extends('website.layouts.tw')

@section('title', 'Request For Services')
@section('description', 'Request installation, troubleshooting or maintenance support for your network cabling infrastructure from ' . $siteInfo->name . '.')
@section('body_class', 'page-request-service')

@section('tailwind_config')
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "tertiary-fixed-dim": "#c7c6c6",
                        "on-surface-variant": "#d2c5ab",
                        "on-primary-fixed": "#241a00",
                        "surface-dim": "#1a1c1c",
                        "background": "#121212",
                        "tertiary-fixed": "#e4e2e2",
                        "on-tertiary-fixed": "#1b1c1c",
                        "secondary-fixed": "#e5e2e1",
                        "on-secondary-fixed": "#1c1b1b",
                        "error-container": "#93000a",
                        "on-primary-fixed-variant": "#594400",
                        "on-tertiary-fixed-variant": "#464747",
                        "tertiary": "#c7c6c6",
                        "primary-fixed-dim": "#f5bf00",
                        "on-error-container": "#ffdad6",
                        "on-error": "#ffffff",
                        "primary-fixed": "#ffdf93",
                        "on-surface": "#ffffff",
                        "surface-bright": "#2f3131",
                        "primary-container": "#ffc810",
                        "outline": "#817660",
                        "inverse-surface": "#f1f1f1",
                        "on-tertiary-container": "#ffffff",
                        "error": "#ffb4ab",
                        "on-primary": "#241a00",
                        "surface": "#121212",
                        "secondary": "#c8c6c5",
                        "on-secondary-fixed-variant": "#474746",
                        "secondary-fixed-dim": "#c8c6c5",
                        "outline-variant": "#4f4632",
                        "surface-variant": "#2a2825",
                        "inverse-on-surface": "#2f3131",
                        "on-tertiary": "#2f3131",
                        "primary": "#ffc810",
                        "on-background": "#ffffff",
                        "secondary-container": "#474746",
                        "surface-container-lowest": "#0d0e0e",
                        "surface-container": "#1e2020",
                        "on-secondary-container": "#e2dfde",
                        "surface-tint": "#f5bf00",
                        "inverse-primary": "#765b00",
                        "surface-container-highest": "#333535",
                        "surface-container-low": "#1a1c1c",
                        "surface-container-high": "#282a2a",
                        "on-secondary": "#2f3131",
                        "tertiary-container": "#464747",
                        "on-primary-container": "#241a00"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.125rem",
                        "lg": "0.25rem",
                        "xl": "0.5rem",
                        "full": "0.75rem"
                    },
                    "spacing": {
                        "margin-desktop": "64px",
                        "margin-mobile": "16px",
                        "max-width": "1440px",
                        "unit": "4px",
                        "gutter": "24px"
                    },
                    "fontFamily": {
                        "label-mono": ["Geist"],
                        "headline-lg": ["Montserrat"],
                        "display-lg": ["Montserrat"],
                        "headline-lg-mobile": ["Montserrat"],
                        "body-md": ["Hanken Grotesk"],
                        "body-lg": ["Hanken Grotesk"],
                        "headline-md": ["Montserrat"]
                    }
                }
            }
        }
    </script>
@endsection

@section('content')

<div class="shader-bg" aria-hidden="true" style="background: radial-gradient(circle at 15% 20%, rgba(255,200,16,0.08), transparent 45%), radial-gradient(circle at 85% 75%, rgba(255,200,16,0.05), transparent 40%), #121212;"></div>

<main class="w-full max-w-max-width mx-auto px-margin-mobile md:px-margin-desktop py-16 flex-grow relative z-10">
    <div class="max-w-2xl mx-auto text-center mb-12">
        <span class="font-label-mono text-label-mono text-primary uppercase tracking-widest mb-4 flex items-center justify-center gap-2">
            <span class="w-8 h-[1px] bg-primary"></span>
            Field Support Request
            <span class="w-8 h-[1px] bg-primary"></span>
        </span>
        <h1 class="font-display-lg text-display-lg md:text-[56px] leading-[1.1] mb-6 text-white font-extrabold">
            Request a <span class="text-primary">Service</span>
        </h1>
        <p class="font-body-lg text-body-lg text-on-surface-variant">
            We're here to help you find the right service to install, troubleshoot, or maintain your critical network cabling infrastructure — exactly the way you need it.
        </p>
    </div>

    <div class="max-w-2xl mx-auto">
        <div class="glass-panel p-8 md:p-10 rounded-lg relative overflow-hidden">
            <div class="absolute top-0 right-0 w-32 h-32 bg-primary/10 rounded-bl-full blur-2xl pointer-events-none"></div>
            <div class="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-primary/50 to-transparent"></div>
            <div class="mb-8 flex items-center justify-between">
                <h2 class="font-headline-lg text-2xl text-white font-bold">Tell Us What You Need</h2>
                <span class="material-symbols-outlined text-primary">engineering</span>
            </div>

            <div id="serviceRequestStatus" class="hidden mb-6 p-4 rounded font-body-md text-sm"></div>

            <form id="serviceRequestForm" action="{{ route('requestForServices.store') }}" method="POST" enctype="multipart/form-data" class="space-y-6">
                @csrf

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="relative">
                        <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="sr-name" name="full_name" placeholder="Full Name" type="text" required>
                        <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="sr-name">Full Name</label>
                    </div>
                    <div class="relative">
                        <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="sr-phone" name="phone" placeholder="Business Phone" type="text" required>
                        <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="sr-phone">Business Phone</label>
                    </div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <div class="relative">
                        <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="sr-email" name="email" placeholder="Business Email" type="email" required>
                        <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="sr-email">Business Email</label>
                    </div>
                    <div class="relative">
                        <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="sr-company" name="company" placeholder="Company Name" type="text">
                        <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="sr-company">Company Name (optional)</label>
                    </div>
                </div>

                <div class="relative">
                    <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="sr-address" name="address" placeholder="Address" type="text">
                    <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="sr-address">Address (optional)</label>
                </div>

                <div class="relative">
                    <label class="font-label-mono text-[10px] text-primary uppercase block mb-2">Describe Your Problem</label>
                    <textarea class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-on-surface-variant/30 font-body-md" id="sr-problem" name="problem_details" placeholder="Tell us what's happening and what you need help with..." rows="4" required></textarea>
                </div>

                <div class="relative">
                    <label class="font-label-mono text-[10px] text-primary uppercase block mb-2">Photo of the Issue (optional)</label>
                    <div class="flex items-center gap-4">
                        <label for="sr-image" class="shrink-0 cursor-pointer bg-white/5 border border-dashed border-white/20 hover:border-primary text-on-surface-variant hover:text-primary transition-all rounded px-4 py-3 flex items-center gap-2 font-label-mono text-xs uppercase tracking-widest">
                            <span class="material-symbols-outlined text-[18px]">upload</span>
                            Choose File
                        </label>
                        <input class="hidden" id="sr-image" name="problem_image" type="file" accept="image/*">
                        <span id="sr-image-name" class="font-body-md text-sm text-on-surface-variant/70 truncate">No file selected</span>
                        <img id="sr-image-preview" src="#" alt="Preview" class="hidden w-12 h-12 object-cover rounded border border-white/10 shrink-0">
                    </div>
                </div>

                <div class="flex flex-col gap-6 pt-4 border-t border-white/10">
                    <button class="w-full bg-primary text-on-primary font-headline-md font-bold text-sm px-8 py-4 rounded hover:bg-primary-fixed transition-all flex items-center justify-center gap-2 group" type="submit" id="serviceRequestSubmitBtn">
                        <span id="serviceRequestSubmitLabel">GET STARTED</span>
                        <span class="material-symbols-outlined text-[18px] group-hover:translate-x-1 transition-transform">send</span>
                    </button>
                </div>
            </form>
        </div>
    </div>
</main>

@endsection

@section('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var form = document.getElementById('serviceRequestForm');
        if (!form) return;

        var statusBox = document.getElementById('serviceRequestStatus');
        var submitBtn = document.getElementById('serviceRequestSubmitBtn');
        var submitLabel = document.getElementById('serviceRequestSubmitLabel');
        var imageInput = document.getElementById('sr-image');
        var imageName = document.getElementById('sr-image-name');
        var imagePreview = document.getElementById('sr-image-preview');

        imageInput.addEventListener('change', function () {
            var file = imageInput.files && imageInput.files[0];
            if (!file) {
                imageName.textContent = 'No file selected';
                imagePreview.classList.add('hidden');
                return;
            }
            imageName.textContent = file.name;
            var reader = new FileReader();
            reader.onload = function (e) {
                imagePreview.src = e.target.result;
                imagePreview.classList.remove('hidden');
            };
            reader.readAsDataURL(file);
        });

        function showStatus(text, isSuccess) {
            statusBox.textContent = text;
            statusBox.classList.remove('hidden', 'bg-green-500/10', 'text-green-400', 'border', 'border-green-500/30', 'bg-red-500/10', 'text-red-400', 'border-red-500/30');
            if (isSuccess) {
                statusBox.classList.add('bg-green-500/10', 'text-green-400', 'border', 'border-green-500/30');
            } else {
                statusBox.classList.add('bg-red-500/10', 'text-red-400', 'border-red-500/30');
            }
        }

        form.addEventListener('submit', function (e) {
            e.preventDefault();

            var fd = new FormData(form);

            submitBtn.disabled = true;
            submitLabel.textContent = 'SUBMITTING...';
            statusBox.classList.add('hidden');

            fetch(form.action, {
                method: 'POST',
                headers: {
                    'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').content,
                    'Accept': 'application/json'
                },
                body: fd
            })
                .then(function (res) {
                    return res.json().then(function (data) { return { ok: res.ok, data: data }; });
                })
                .then(function (result) {
                    var data = result.data;
                    if (result.ok && data.status) {
                        showStatus(data.message || 'Your service request has been submitted successfully.', true);
                        form.reset();
                        imageName.textContent = 'No file selected';
                        imagePreview.classList.add('hidden');
                    } else if (data.errors) {
                        var firstError = Object.values(data.errors)[0];
                        showStatus(Array.isArray(firstError) ? firstError[0] : 'Please check the form and try again.', false);
                    } else {
                        showStatus(data.errorMessage || data.warningMessage || 'Something went wrong. Please try again.', false);
                    }
                })
                .catch(function () {
                    showStatus('Something went wrong. Please try again.', false);
                })
                .finally(function () {
                    submitBtn.disabled = false;
                    submitLabel.textContent = 'GET STARTED';
                });
        });
    });
</script>
@endsection

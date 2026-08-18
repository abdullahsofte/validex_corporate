@extends('website.layouts.tw')

@section('title', 'Contact Us')
@section('description', 'Get in touch with ' . $siteInfo->name . ' for technical consultations, product enquiries and support requests.')
@section('body_class', 'page-contact')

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
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-16 lg:gap-24">

        {{-- Left Side: Information --}}
        <div class="flex flex-col gap-12">
            <section>
                <span class="font-label-mono text-label-mono text-primary uppercase tracking-widest mb-4 block flex items-center gap-2">
                    <span class="w-8 h-[1px] bg-primary"></span>
                    Connect with our team
                </span>
                <h1 class="font-display-lg text-display-lg md:text-[56px] leading-[1.1] mb-6 text-white font-extrabold">
                    Let's Talk<br>
                    <span class="text-primary">Technical Solutions.</span>
                </h1>
                <p class="font-body-lg text-body-lg text-on-surface-variant max-w-md">
                    Reach out to {{ $siteInfo->name }} for product enquiries, technical consultations, or support requests. Our team responds promptly to every request.
                </p>
                <div class="mt-8 flex flex-wrap gap-4">
                    @if ($siteInfo->phone)
                        <a class="glass-panel flex items-center gap-3 px-6 py-3 rounded hover:border-primary transition-colors group" href="tel:{{ preg_replace('/\s+/', '', $siteInfo->phone) }}">
                            <span class="material-symbols-outlined text-primary group-hover:scale-110 transition-transform">call</span>
                            <span class="font-headline-md text-sm font-bold text-white">{{ $siteInfo->phone }}</span>
                        </a>
                    @endif
                    @if ($siteInfo->email)
                        <a class="glass-panel flex items-center gap-3 px-6 py-3 rounded hover:border-primary transition-colors group" href="mailto:{{ $siteInfo->email }}">
                            <span class="material-symbols-outlined text-primary group-hover:scale-110 transition-transform">mail</span>
                            <span class="font-headline-md text-sm font-bold text-white">{{ $siteInfo->email }}</span>
                        </a>
                    @endif
                </div>
            </section>

            {{-- Office --}}
            <section class="space-y-6">
                <div class="flex items-center justify-between border-b border-white/10 pb-2">
                    <h3 class="font-label-mono text-label-mono text-white/50 uppercase tracking-widest">Our Office</h3>
                    <span class="material-symbols-outlined text-white/30 text-sm">public</span>
                </div>
                <div class="glass-panel p-5 rounded tech-border-left hover:bg-white/5 transition-colors group">
                    <div class="flex justify-between items-start mb-3">
                        <div>
                            <h4 class="font-headline-md text-lg text-white font-bold group-hover:text-primary transition-colors">{{ $siteInfo->name }}</h4>
                            @if ($siteInfo->address)
                                <p class="font-label-mono text-[11px] text-primary mt-1">{{ $siteInfo->address }}</p>
                            @endif
                        </div>
                        <span class="material-symbols-outlined text-white/20 group-hover:text-primary transition-colors">domain</span>
                    </div>
                    <div class="space-y-2 mt-4">
                        @if ($siteInfo->phone)
                            <p class="text-sm text-on-surface-variant font-label-mono flex items-center gap-2">
                                <span class="material-symbols-outlined text-[16px]">call</span> {{ $siteInfo->phone }}
                            </p>
                        @endif
                        @if ($siteInfo->email)
                            <p class="text-sm text-on-surface-variant font-label-mono flex items-center gap-2">
                                <span class="material-symbols-outlined text-[16px]">mail</span> {{ $siteInfo->email }}
                            </p>
                        @endif
                    </div>
                </div>

                <div class="mt-8">
                    <div class="flex items-center gap-2 mb-4">
                        <span class="w-2 h-2 bg-primary rounded-full"></span>
                        <h4 class="font-label-mono text-[10px] text-white/50 uppercase tracking-widest">Find Us</h4>
                    </div>
                    <div class="glass-panel rounded-lg overflow-hidden border border-white/10 h-64 relative">
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d29200.416188467032!2d90.34686827806806!3d23.816749031981892!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755c12f3c6b8c9b%3A0x6a69c4c5e229a516!2sMirpur%2011%2C%20Dhaka%201216!5e0!3m2!1sen!2sbd!4v1763730483275!5m2!1sen!2sbd" width="100%" height="100%" style="border:0;" allowfullscreen loading="lazy" referrerpolicy="no-referrer-when-downgrade" class="grayscale-[30%] contrast-125"></iframe>
                    </div>
                </div>
            </section>
        </div>

        {{-- Right Side: Form --}}
        <div>
            <div class="glass-panel p-8 md:p-10 rounded-lg relative overflow-hidden">
                <div class="absolute top-0 right-0 w-32 h-32 bg-primary/10 rounded-bl-full blur-2xl pointer-events-none"></div>
                <div class="absolute top-0 left-0 w-full h-1 bg-gradient-to-r from-primary/50 to-transparent"></div>
                <div class="mb-8 flex items-center justify-between">
                    <h2 class="font-headline-lg text-2xl text-white font-bold">Send Us a Message</h2>
                    <span class="material-symbols-outlined text-primary">forum</span>
                </div>

                <div id="contactFormStatus" class="hidden mb-6 p-4 rounded font-body-md text-sm"></div>

                <form id="contactForm" action="{{ route('contactUs.store') }}" method="POST" class="space-y-6">
                    @csrf
                    <input type="hidden" name="subject" id="contactSubject" value="Website Inquiry">

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="relative">
                            <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="cf-name" name="name" placeholder="Full Name" type="text" required>
                            <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="cf-name">Full Name</label>
                        </div>
                        <div class="relative">
                            <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="cf-email" name="email" placeholder="Email Address" type="email" required>
                            <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="cf-email">Email Address</label>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="relative">
                            <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="cf-phone" name="phone" placeholder="Phone Number" type="text" required>
                            <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="cf-phone">Phone Number</label>
                        </div>
                        <div class="relative">
                            <input class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-transparent peer font-body-md" id="cf-company" name="company" placeholder="Company Name" type="text">
                            <label class="absolute left-4 top-3.5 text-on-surface-variant/70 text-sm transition-all pointer-events-none peer-focus:-top-2 peer-focus:left-2 peer-focus:bg-[#1a1c1c] peer-focus:px-1 peer-focus:text-xs peer-[:not(:placeholder-shown)]:-top-2 peer-[:not(:placeholder-shown)]:left-2 peer-[:not(:placeholder-shown)]:bg-[#1a1c1c] peer-[:not(:placeholder-shown)]:px-1 peer-[:not(:placeholder-shown)]:text-xs" for="cf-company">Company Name (optional)</label>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <div class="relative">
                            <label class="font-label-mono text-[10px] text-primary uppercase block mb-2">Industry Sector</label>
                            <select class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all appearance-none font-body-md" id="cf-sector" name="sector">
                                <option class="bg-[#121212]" value="">Not specified</option>
                                <option class="bg-[#121212]" value="Textile/RMG">Textile/RMG</option>
                                <option class="bg-[#121212]" value="Cement Industry">Cement Industry</option>
                                <option class="bg-[#121212]" value="Pharmaceuticals">Pharmaceuticals</option>
                                <option class="bg-[#121212]" value="Other Engineering">Other Engineering</option>
                            </select>
                        </div>
                        <div class="relative">
                            <label class="font-label-mono text-[10px] text-primary uppercase block mb-2">Urgency Level</label>
                            <select class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all appearance-none font-body-md" id="cf-urgency" name="urgency">
                                <option class="bg-[#121212]" value="Standard (2-3 Days)">Standard (2-3 Days)</option>
                                <option class="bg-[#121212]" value="High Priority (24h)">High Priority (24h)</option>
                                <option class="bg-[#121212]" value="Critical / Immediate">Critical / Immediate</option>
                            </select>
                        </div>
                    </div>

                    <div class="relative mt-2">
                        <label class="font-label-mono text-[10px] text-primary uppercase block mb-2">Message</label>
                        <textarea class="w-full bg-white/5 border border-white/10 text-white focus:ring-0 focus:border-primary px-4 py-3.5 rounded transition-all placeholder:text-on-surface-variant/30 font-body-md" id="cf-message" placeholder="Describe your operational needs..." rows="4" required></textarea>
                    </div>

                    <div class="flex flex-col gap-6 pt-4 border-t border-white/10">
                        <button class="w-full bg-primary text-on-primary font-headline-md font-bold text-sm px-8 py-4 rounded hover:bg-primary-fixed transition-all flex items-center justify-center gap-2 group" type="submit" id="contactSubmitBtn">
                            <span id="contactSubmitLabel">SEND MESSAGE</span>
                            <span class="material-symbols-outlined text-[18px] group-hover:translate-x-1 transition-transform">send</span>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>

@endsection

@section('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function () {
        var form = document.getElementById('contactForm');
        if (!form) return;

        var statusBox = document.getElementById('contactFormStatus');
        var submitBtn = document.getElementById('contactSubmitBtn');
        var submitLabel = document.getElementById('contactSubmitLabel');

        function showStatus(text, isSuccess) {
            statusBox.textContent = text;
            statusBox.classList.remove('hidden', 'bg-green-500/10', 'text-green-400', 'border', 'border-green-500/30', 'bg-red-500/10', 'text-red-400', 'border-red-500/30');
            if (isSuccess) {
                statusBox.classList.add('bg-green-500/10', 'text-green-400', 'border', 'border-green-500/30');
            } else {
                statusBox.classList.add('bg-red-500/10', 'text-red-400', 'border', 'border-red-500/30');
            }
        }

        form.addEventListener('submit', function (e) {
            e.preventDefault();

            // Compose the single "message" field required by the backend from the
            // free-text message plus company / sector / urgency selections.
            var company = form.company.value.trim();
            var sectorEl = form.sector;
            var urgencyEl = form.urgency;
            var sectorText = sectorEl.value;
            var urgencyText = urgencyEl.value;
            var freeText = document.getElementById('cf-message').value.trim();

            var lines = [];
            if (company) lines.push('Company: ' + company);
            if (sectorText) lines.push('Sector: ' + sectorText);
            if (urgencyText) lines.push('Urgency: ' + urgencyText);
            lines.push('Message: ' + freeText);

            document.getElementById('contactSubject').value = [sectorText, urgencyText].filter(Boolean).join(' - ') || 'Website Inquiry';

            var fd = new FormData(form);
            fd.set('message', lines.join('\n'));
            fd.delete('company');
            fd.delete('sector');
            fd.delete('urgency');

            submitBtn.disabled = true;
            submitLabel.textContent = 'SENDING...';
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
                        showStatus(data.message || 'Your message has been sent successfully.', true);
                        form.reset();
                    } else if (data.errors) {
                        var firstError = Object.values(data.errors)[0];
                        showStatus(Array.isArray(firstError) ? firstError[0] : 'Please check the form and try again.', false);
                    } else {
                        showStatus(data.errorMessage || 'Something went wrong. Please try again.', false);
                    }
                })
                .catch(function () {
                    showStatus('Something went wrong. Please try again.', false);
                })
                .finally(function () {
                    submitBtn.disabled = false;
                    submitLabel.textContent = 'SEND MESSAGE';
                });
        });
    });
</script>
@endsection

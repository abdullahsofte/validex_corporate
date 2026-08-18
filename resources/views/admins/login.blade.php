<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - {{ env('APP_NAME', 'Admin') }}</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://unpkg.com/feather-icons"></script>

    <style>
        * { box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            margin: 0;
            min-height: 100vh;
            display: flex;
            background: #121212;
        }

        .login-shell {
            display: flex;
            width: 100%;
            min-height: 100vh;
        }

        /* ---------- Left brand panel ---------- */
        .brand-panel {
            position: relative;
            flex: 1 1 46%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 3rem;
            background:
                radial-gradient(circle at 15% 20%, rgba(255, 200, 16, 0.14), transparent 45%),
                radial-gradient(circle at 85% 80%, rgba(255, 200, 16, 0.08), transparent 45%),
                #121212;
            overflow: hidden;
        }

        .brand-panel::before {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255, 255, 255, 0.04) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.04) 1px, transparent 1px);
            background-size: 40px 40px;
            pointer-events: none;
        }

        .brand-top, .brand-bottom { position: relative; z-index: 1; }

        .brand-top .logo-mark {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .brand-top .logo-mark img {
            height: 38px;
            width: auto;
        }

        .brand-top .logo-mark span {
            color: #fff;
            font-weight: 700;
            font-size: 1.1rem;
            letter-spacing: 0.02em;
        }

        .brand-bottom h1 {
            color: #fff;
            font-size: 2.4rem;
            line-height: 1.2;
            font-weight: 800;
            margin: 0 0 1rem;
            max-width: 420px;
        }

        .brand-bottom h1 span { color: #ffc810; }

        .brand-bottom p {
            color: rgba(255, 255, 255, 0.6);
            font-size: 1rem;
            line-height: 1.6;
            max-width: 400px;
            margin: 0 0 2rem;
        }

        .brand-stats {
            display: flex;
            gap: 2rem;
        }

        .brand-stats div { border-left: 2px solid #ffc810; padding-left: 0.9rem; }

        .brand-stats strong {
            display: block;
            color: #fff;
            font-size: 1.3rem;
            font-weight: 800;
        }

        .brand-stats small {
            color: rgba(255, 255, 255, 0.45);
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        /* ---------- Right form panel ---------- */
        .form-panel {
            flex: 1 1 54%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f7f7f8;
            padding: 2rem;
        }

        .login-container {
            width: 100%;
            max-width: 400px;
        }

        .login-container .mobile-logo {
            display: none;
            justify-content: center;
            margin-bottom: 1.5rem;
        }

        .login-container .mobile-logo img { height: 44px; width: auto; }

        h2 {
            font-size: 1.65rem;
            margin-bottom: 0.4rem;
            font-weight: 700;
            color: #16171a;
        }

        p.subtitle {
            color: #767981;
            margin-bottom: 2rem;
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 1.25rem;
            text-align: left;
        }

        label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #16171a;
            display: block;
            margin-bottom: 0.4rem;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper input {
            width: 100%;
            padding: 0.8rem 1rem 0.8rem 2.6rem;
            border: 1.5px solid #e3e3e6;
            background-color: #fff;
            border-radius: 8px;
            font-size: 0.95rem;
            color: #16171a;
            font-family: inherit;
            transition: border-color 0.15s ease, box-shadow 0.15s ease;
        }

        .input-wrapper input::placeholder { color: #a6a8ae; }

        .input-wrapper input:focus {
            outline: none;
            border-color: #ffc810;
            box-shadow: 0 0 0 3px rgba(255, 200, 16, 0.25);
        }

        .input-wrapper .icon {
            position: absolute;
            left: 0.9rem;
            top: 50%;
            transform: translateY(-50%);
            color: #a6a8ae;
            display: flex;
        }

        .input-wrapper .icon svg { width: 18px; height: 18px; }

        .password-toggle {
            position: absolute;
            right: 0.9rem;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #a6a8ae;
            display: flex;
        }

        .password-toggle svg { width: 18px; height: 18px; }

        .options-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            font-size: 0.85rem;
        }

        .checkbox-container {
            display: flex;
            align-items: center;
            cursor: pointer;
            color: #4a4c53;
            gap: 0.4rem;
        }

        .checkbox-container input[type="checkbox"] {
            accent-color: #ffc810;
            width: 16px;
            height: 16px;
            margin: 0;
        }

        .forgot-password {
            color: #16171a;
            font-weight: 600;
            text-decoration: none;
            border-bottom: 1px solid transparent;
        }

        .forgot-password:hover {
            border-bottom-color: #ffc810;
        }

        .btn-submit {
            position: relative;
            width: 100%;
            padding: 0.95rem;
            background-color: #ffc810;
            color: #16171a;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            cursor: pointer;
            font-weight: 700;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 0.5rem;
            transition: background-color 0.15s ease, transform 0.1s ease;
            font-family: inherit;
        }

        .btn-submit:hover { background-color: #f5bf00; }
        .btn-submit:active { transform: translateY(1px); }
        .btn-submit:disabled { cursor: not-allowed; opacity: 0.85; }

        .btn-submit.loading .btn-text {
            visibility: hidden;
        }

        .spinner {
            border: 3px solid rgba(22, 23, 26, 0.2);
            border-top: 3px solid #16171a;
            border-radius: 50%;
            width: 20px;
            height: 20px;
            animation: spin 0.8s linear infinite;
            position: absolute;
            display: none;
        }

        .btn-submit.loading .spinner {
            display: inline-block;
        }

        @keyframes spin {
            from { transform: rotate(0deg); }
            to   { transform: rotate(360deg); }
        }

        .error-message {
            color: #d9342f;
            font-size: 0.8rem;
            margin-top: 0.4rem;
        }

        .alert {
            background-color: #fdecea;
            color: #b91c1c;
            padding: 0.9rem 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
            border: 1px solid #f6c1bd;
            font-size: 0.85rem;
            text-align: left;
        }

        .alert ul {
            margin: 0;
            padding: 0;
            list-style: none;
        }

        @media (max-width: 900px) {
            .brand-panel { display: none; }
            .form-panel { flex: 1 1 100%; }
            .login-container .mobile-logo { display: flex; }
        }
    </style>
</head>

<body>
    <div class="login-shell">
        <aside class="brand-panel">
            <div class="brand-top">
                <div class="logo-mark">
                    @if ($siteInfo->logo)
                        <img src="{{ $siteInfo->logo }}" alt="{{ $siteInfo->name }}">
                    @endif
                    <span>{{ $siteInfo->name }}</span>
                </div>
            </div>
            <div class="brand-bottom">
                <h1>Manage your platform with <span>precision</span>.</h1>
                <p>Sign in to the admin control center to manage products, content, and every corner of {{ $siteInfo->name }} from one place.</p>
                <div class="brand-stats">
                    <div>
                        <strong>Secure</strong>
                        <small>Access Control</small>
                    </div>
                    <div>
                        <strong>Fast</strong>
                        <small>Content Updates</small>
                    </div>
                    <div>
                        <strong>Reliable</strong>
                        <small>Uptime</small>
                    </div>
                </div>
            </div>
        </aside>

        <main class="form-panel">
            <div class="login-container">
                <div class="mobile-logo">
                    @if ($siteInfo->logo)
                        <img src="{{ $siteInfo->logo }}" alt="{{ $siteInfo->name }}">
                    @endif
                </div>
                <h2>Welcome back</h2>
                <p class="subtitle">Please sign in to your account to continue.</p>
                @if ($errors->any())
                    <div class="alert">
                        <ul>
                            @foreach ($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                @endif
                <form action="{{ route('admin.loginAction') }}" id="ajax_form" method="POST">
                    @csrf
                    <div class="form-group">
                        <label for="login-email">Email/Username</label>
                        <div class="input-wrapper">
                            <span class="icon" data-feather="user"></span>
                            <input type="text" id="login-email" name="userName"
                                   placeholder="Username or email"
                                   value="{{ old('userName', request()->userName) }}" required autofocus>
                        </div>
                    </div>
                    <div class="form-group">
                        <div class="options-row" style="margin-bottom: 0.4rem;">
                            <label style="margin-bottom: 0;">Password</label>
                            <a href="#" class="forgot-password">Forgot Password?</a>
                        </div>
                        <div class="input-wrapper">
                            <span class="icon" data-feather="lock"></span>
                            <input type="password" id="login-password" name="password" placeholder="Password" required>
                            <span class="password-toggle" data-target="login-password">
                                <i data-feather="eye"></i>
                            </span>
                        </div>
                    </div>
                    <div class="options-row">
                        <label class="checkbox-container">
                            <input type="checkbox" name="remember">
                            Remember me
                        </label>
                    </div>
                    <button type="submit" class="btn-submit">
                        <span class="btn-text">Sign In</span>
                        <span class="spinner"></span>
                    </button>
                </form>
            </div>
        </main>
    </div>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
    <script>
        $(document).ready(function() {
            feather.replace();
            // Password toggle
            $(document).on("click", ".password-toggle", function() {
                const input = $(this).closest(".input-wrapper").find("input");
                const icon = $(this).find("i");
                if (input.attr("type") === "password") {
                    input.attr("type", "text");
                    icon.replaceWith('<i data-feather="eye-off"></i>');
                } else {
                    input.attr("type", "password");
                    icon.replaceWith('<i data-feather="eye"></i>');
                }
                feather.replace();
            });

            // AJAX Login
            $("form#ajax_form").on("submit", function(e) {
                e.preventDefault();

                var form = $(this);
                var btn = form.find(".btn-submit");
                btn.addClass("loading").prop("disabled", true);

                $(".error-message").remove();

                $.ajax({
                    url: form.attr("action"),
                    type: form.attr("method"),
                    data: new FormData(form[0]),
                    processData: false,
                    contentType: false,

                    success: function(res) {
                        alert(res.message || "Login successful");
                        if (res.redirectUrl) {
                            window.location.href = res.redirectUrl;
                        }
                    },
                    error: function(xhr) {
                        if (xhr.status === 422) {
                            var errors = xhr.responseJSON.errors;
                            $.each(errors, function(field, messages) {
                                $('[name="' + field + '"]').after(
                                    '<div class="error-message">' + messages.join('<br>') + '</div>'
                                );
                            });
                        } else {
                            alert("Unexpected error");
                        }
                    },

                    complete: function() {
                        btn.removeClass("loading").prop("disabled", false);
                    }
                });
            });
        });
    </script>
</body>
</html>

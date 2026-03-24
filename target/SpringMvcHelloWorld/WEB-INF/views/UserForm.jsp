<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Chic Look</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Montserrat', sans-serif;
            background: #f8f8f8;
            min-height: 100vh;
        }

        /* ── Navbar ── */
        .navbar-brand-name {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem;
            font-weight: 700;
            letter-spacing: 3px;
            color: #1a1a1a !important;
        }
        .brand-tagline {
            font-size: 0.65rem;
            letter-spacing: 2px;
            color: #888;
            text-transform: uppercase;
        }

        /* ── Page wrapper ── */
        .page-wrapper {
            min-height: calc(100vh - 120px);
            display: flex;
            align-items: center;
            padding: 60px 0;
        }

        /* ── Card ── */
        .register-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 40px rgba(0,0,0,0.10);
            padding: 48px 44px;
            max-width: 560px;
            width: 100%;
            margin: 0 auto;
        }

        .register-card .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: 1px;
            color: #1a1a1a;
        }

        /* ── Form controls ── */
        .form-control, .form-select {
            border-radius: 8px;
            border: 1.5px solid #e0e0e0;
            padding: 10px 14px;
            font-size: 0.92rem;
            transition: border-color .2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: #1a1a1a;
            box-shadow: none;
        }
        .form-label {
            font-size: 0.82rem;
            font-weight: 600;
            letter-spacing: .5px;
            color: #555;
            margin-bottom: 5px;
        }

        /* ── Password wrapper ── */
        .input-group .btn-outline-secondary {
            border-color: #e0e0e0;
            color: #888;
        }
        .input-group .btn-outline-secondary:hover { color: #1a1a1a; }

        /* ── Submit button ── */
        .btn-register {
            background: #1a1a1a;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 13px;
            font-size: 0.95rem;
            font-weight: 600;
            letter-spacing: 1px;
            width: 100%;
            transition: background .2s;
        }
        .btn-register:hover { background: #333; color: #fff; }

        /* ── Divider ── */
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            color: #aaa;
            font-size: 0.8rem;
            margin: 22px 0;
        }
        .divider::before, .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #e0e0e0;
        }
        .divider span { margin: 0 12px; }

        /* ── Alert ── */
        .alert-error {
            background: #fff5f5;
            border: 1px solid #f5c6cb;
            border-radius: 8px;
            color: #842029;
            padding: 12px 16px;
            font-size: 0.88rem;
            margin-bottom: 20px;
        }

        /* ── Password strength ── */
        .strength-bar {
            height: 4px;
            border-radius: 4px;
            background: #e0e0e0;
            margin-top: 6px;
            overflow: hidden;
        }
        .strength-fill {
            height: 100%;
            width: 0;
            border-radius: 4px;
            transition: width .3s, background .3s;
        }
        .strength-text {
            font-size: 0.75rem;
            margin-top: 4px;
        }

        /* ── Footer note ── */
        .footer-note {
            text-align: center;
            font-size: 0.82rem;
            color: #888;
            margin-top: 24px;
        }
        .footer-note a {
            color: #1a1a1a;
            font-weight: 600;
            text-decoration: none;
        }
        .footer-note a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<!-- ── Navbar ── -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <div class="navbar-brand-name">CHIC LOOK</div>
            <div class="brand-tagline">Classic, Smart, Colorful</div>
        </a>
        <div class="ms-auto d-flex gap-3 align-items-center">
            <a href="${pageContext.request.contextPath}/signin" class="btn btn-outline-dark btn-sm px-4">Sign In</a>
        </div>
    </div>
</nav>

<!-- ── Page ── -->
<div class="page-wrapper">
    <div class="container">

        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4" style="max-width:560px;margin:0 auto;">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/" class="text-dark">Home</a></li>
                <li class="breadcrumb-item active">Register</li>
            </ol>
        </nav>

        <div class="register-card">

            <div class="text-center mb-4">
                <h2 class="section-title mb-1">Create Account</h2>
                <p class="text-muted" style="font-size:.88rem;">Join Chic Look for exclusive offers</p>
            </div>

            <!-- Error message -->
            <c:if test="${not empty error}">
                <div class="alert-error">
                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                </div>
            </c:if>

            <!-- Registration Form -->
            <form action="${pageContext.request.contextPath}/register" method="POST" id="registerForm" novalidate>

                <div class="row g-3">
                    <!-- First / Last name -->
                    <div class="col-md-6">
                        <label class="form-label">First Name *</label>
                        <input type="text" class="form-control" name="firstName"
                               value="${user.firstName}" required minlength="2"
                               placeholder="Asha">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Last Name *</label>
                        <input type="text" class="form-control" name="lastName"
                               value="${user.lastName}" required minlength="2"
                               placeholder="Sharma">
                    </div>

                    <!-- Email -->
                    <div class="col-12">
                        <label class="form-label">Email Address *</label>
                        <input type="email" class="form-control" name="email"
                               value="${user.email}" required
                               placeholder="you@example.com">
                    </div>

                    <!-- Phone -->
                    <div class="col-12">
                        <label class="form-label">Phone Number</label>
                        <input type="tel" class="form-control" name="phone"
                               value="${user.phone}" placeholder="+977 98XXXXXXXX">
                    </div>

                    <!-- Username -->
                    <div class="col-12">
                        <label class="form-label">Username *</label>
                        <input type="text" class="form-control" name="username"
                               value="${user.username}" required minlength="3"
                               placeholder="Choose a unique username">
                        <small class="text-muted" style="font-size:.75rem;">This will be used to sign in</small>
                    </div>

                    <!-- Password -->
                    <div class="col-12">
                        <label class="form-label">Password *</label>
                        <div class="input-group">
                            <input type="password" class="form-control" name="password"
                                   id="regPassword" required minlength="8"
                                   placeholder="Min. 8 characters"
                                   oninput="checkStrength(this.value)">
                            <button class="btn btn-outline-secondary" type="button"
                                    onclick="togglePwd('regPassword','eyeReg')">
                                <i class="far fa-eye" id="eyeReg"></i>
                            </button>
                        </div>
                        <div class="strength-bar"><div class="strength-fill" id="strengthFill"></div></div>
                        <div class="strength-text text-muted" id="strengthText"></div>
                    </div>

                    <!-- Confirm Password -->
                    <div class="col-12">
                        <label class="form-label">Confirm Password *</label>
                        <div class="input-group">
                            <input type="password" class="form-control" name="confirmPassword"
                                   id="regConfirm" required minlength="8"
                                   placeholder="Re-enter your password">
                            <button class="btn btn-outline-secondary" type="button"
                                    onclick="togglePwd('regConfirm','eyeConf')">
                                <i class="far fa-eye" id="eyeConf"></i>
                            </button>
                        </div>
                        <div class="text-danger small mt-1" id="matchMsg" style="display:none;">
                            <i class="fas fa-times-circle me-1"></i>Passwords do not match
                        </div>
                    </div>

                    <!-- Terms -->
                    <div class="col-12">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="agreeTerms" required>
                            <label class="form-check-label" for="agreeTerms" style="font-size:.82rem;">
                                I agree to the <a href="#" class="text-dark fw-semibold">Terms &amp; Conditions</a>
                                and <a href="#" class="text-dark fw-semibold">Privacy Policy</a>
                            </label>
                        </div>
                    </div>

                    <!-- Newsletter -->
                    <div class="col-12">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="newsletter"
                                   id="newsletter" ${user.newsletter ? 'checked' : ''}>
                            <label class="form-check-label" for="newsletter" style="font-size:.82rem;">
                                Subscribe to our newsletter for exclusive offers
                            </label>
                        </div>
                    </div>

                    <!-- Submit -->
                    <div class="col-12 mt-2">
                        <button type="submit" class="btn-register" id="submitBtn">
                            <i class="fas fa-user-plus me-2"></i>Create Account
                        </button>
                    </div>
                </div>
            </form>

            <div class="divider"><span>OR</span></div>

            <div class="footer-note">
                Already have an account?
                <a href="${pageContext.request.contextPath}/signin">Sign In</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    /* Toggle password visibility */
    function togglePwd(inputId, iconId) {
        const inp = document.getElementById(inputId);
        const ico = document.getElementById(iconId);
        if (inp.type === 'password') {
            inp.type = 'text';
            ico.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            inp.type = 'password';
            ico.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }

    /* Password strength */
    function checkStrength(val) {
        const fill = document.getElementById('strengthFill');
        const text = document.getElementById('strengthText');
        let score = 0;
        if (val.length >= 8)  score++;
        if (/[A-Z]/.test(val)) score++;
        if (/[0-9]/.test(val)) score++;
        if (/[^A-Za-z0-9]/.test(val)) score++;

        const levels = [
            { pct: '0%',   color: '#e0e0e0', label: '' },
            { pct: '25%',  color: '#e74c3c', label: 'Weak' },
            { pct: '50%',  color: '#f39c12', label: 'Fair' },
            { pct: '75%',  color: '#2ecc71', label: 'Good' },
            { pct: '100%', color: '#27ae60', label: 'Strong' },
        ];
        fill.style.width    = levels[score].pct;
        fill.style.background = levels[score].color;
        text.textContent    = val.length ? levels[score].label : '';
        text.style.color    = levels[score].color;
    }

    /* Real-time confirm-password check */
    document.getElementById('regConfirm').addEventListener('input', function() {
        const msg = document.getElementById('matchMsg');
        msg.style.display =
            (this.value && this.value !== document.getElementById('regPassword').value)
                ? 'block' : 'none';
    });

    /* Final form validation before submit */
    document.getElementById('registerForm').addEventListener('submit', function(e) {
        const pwd   = document.getElementById('regPassword').value;
        const conf  = document.getElementById('regConfirm').value;
        const terms = document.getElementById('agreeTerms').checked;

        if (pwd !== conf) {
            e.preventDefault();
            document.getElementById('matchMsg').style.display = 'block';
            document.getElementById('regConfirm').focus();
            return;
        }
        if (!terms) {
            e.preventDefault();
            alert('Please agree to the Terms & Conditions to continue.');
        }
    });
</script>
</body>
</html>

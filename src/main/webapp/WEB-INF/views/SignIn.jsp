<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In - Chic Look</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Montserrat', sans-serif; background: #f8f8f8; min-height: 100vh; }

        .navbar-brand-name {
            font-family: 'Playfair Display', serif;
            font-size: 1.6rem; font-weight: 700;
            letter-spacing: 3px; color: #1a1a1a !important;
        }
        .brand-tagline { font-size: .65rem; letter-spacing: 2px; color: #888; text-transform: uppercase; }

        .page-wrapper {
            min-height: calc(100vh - 120px);
            display: flex; align-items: center; padding: 60px 0;
        }

        .signin-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 40px rgba(0,0,0,.10);
            padding: 48px 44px;
            max-width: 440px; width: 100%; margin: 0 auto;
        }
        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 2rem; font-weight: 700; color: #1a1a1a;
        }

        .form-control {
            border-radius: 8px; border: 1.5px solid #e0e0e0;
            padding: 10px 14px; font-size: .92rem; transition: border-color .2s;
        }
        .form-control:focus { border-color: #1a1a1a; box-shadow: none; }
        .form-label { font-size: .82rem; font-weight: 600; letter-spacing: .5px; color: #555; margin-bottom: 5px; }

        .btn-signin {
            background: #1a1a1a; color: #fff; border: none;
            border-radius: 8px; padding: 13px; font-size: .95rem;
            font-weight: 600; letter-spacing: 1px; width: 100%; transition: background .2s;
        }
        .btn-signin:hover { background: #333; color: #fff; }

        .btn-outline-dark { border-radius: 8px; }

        .divider {
            display: flex; align-items: center;
            color: #aaa; font-size: .8rem; margin: 22px 0;
        }
        .divider::before, .divider::after { content:''; flex:1; border-bottom: 1px solid #e0e0e0; }
        .divider span { margin: 0 12px; }

        .alert-error {
            background: #fff5f5; border: 1px solid #f5c6cb;
            border-radius: 8px; color: #842029;
            padding: 12px 16px; font-size: .88rem; margin-bottom: 20px;
        }

        .footer-note { text-align: center; font-size: .82rem; color: #888; margin-top: 24px; }
        .footer-note a { color: #1a1a1a; font-weight: 600; text-decoration: none; }
        .footer-note a:hover { text-decoration: underline; }

        .input-group .btn-outline-secondary { border-color: #e0e0e0; color: #888; }
        .input-group .btn-outline-secondary:hover { color: #1a1a1a; }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <div class="navbar-brand-name">CHIC LOOK</div>
            <div class="brand-tagline">Classic, Smart, Colorful</div>
        </a>
        <div class="ms-auto d-flex gap-3 align-items-center">
            <a href="${pageContext.request.contextPath}/register" class="btn btn-dark btn-sm px-4">Register</a>
        </div>
    </div>
</nav>

<!-- Page -->
<div class="page-wrapper">
    <div class="container">

        <!-- Breadcrumb -->
        <nav aria-label="breadcrumb" class="mb-4" style="max-width:440px;margin:0 auto;">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/" class="text-dark">Home</a></li>
                <li class="breadcrumb-item active">Sign In</li>
            </ol>
        </nav>

        <div class="signin-card">
            <div class="text-center mb-4">
                <h2 class="section-title mb-1">Welcome Back</h2>
                <p class="text-muted" style="font-size:.88rem;">Sign in to your Chic Look account</p>
            </div>

            <!-- Error -->
            <c:if test="${not empty error}">
                <div class="alert-error">
                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                </div>
            </c:if>

            <!-- Sign In Form -->
            <form action="${pageContext.request.contextPath}/signin" method="POST" id="signinForm">
                <div class="mb-3">
                    <label class="form-label">Username *</label>
                    <input type="text" class="form-control" name="username"
                           required placeholder="Enter your username" autofocus>
                </div>

                <div class="mb-3">
                    <label class="form-label">Password *</label>
                    <div class="input-group">
                        <input type="password" class="form-control" name="password"
                               id="signinPwd" required placeholder="Enter your password">
                        <button class="btn btn-outline-secondary" type="button"
                                onclick="togglePwd()">
                            <i class="far fa-eye" id="eyeIcon"></i>
                        </button>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="form-check mb-0">
                        <input class="form-check-input" type="checkbox" id="rememberMe">
                        <label class="form-check-label" for="rememberMe" style="font-size:.82rem;">Remember me</label>
                    </div>
                    <a href="#" class="text-muted text-decoration-none" style="font-size:.82rem;"
                       onclick="alert('Please contact support to reset your password.'); return false;">
                        Forgot password?
                    </a>
                </div>

                <button type="submit" class="btn-signin">
                    <i class="fas fa-sign-in-alt me-2"></i>Sign In
                </button>
            </form>

            <div class="divider"><span>OR</span></div>

            <div class="footer-note">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/register">Create Account</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function togglePwd() {
        const inp = document.getElementById('signinPwd');
        const ico = document.getElementById('eyeIcon');
        if (inp.type === 'password') {
            inp.type = 'text';
            ico.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            inp.type = 'password';
            ico.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }
</script>
</body>
</html>

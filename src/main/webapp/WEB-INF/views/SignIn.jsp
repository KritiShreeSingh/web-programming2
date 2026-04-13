<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sign In to Your Account</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Poppins:wght@600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #6c63ff;
            --primary-dark: #5a52d5;
            --primary-light: rgba(108,99,255,0.12);
            --dark: #1e1e2e;
            --input-border: #e2e8f0;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #0f0c29 0%, #302b63 50%, #24243e 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 16px;
        }

        /* Floating bg shapes */
        .bg-shape {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.15;
            pointer-events: none;
            z-index: 0;
        }
        .bg-shape-1 { width: 400px; height: 400px; background: #6c63ff; top: -100px; right: -100px; }
        .bg-shape-2 { width: 300px; height: 300px; background: #ec4899; bottom: -80px; left: -80px; }

        /* ── Card ── */
        .login-card {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.97);
            border-radius: 24px;
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.35), 0 0 0 1px rgba(255,255,255,0.1);
            padding: 48px 44px;
            width: 100%;
            max-width: 440px;
            animation: slideUp 0.5s ease;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* Header */
        .card-icon {
            width: 64px; height: 64px;
            background: var(--primary-light);
            border-radius: 18px;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 20px;
        }
        .card-icon i { font-size: 1.8rem; color: var(--primary); }

        .card-title {
            font-family: 'Poppins', sans-serif;
            font-size: 1.9rem; font-weight: 700;
            color: var(--dark);
            text-align: center;
            margin-bottom: 6px;
        }
        .card-subtitle {
            text-align: center; color: #64748b;
            font-size: 0.88rem; margin-bottom: 28px;
        }

        /* ── Form ── */
        .form-group { margin-bottom: 18px; }

        .form-label {
            display: block;
            font-size: 0.82rem; font-weight: 600;
            color: #374151; margin-bottom: 6px;
        }

        .input-wrapper { position: relative; }
        .input-icon {
            position: absolute;
            left: 14px; top: 50%;
            transform: translateY(-50%);
            color: #94a3b8; font-size: 0.9rem;
            transition: color 0.2s;
        }
        .form-control {
            width: 100%;
            padding: 11px 14px 11px 40px;
            font-size: 0.92rem;
            font-family: 'Inter', sans-serif;
            border: 1.5px solid var(--input-border);
            border-radius: 10px;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
            background: #f8fafc;
            color: var(--dark);
        }
        .form-control:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(108,99,255,0.12);
            background: #fff;
        }
        .form-control:focus ~ .input-icon,
        .input-wrapper:focus-within .input-icon { color: var(--primary); }

        /* Password toggle */
        .pwd-wrapper { position: relative; }
        .pwd-wrapper .form-control { padding-right: 44px; }
        .pwd-toggle {
            position: absolute; right: 12px;
            top: 50%; transform: translateY(-50%);
            background: none; border: none; cursor: pointer;
            color: #94a3b8; font-size: 0.9rem; transition: color 0.2s;
        }
        .pwd-toggle:hover { color: var(--primary); }

        /* ── Alerts ── */
        .alert-box {
            border-radius: 10px; padding: 13px 16px;
            font-size: 0.87rem; font-weight: 500;
            margin-bottom: 22px;
            display: flex; align-items: flex-start; gap: 10px;
            animation: fadeIn 0.3s ease;
        }
        @keyframes fadeIn { from { opacity:0; transform:translateY(-6px); } to { opacity:1; transform:translateY(0); } }

        .alert-error  { background:#fef2f2; border:1px solid #fecaca; color:#dc2626; }
        .alert-success { background:#f0fdf4; border:1px solid #86efac; color:#16a34a; }
        .alert-info   { background:#eff6ff; border:1px solid #bfdbfe; color:#1d4ed8; }
        .alert-box i  { font-size:1rem; flex-shrink:0; margin-top:1px; }

        /* ── Submit ── */
        .btn-login {
            width: 100%; padding: 13px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: #fff; border: none;
            border-radius: 10px; font-size: 0.95rem;
            font-weight: 600; font-family: 'Inter', sans-serif;
            cursor: pointer; transition: transform 0.2s, box-shadow 0.2s;
            letter-spacing: 0.3px; margin-top: 6px;
        }
        .btn-login:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(108,99,255,0.4);
        }
        .btn-login:active { transform: translateY(0); }

        /* Divider */
        .divider {
            display: flex; align-items: center; gap: 12px;
            color: #cbd5e1; font-size: 0.8rem; margin: 22px 0;
        }
        .divider::before, .divider::after {
            content: ''; flex: 1; border-top: 1px solid #e2e8f0;
        }

        /* Footer note */
        .footer-note { text-align: center; font-size: 0.85rem; color: #64748b; }
        .footer-note a { color: var(--primary); font-weight: 600; text-decoration: none; }
        .footer-note a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<!-- Background shapes -->
<div class="bg-shape bg-shape-1"></div>
<div class="bg-shape bg-shape-2"></div>

<div class="login-card">

    <!-- Icon & Title -->
    <div class="card-icon">
        <i class="fas fa-sign-in-alt"></i>
    </div>
    <h1 class="card-title">Welcome Back!</h1>
    <p class="card-subtitle">Login to access your account</p>

    <!-- Info (after registration redirect or logout) -->
    <c:if test="${not empty info}">
        <div class="alert-box alert-success">
            <i class="fas fa-check-circle"></i>
            ${info}
        </div>
    </c:if>
    <c:if test="${param.loggedOut}">
        <div class="alert-box alert-info">
            <i class="fas fa-info-circle"></i>
            You have been logged out successfully.
        </div>
    </c:if>

    <!-- Error message -->
    <c:if test="${not empty error}">
        <div class="alert-box alert-error">
            <i class="fas fa-times-circle"></i>
            <div>
                ${error}
                <br><a href="${pageContext.request.contextPath}/user/register"
                       style="color:#b91c1c;font-weight:700;">→ Register here if you haven't yet</a>
            </div>
        </div>
    </c:if>

    <!-- Login Form -->
    <form action="${pageContext.request.contextPath}/signin" method="POST" id="loginForm">

        <!-- Username -->
        <div class="form-group">
            <label class="form-label" for="username">Username</label>
            <div class="input-wrapper">
                <input type="text" class="form-control" id="username" name="username"
                       required placeholder="Enter your username"
                       autofocus autocomplete="username">
                <i class="fas fa-at input-icon"></i>
            </div>
        </div>

        <!-- Password -->
        <div class="form-group">
            <label class="form-label" for="loginPwd">Password</label>
            <div class="pwd-wrapper input-wrapper">
                <input type="password" class="form-control" id="loginPwd" name="password"
                       required placeholder="Enter your password"
                       autocomplete="current-password">
                <i class="fas fa-lock input-icon"></i>
                <button type="button" class="pwd-toggle" onclick="togglePwd()"
                        tabindex="-1" aria-label="Toggle password">
                    <i class="far fa-eye" id="eyeIcon"></i>
                </button>
            </div>
        </div>

        <!-- Submit -->
        <button type="submit" class="btn-login">
            <i class="fas fa-sign-in-alt me-2"></i>Login
        </button>
    </form>

    <div class="divider">OR</div>

    <div class="footer-note">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/user/register">Register here</a>
    </div>

</div>

<script>
    function togglePwd() {
        const inp = document.getElementById('loginPwd');
        const ico = document.getElementById('eyeIcon');
        if (inp.type === 'password') {
            inp.type = 'text';
            ico.className = 'far fa-eye-slash';
        } else {
            inp.type = 'password';
            ico.className = 'far fa-eye';
        }
    }
</script>
</body>
</html>

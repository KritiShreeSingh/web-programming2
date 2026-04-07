<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Chic Look</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root { --brand-primary: #1a1a1a; --white: #ffffff; --bg-light: #f9fafb; --error: #ef4444; }
        body { font-family: 'Montserrat', sans-serif; background-color: var(--bg-light); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        .auth-card { background: var(--white); max-width: 450px; width: 100%; padding: 2.5rem; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.08); }
        .brand-logo { text-align: center; margin-bottom: 2rem; }
        .brand-logo h1 { font-family: 'Playfair Display', serif; font-size: 2rem; letter-spacing: 2px; }
        .form-label { font-size: 0.8rem; font-weight: 600; margin-bottom: 0.4rem; color: #4b5563; }
        .form-control { border-radius: 8px; padding: 0.7rem 1rem; border: 1px solid #d1d5db; font-size: 0.9rem; }
        .btn-primary { background: var(--brand-primary); border: none; padding: 0.8rem; border-radius: 8px; font-weight: 600; width: 100%; margin-top: 1rem; }
        .alert { font-size: 0.85rem; border-radius: 8px; padding: 0.8rem; margin-bottom: 1.5rem; }
        .footer-note { text-align: center; margin-top: 1.5rem; font-size: 0.85rem; color: #6b7280; }
        .footer-note a { color: var(--brand-primary); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>

<div class="auth-card">
    <div class="brand-logo">
        <h1>CHIC LOOK</h1>
        <p class="small text-muted text-uppercase" style="letter-spacing: 3px;">Register Your Account</p>
    </div>

    <!-- Error Messaging -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            ${error}
            <c:if test="${alreadyRegistered}">
                <br><a href="${pageContext.request.contextPath}/user/login" class="alert-link">→ Please click here to login</a>
            </c:if>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/user/register" method="POST">
        <div class="mb-3">
            <label class="form-label" for="name">Name</label>
            <input type="text" class="form-control" id="name" name="name" 
                   value="${name}" required placeholder="Full Name">
        </div>

        <div class="mb-3">
            <label class="form-label" for="username">Username</label>
            <input type="text" class="form-control" id="username" name="username" 
                   value="${username}" required placeholder="Pick a username">
        </div>

        <div class="mb-3">
            <label class="form-label" for="email">Email Address</label>
            <input type="email" class="form-control" id="email" name="email" 
                   value="${email}" required placeholder="email@example.com">
        </div>

        <div class="mb-3">
            <label class="form-label" for="password">Password (Validate Password)</label>
            <input type="password" class="form-control" id="password" name="password" required placeholder="Min. 8 characters">
        </div>

        <div class="mb-4">
            <label class="form-label" for="confirmPassword">Confirm Password</label>
            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
        </div>

        <button type="submit" class="btn btn-primary">Create Account</button>
    </form>

    <div class="footer-note">
        Already have an account? <a href="${pageContext.request.contextPath}/user/login">Log In</a>
    </div>
</div>

</body>
</html>

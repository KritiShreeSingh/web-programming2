<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Success - Chic Look</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root { --brand-primary: #1a1a1a; --white: #ffffff; --success: #10b981; }
        body { font-family: 'Montserrat', sans-serif; background-color: #f9fafb; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        .success-card { background: var(--white); max-width: 450px; width: 100%; padding: 3rem; text-align: center; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.08); }
        .success-icon { font-size: 4rem; color: var(--success); margin-bottom: 2rem; }
        .btn-home { background: var(--brand-primary); color: white; border: none; padding: 0.8rem 2rem; border-radius: 8px; font-weight: 600; text-decoration: none; display: inline-block; margin-top: 2rem; }
    </style>
</head>
<body>

<div class="success-card">
    <div class="success-icon">
        <i class="fas fa-check-circle"></i>
    </div>
    
    <h2 class="mb-3">${successMessage}</h2>
    <p class="text-muted">Welcome, <strong>${user.name}</strong>!</p>
    <p class="text-muted">You are now logged in and can explore our collection.</p>

    <a href="${pageContext.request.contextPath}/" class="btn-home">
        Go to Homepage
    </a>
</div>

</body>
</html>

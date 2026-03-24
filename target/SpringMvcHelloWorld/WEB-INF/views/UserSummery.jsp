<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Account - Chic Look</title>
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
        .brand-tagline { font-size:.65rem; letter-spacing:2px; color:#888; text-transform:uppercase; }

        /* ── Welcome banner ── */
        .welcome-banner {
            background: linear-gradient(135deg, #1a1a1a 0%, #3d3d3d 100%);
            color: #fff;
            padding: 56px 0 44px;
            margin-bottom: 40px;
        }
        .welcome-banner h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.2rem; font-weight: 700;
        }
        .welcome-banner p { color: #ccc; font-size: .9rem; }

        /* ── Avatar initials ── */
        .avatar-circle {
            width: 80px; height: 80px;
            border-radius: 50%;
            background: #fff;
            color: #1a1a1a;
            font-family: 'Playfair Display', serif;
            font-size: 2rem; font-weight: 700;
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,.2);
        }

        /* ── Info card ── */
        .info-card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 4px 24px rgba(0,0,0,.07);
            padding: 28px 32px;
            margin-bottom: 24px;
        }
        .info-card h5 {
            font-family: 'Playfair Display', serif;
            font-size: 1.15rem; font-weight: 700;
            color: #1a1a1a; margin-bottom: 20px;
            border-bottom: 1px solid #f0f0f0; padding-bottom: 12px;
        }
        .info-row {
            display: flex; align-items: flex-start;
            margin-bottom: 14px; font-size: .9rem;
        }
        .info-label {
            min-width: 130px; font-weight: 600;
            color: #888; font-size: .8rem;
            text-transform: uppercase; letter-spacing: .5px; padding-top: 2px;
        }
        .info-value { color: #1a1a1a; }

        /* ── Status badge ── */
        .status-badge {
            display: inline-block;
            background: #e8f5e9; color: #2e7d32;
            border-radius: 20px; padding: 4px 14px;
            font-size: .78rem; font-weight: 600;
        }

        /* ── Quick action cards ── */
        .action-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,.06);
            padding: 24px;
            text-align: center;
            cursor: pointer;
            transition: transform .2s, box-shadow .2s;
            text-decoration: none; color: #1a1a1a;
            display: block;
        }
        .action-card:hover { transform: translateY(-4px); box-shadow: 0 8px 30px rgba(0,0,0,.12); color: #1a1a1a; }
        .action-card .icon { font-size: 1.8rem; margin-bottom: 10px; color: #555; }
        .action-card h6 { font-weight: 700; font-size: .9rem; margin-bottom: 4px; }
        .action-card p { font-size: .78rem; color: #888; margin: 0; }

        /* ── Buttons ── */
        .btn-dark-custom {
            background: #1a1a1a; color: #fff; border: none;
            border-radius: 8px; padding: 10px 28px;
            font-size: .88rem; font-weight: 600;
            transition: background .2s; text-decoration: none; display: inline-block;
        }
        .btn-dark-custom:hover { background: #333; color: #fff; }
        .btn-outline-custom {
            border: 1.5px solid #1a1a1a; color: #1a1a1a;
            border-radius: 8px; padding: 10px 28px;
            font-size: .88rem; font-weight: 600;
            transition: all .2s; text-decoration: none; display: inline-block;
            background: transparent;
        }
        .btn-outline-custom:hover { background: #1a1a1a; color: #fff; }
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
            <span class="text-muted" style="font-size:.85rem;">Hello, <strong>${user.firstName}</strong></span>
            <a href="${pageContext.request.contextPath}/signout" class="btn btn-outline-dark btn-sm px-4">Sign Out</a>
        </div>
    </div>
</nav>

<!-- Welcome Banner -->
<div class="welcome-banner">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-auto">
                <div class="avatar-circle">
                    ${user.firstName.substring(0,1).toUpperCase()}${user.lastName.substring(0,1).toUpperCase()}
                </div>
            </div>
            <div class="col">
                <h1>Welcome, ${user.firstName}!</h1>
                <p class="mb-2">
                    <span class="status-badge">
                        <i class="fas fa-check-circle me-1"></i>Account Active
                    </span>
                </p>
                <p class="mb-0">Member since today &nbsp;·&nbsp; @${user.username}</p>
            </div>
        </div>
    </div>
</div>

<div class="container pb-5">

    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/" class="text-dark">Home</a></li>
            <li class="breadcrumb-item active">My Account</li>
        </ol>
    </nav>

    <div class="row g-4">

        <!-- Profile info -->
        <div class="col-lg-7">
            <div class="info-card">
                <h5><i class="fas fa-user me-2"></i>Profile Information</h5>

                <div class="info-row">
                    <span class="info-label">Full Name</span>
                    <span class="info-value fw-semibold">${user.firstName} ${user.lastName}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Username</span>
                    <span class="info-value">@${user.username}</span>
                </div>
                <div class="info-row">
                    <span class="info-label">Email</span>
                    <span class="info-value">${user.email}</span>
                </div>
                <c:if test="${not empty user.phone}">
                    <div class="info-row">
                        <span class="info-label">Phone</span>
                        <span class="info-value">${user.phone}</span>
                    </div>
                </c:if>
                <div class="info-row">
                    <span class="info-label">Newsletter</span>
                    <span class="info-value">
                        <c:choose>
                            <c:when test="${user.newsletter}">
                                <span class="status-badge">Subscribed</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color:#888;">Not subscribed</span>
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>

                <div class="mt-4 d-flex gap-3 flex-wrap">
                    <a href="${pageContext.request.contextPath}/" class="btn-dark-custom">
                        <i class="fas fa-shopping-bag me-2"></i>Start Shopping
                    </a>
                    <a href="${pageContext.request.contextPath}/signout" class="btn-outline-custom">
                        <i class="fas fa-sign-out-alt me-2"></i>Sign Out
                    </a>
                </div>
            </div>
        </div>

        <!-- Quick actions -->
        <div class="col-lg-5">
            <div class="row g-3">
                <div class="col-6">
                    <a href="${pageContext.request.contextPath}/" class="action-card">
                        <div class="icon"><i class="fas fa-shopping-bag"></i></div>
                        <h6>Shop Now</h6>
                        <p>Browse collection</p>
                    </a>
                </div>
                <div class="col-6">
                    <a href="${pageContext.request.contextPath}/" class="action-card">
                        <div class="icon"><i class="fas fa-tags"></i></div>
                        <h6>My Orders</h6>
                        <p>Track & manage</p>
                    </a>
                </div>
                <div class="col-6">
                    <a href="${pageContext.request.contextPath}/" class="action-card">
                        <div class="icon"><i class="far fa-heart"></i></div>
                        <h6>Wishlist</h6>
                        <p>Saved items</p>
                    </a>
                </div>
                <div class="col-6">
                    <a href="${pageContext.request.contextPath}/signout" class="action-card">
                        <div class="icon"><i class="fas fa-sign-out-alt"></i></div>
                        <h6>Sign Out</h6>
                        <p>See you soon!</p>
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chic Look - Luxury Fashion &amp; Accessories</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- ════════════════════════════════════════════
     MAIN NAVIGATION
     ════════════════════════════════════════════ -->
<nav class="navbar navbar-expand-lg navbar-light bg-white sticky-top shadow-sm">
    <div class="container-fluid px-4">

        <!-- Logo -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/" onclick="showHome()">
            <h1 class="brand-name mb-0">CHIC LOOK</h1>
            <p class="brand-tagline mb-0">Classic, Smart, Colorful</p>
        </a>

        <!-- Mobile Toggle -->
        <button class="navbar-toggler border-0" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarMain">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navigation Links -->
        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav mx-auto mb-2 mb-lg-0">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">New Arrivals</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="showHome()">This Week</a></li>
                        <li><a class="dropdown-item" href="#" onclick="showHome()">This Month</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="#" onclick="showAllProducts()">All New Arrivals</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Bags</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Purse')">Shoulder Bags</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Purse')">Crossbody Bags</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Purse')">Tote Bags</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Purse')">Clutches</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Clothing</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Ladies Wear')">Dresses</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Clothing')">Tops</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Clothing')">Pants</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Shoes</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Women')">Heels</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Women')">Flats</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Women')">Sandals</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">Accessories</a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Accessories')">Sunglasses</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Fragrance')">Perfumes</a></li>
                        <li><a class="dropdown-item" href="#" onclick="filterProducts('Accessories')">Jewelry</a></li>
                    </ul>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#" onclick="showGallery(); return false;">Gallery</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#" onclick="showContact(); return false;">Contact</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-danger fw-bold" href="#">Sale</a>
                </li>
            </ul>

            <!-- ── Right Icons ── -->
            <div class="d-flex align-items-center gap-3">

                <!-- Search -->
                <button class="btn btn-link text-dark p-0" data-bs-toggle="modal" data-bs-target="#searchModal">
                    <i class="fas fa-search"></i>
                </button>

                <!-- ══════════════════════════════════════════
                     ACCOUNT DROPDOWN  — updated for Spring MVC
                     Shows "Sign In / Register" when logged out,
                     shows user name + Sign Out when logged in.
                     ══════════════════════════════════════════ -->
                <div class="dropdown">
                    <button class="btn btn-link text-dark p-0 dropdown-toggle" data-bs-toggle="dropdown">
                        <i class="far fa-user"></i>
                        <c:if test="${not empty sessionScope.loggedInUser}">
                            <span class="ms-1" style="font-size:.78rem;font-weight:600;">
                                ${sessionScope.loggedInUser.name}
                            </span>
                        </c:if>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <c:choose>
                            <%-- ── LOGGED IN ── --%>
                            <c:when test="${not empty sessionScope.loggedInUser}">
                                <li>
                                    <span class="dropdown-item-text text-muted small">
                                        Signed in as <strong>${sessionScope.loggedInUser.username}</strong>
                                    </span>
                                </li>
                                <li><hr class="dropdown-divider"></li>
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/account">
                                        <i class="fas fa-user me-2 text-muted"></i>My Account
                                    </a>
                                </li>
                                <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                                    <li>
                                        <a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard">
                                            <i class="fas fa-tachometer-alt me-2 text-muted"></i>Admin Dashboard
                                        </a>
                                    </li>
                                </c:if>
                                <li>
                                    <a class="dropdown-item" href="#">
                                        <i class="fas fa-shopping-bag me-2 text-muted"></i>My Orders
                                    </a>
                                </li>
                                <li><hr class="dropdown-divider"></li>
                                <li>
                                    <a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">
                                        <i class="fas fa-sign-out-alt me-2"></i>Sign Out
                                    </a>
                                </li>
                            </c:when>

                            <%-- ── LOGGED OUT ── --%>
                            <c:otherwise>
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/signin">
                                        <i class="fas fa-sign-in-alt me-2 text-muted"></i>Sign In
                                    </a>
                                </li>
                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/user/register">
                                        <i class="fas fa-user-plus me-2 text-muted"></i>Register
                                    </a>
                                </li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>

                <!-- Wishlist -->
                <button class="btn btn-link text-dark p-0 position-relative">
                    <i class="far fa-heart"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger"
                          style="font-size:.6rem;">0</span>
                </button>

                <!-- Cart -->
                <a href="${pageContext.request.contextPath}/cart" class="btn btn-link text-dark p-0 position-relative">
                    <i class="fas fa-shopping-bag"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-dark"
                          style="font-size:.6rem;">0</span>
                </a>

                <!-- ── Quick-access Register button (visible when logged out) ── -->
                <c:if test="${empty sessionScope.loggedInUser}">
                    <a href="${pageContext.request.contextPath}/user/register"
                       class="btn btn-dark btn-sm px-3 ms-1 d-none d-lg-inline-block"
                       style="border-radius:6px;font-size:.78rem;letter-spacing:.5px;">
                        Register
                    </a>
                </c:if>
            </div>
        </div>
    </div>
</nav>

<!-- ════════════════════════════════════════════
     SEARCH MODAL
     ════════════════════════════════════════════ -->
<div class="modal fade" id="searchModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg">
            <div class="modal-header border-0">
                <h5 class="modal-title">Search Products</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="input-group input-group-lg">
                    <span class="input-group-text bg-white border-end-0">
                        <i class="fas fa-search text-muted"></i>
                    </span>
                    <input type="text" class="form-control border-start-0 ps-0"
                           placeholder="Search for products, brands..." id="searchInput">
                </div>
                <div class="mt-4">
                    <h6 class="text-muted small mb-3">POPULAR SEARCHES</h6>
                    <div class="d-flex flex-wrap gap-2">
                        <a href="#" class="btn btn-sm btn-outline-secondary" onclick="searchProducts('Leather')">Leather Bags</a>
                        <a href="#" class="btn btn-sm btn-outline-secondary" onclick="searchProducts('Heels')">Designer Heels</a>
                        <a href="#" class="btn btn-sm btn-outline-secondary" onclick="searchProducts('Perfume')">Perfume</a>
                        <a href="#" class="btn btn-sm btn-outline-secondary" onclick="searchProducts('Sunglasses')">Sunglasses</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ════════════════════════════════════════════
     CART OFFCANVAS
     ════════════════════════════════════════════ -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="cartOffcanvas">
    <div class="offcanvas-header border-bottom">
        <h5 class="offcanvas-title">Shopping Bag</h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
    </div>
    <div class="offcanvas-body">
        <div class="text-center py-5">
            <i class="fas fa-shopping-bag fa-3x text-muted mb-3"></i>
            <p class="text-muted">Your bag is empty</p>
            <button class="btn btn-dark" data-bs-dismiss="offcanvas" onclick="showHome()">
                Continue Shopping
            </button>
        </div>
    </div>
</div>

<!-- ════════════════════════════════════════════
     HERO BANNER
     ════════════════════════════════════════════ -->
<div class="hero-banner-constant">
    <img src="${pageContext.request.contextPath}/images/home page.jpg"
         alt="Chic Look Banner" class="w-100">

    <!-- ── Login/Register CTA overlay (shown when logged out) ── -->
    <c:if test="${empty sessionScope.loggedInUser}">
        <div class="hero-cta-overlay"
             style="position:absolute;bottom:40px;right:40px;display:flex;gap:12px;z-index:10;">
            <a href="${pageContext.request.contextPath}/signin"
               class="btn btn-light btn-lg px-4 fw-semibold shadow">
                <i class="fas fa-sign-in-alt me-2"></i>Sign In
            </a>
            <a href="${pageContext.request.contextPath}/user/register"
               class="btn btn-dark btn-lg px-4 fw-semibold shadow">
                <i class="fas fa-user-plus me-2"></i>Register
            </a>
        </div>
    </c:if>

    <!-- ── Welcome ribbon (shown when logged in) ── -->
    <c:if test="${not empty sessionScope.loggedInUser}">
        <div class="hero-cta-overlay"
             style="position:absolute;bottom:40px;right:40px;z-index:10;">
            <div class="bg-dark text-white rounded-3 px-4 py-3 shadow" style="font-size:.9rem;">
                <i class="fas fa-user-circle me-2"></i>
                Welcome back, <strong>${sessionScope.loggedInUser.name}</strong>!
                &nbsp;
                <a href="${pageContext.request.contextPath}/logout"
                   class="text-warning text-decoration-none ms-2" style="font-size:.8rem;">
                    Sign Out
                </a>
            </div>
        </div>
    </c:if>
</div>

<!-- ════════════════════════════════════════════
     HOME PAGE CONTENT
     ════════════════════════════════════════════ -->
<div id="home-content">

    <!-- New Arrivals -->
    <section class="py-5" id="new-arrivals">
        <div class="container">
            <div class="section-header mb-5">
                <div class="d-flex justify-content-between align-items-center flex-wrap">
                    <div>
                        <h2 class="section-title mb-2">New Arrivals This Week</h2>
                        <p class="text-muted mb-0">Fresh picks for you</p>
                    </div>
                    <button class="btn btn-outline-dark" onclick="showAllProducts()">View All</button>
                </div>
            </div>
            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 row-cols-xl-5 g-4"
                 id="products-grid">
                <!-- Products loaded by script.js -->
            </div>
            <nav aria-label="Product pagination" class="mt-5" id="pagination-section">
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                    <p class="text-muted mb-0" id="pagination-info">Showing 1-10 of 40 products</p>
                    <ul class="pagination mb-0" id="pagination-controls"></ul>
                </div>
            </nav>
        </div>
    </section>

    <!-- Featured Collection -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="section-header mb-5 text-center">
                <h2 class="section-title mb-2">Trending Now</h2>
                <p class="text-muted">Handpicked by our stylists</p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="featured-card" onclick="filterProducts('Purse')">
                        <img src="${pageContext.request.contextPath}/images/purse3.jpg"
                             alt="Featured Bags" class="img-fluid">
                        <div class="featured-overlay">
                            <h3>Luxury Bags</h3>
                            <p>From NPR 1,500</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="featured-card" onclick="filterProducts('Fragrance')">
                        <img src="${pageContext.request.contextPath}/images/louis cardin perfume.jpg"
                             alt="Featured Perfumes" class="img-fluid">
                        <div class="featured-overlay">
                            <h3>Signature Scents</h3>
                            <p>From NPR 780</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="featured-card" onclick="filterProducts('Women')">
                        <img src="${pageContext.request.contextPath}/images/heels1.jpg"
                             alt="Featured Heels" class="img-fluid">
                        <div class="featured-overlay">
                            <h3>Designer Heels</h3>
                            <p>From NPR 2,000</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

<!-- ════════════════════════════════════════════
     GALLERY PAGE (client-side toggle)
     ════════════════════════════════════════════ -->
<div id="gallery-content" style="display:none;">
    <div class="container py-5">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="#" onclick="showHome()">Home</a></li>
                <li class="breadcrumb-item active">Gallery</li>
            </ol>
        </nav>
        <div class="section-header mb-5 text-center">
            <h2 class="section-title mb-2">Our Gallery</h2>
            <p class="text-muted">Explore our stunning collection</p>
        </div>
        <div class="d-flex justify-content-center mb-5 flex-wrap gap-2" id="gallery-filters">
            <button class="btn btn-outline-dark active" onclick="filterGallery('all')">All</button>
            <button class="btn btn-outline-dark" onclick="filterGallery('purse')">Purses</button>
            <button class="btn btn-outline-dark" onclick="filterGallery('clothing')">Clothing</button>
            <button class="btn btn-outline-dark" onclick="filterGallery('perfume')">Perfumes</button>
            <button class="btn btn-outline-dark" onclick="filterGallery('glasses')">Glasses</button>
            <button class="btn btn-outline-dark" onclick="filterGallery('heels')">Heels</button>
        </div>
        <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3" id="gallery-grid"></div>
        <div class="text-center mt-5">
            <button class="btn btn-outline-dark px-5" onclick="showHome()">
                <i class="fas fa-arrow-left me-2"></i>Back to Home
            </button>
        </div>
    </div>
</div>

<!-- ════════════════════════════════════════════
     CONTACT PAGE (client-side toggle)
     ════════════════════════════════════════════ -->
<div id="contact-content" style="display:none;">
    <div class="container py-5">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="#" onclick="showHome()">Home</a></li>
                <li class="breadcrumb-item active">Contact Us</li>
            </ol>
        </nav>
        <div class="row g-5">
            <div class="col-lg-5">
                <div class="section-header mb-4">
                    <h2 class="section-title mb-3">Get In Touch</h2>
                    <p class="text-muted">We'd love to hear from you.</p>
                </div>
                <div class="contact-info-card mb-4">
                    <div class="contact-info-item mb-4">
                        <div class="d-flex align-items-start">
                            <div class="contact-icon me-3"><i class="fas fa-map-marker-alt fa-lg"></i></div>
                            <div>
                                <h6 class="fw-bold mb-2">Visit Us</h6>
                                <p class="text-muted mb-0">Anamnagar, Kathmandu<br>Nepal</p>
                            </div>
                        </div>
                    </div>
                    <div class="contact-info-item mb-4">
                        <div class="d-flex align-items-start">
                            <div class="contact-icon me-3"><i class="fas fa-phone-alt fa-lg"></i></div>
                            <div>
                                <h6 class="fw-bold mb-2">Call Us</h6>
                                <p class="text-muted mb-0">+977 9800000000<br>Mon-Sat: 10am – 7pm</p>
                            </div>
                        </div>
                    </div>
                    <div class="contact-info-item mb-4">
                        <div class="d-flex align-items-start">
                            <div class="contact-icon me-3"><i class="fas fa-envelope fa-lg"></i></div>
                            <div>
                                <h6 class="fw-bold mb-2">Email Us</h6>
                                <p class="text-muted mb-0">hello@chiclook.com<br>support@chiclook.com</p>
                            </div>
                        </div>
                    </div>
                    <div class="contact-info-item">
                        <h6 class="fw-bold mb-3">Follow Us</h6>
                        <div class="social-links">
                            <a href="https://instagram.com" target="_blank" class="btn btn-outline-dark btn-sm me-2">
                                <i class="fab fa-instagram"></i> Instagram
                            </a>
                            <a href="https://facebook.com" target="_blank" class="btn btn-outline-dark btn-sm me-2">
                                <i class="fab fa-facebook"></i> Facebook
                            </a>
                            <a href="https://tiktok.com" target="_blank" class="btn btn-outline-dark btn-sm">
                                <i class="fab fa-tiktok"></i> TikTok
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-7">
                <div class="contact-form-wrapper">
                    <h3 class="mb-4">Send Us a Message</h3>
                    <form id="contactForm" onsubmit="submitContactForm(event)">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">First Name *</label>
                                <input type="text" class="form-control" id="firstName" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Last Name *</label>
                                <input type="text" class="form-control" id="lastName" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Email *</label>
                                <input type="email" class="form-control" id="email" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Phone</label>
                                <input type="tel" class="form-control" id="phone">
                            </div>
                            <div class="col-12">
                                <label class="form-label">Subject *</label>
                                <select class="form-select" id="subject" required>
                                    <option value="">Select a subject</option>
                                    <option value="general">General Inquiry</option>
                                    <option value="order">Order Status</option>
                                    <option value="product">Product Question</option>
                                    <option value="return">Returns &amp; Exchanges</option>
                                    <option value="shipping">Shipping Information</option>
                                    <option value="other">Other</option>
                                </select>
                            </div>
                            <div class="col-12">
                                <label class="form-label">Message *</label>
                                <textarea class="form-control" id="message" rows="6" required></textarea>
                            </div>
                            <div class="col-12">
                                <button type="submit" class="btn btn-dark btn-lg w-100">
                                    <i class="fas fa-paper-plane me-2"></i>Send Message
                                </button>
                            </div>
                        </div>
                    </form>
                    <div id="formSuccess" class="alert alert-success mt-4" style="display:none;">
                        <i class="fas fa-check-circle me-2"></i>Thank you! We'll get back to you soon.
                    </div>
                </div>
            </div>
        </div>

        <!-- FAQ -->
        <div class="mt-5 pt-5">
            <div class="text-center mb-5">
                <h3 class="section-title">Frequently Asked Questions</h3>
                <p class="text-muted">Quick answers to common questions</p>
            </div>
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <div class="accordion" id="faqAccordion">
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                                    What are your shipping options?
                                </button>
                            </h2>
                            <div id="faq1" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    Free expedited shipping on all orders within Nepal. Delivery takes 2-3 business days in Kathmandu Valley, 3-5 days elsewhere.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                                    What is your return policy?
                                </button>
                            </h2>
                            <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    Returns accepted within 30 days. Items must be unworn, unwashed, and in original condition with tags attached.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                                    Are all products authentic?
                                </button>
                            </h2>
                            <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    Yes! 100% authenticity guaranteed on all products, with certificate and original packaging.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faq4">
                                    How can I track my order?
                                </button>
                            </h2>
                            <div id="faq4" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    You'll receive a tracking number by email once your order ships. Track it in your account dashboard too.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ════════════════════════════════════════════
     PRODUCT DETAIL (client-side)
     ════════════════════════════════════════════ -->
<div id="product-detail" style="display:none;">
    <div class="container py-5">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="#" onclick="showHome()">Home</a></li>
                <li class="breadcrumb-item"><a href="#" onclick="showHome()">Products</a></li>
                <li class="breadcrumb-item active" id="breadcrumb-product">Product</li>
            </ol>
        </nav>
        <div class="row g-5">
            <div class="col-lg-6">
                <div class="product-image-main mb-3">
                    <img id="detail-image" src="" alt="" class="img-fluid rounded shadow">
                </div>
            </div>
            <div class="col-lg-6">
                <p class="text-muted text-uppercase small mb-2" id="detail-category">Category</p>
                <h1 class="product-title mb-3" id="detail-name">Product Name</h1>
                <div class="product-rating mb-3">
                    <i class="fas fa-star text-warning"></i>
                    <i class="fas fa-star text-warning"></i>
                    <i class="fas fa-star text-warning"></i>
                    <i class="fas fa-star text-warning"></i>
                    <i class="far fa-star text-warning"></i>
                    <span class="text-muted ms-2">(4.0 Reviews)</span>
                </div>
                <h2 class="product-price mb-4" id="detail-price">NPR 0</h2>
                <div class="product-description mb-4">
                    <h5 class="mb-3">Description</h5>
                    <p class="text-muted" id="detail-description"></p>
                </div>
                <div class="mb-4">
                    <label class="form-label fw-bold">Quantity</label>
                    <div class="input-group" style="max-width:150px;">
                        <button class="btn btn-outline-secondary" type="button" onclick="decreaseQty()">
                            <i class="fas fa-minus"></i>
                        </button>
                        <input type="text" class="form-control text-center" id="qty" value="1" readonly>
                        <button class="btn btn-outline-secondary" type="button" onclick="increaseQty()">
                            <i class="fas fa-plus"></i>
                        </button>
                    </div>
                </div>
                <div class="d-grid gap-2 mb-3">
                    <input type="hidden" id="detail-id" value="">
                    <button class="btn btn-dark btn-lg py-3" onclick="addToCart('${pageContext.request.contextPath}')">
                        <i class="fas fa-shopping-bag me-2"></i>Add to Bag
                    </button>
                    <button class="btn btn-outline-dark btn-lg py-3" onclick="addToWishlist()">
                        <i class="far fa-heart me-2"></i>Add to Wishlist
                    </button>
                </div>
                <div class="product-features">
                    <div class="feature-item mb-2">
                        <i class="fas fa-shipping-fast text-muted me-2"></i>
                        <span>Free expedited shipping</span>
                    </div>
                    <div class="feature-item">
                        <i class="fas fa-shield-alt text-muted me-2"></i>
                        <span>100% authentic guarantee</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Image Modal -->
<div class="modal fade" id="imageModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered modal-xl">
        <div class="modal-content bg-dark">
            <div class="modal-header border-0">
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body text-center">
                <img id="modalImage" src="" class="img-fluid" alt="">
                <div class="modal-caption text-white mt-3" id="modalCaption"></div>
            </div>
            <div class="modal-footer border-0 justify-content-between">
                <button class="btn btn-outline-light" onclick="navigateModal(-1)">
                    <i class="fas fa-chevron-left"></i> Previous
                </button>
                <button class="btn btn-outline-light" onclick="navigateModal(1)">
                    Next <i class="fas fa-chevron-right"></i>
                </button>
            </div>
        </div>
    </div>
</div>

<!-- ════════════════════════════════════════════
     FOOTER
     ════════════════════════════════════════════ -->
<footer class="footer bg-dark text-white py-5 mt-5">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-3 col-md-6">
                <h5 class="mb-4">CHIC LOOK</h5>
                <p class="text-muted">Your destination for luxury fashion and authentic designer goods.</p>
                <div class="social-icons mt-4">
                    <a href="https://instagram.com" target="_blank" class="text-white me-3"><i class="fab fa-instagram fa-lg"></i></a>
                    <a href="https://facebook.com" target="_blank" class="text-white me-3"><i class="fab fa-facebook fa-lg"></i></a>
                    <a href="https://tiktok.com" target="_blank" class="text-white me-3"><i class="fab fa-tiktok fa-lg"></i></a>
                    <a href="https://pinterest.com" target="_blank" class="text-white"><i class="fab fa-pinterest fa-lg"></i></a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6">
                <h6 class="mb-4">Shop</h6>
                <ul class="list-unstyled">
                    <li class="mb-2"><a href="#" onclick="showAllProducts()" class="text-muted text-decoration-none">New Arrivals</a></li>
                    <li class="mb-2"><a href="#" onclick="filterProducts('Purse')" class="text-muted text-decoration-none">Bags</a></li>
                    <li class="mb-2"><a href="#" onclick="filterProducts('Ladies Wear')" class="text-muted text-decoration-none">Clothing</a></li>
                    <li class="mb-2"><a href="#" onclick="filterProducts('Women')" class="text-muted text-decoration-none">Shoes</a></li>
                    <li class="mb-2"><a href="#" onclick="filterProducts('Accessories')" class="text-muted text-decoration-none">Accessories</a></li>
                </ul>
            </div>
            <div class="col-lg-2 col-md-6">
                <h6 class="mb-4">Customer Care</h6>
                <ul class="list-unstyled">
                    <li class="mb-2"><a href="#" onclick="showContact()" class="text-muted text-decoration-none">Contact Us</a></li>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">Shipping</a></li>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">Returns</a></li>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">FAQ</a></li>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">Size Guide</a></li>
                </ul>
            </div>
            <div class="col-lg-2 col-md-6">
                <h6 class="mb-4">Account</h6>
                <ul class="list-unstyled">
                    <c:if test="${empty sessionScope.loggedInUser}">
                        <li class="mb-2">
                            <a href="${pageContext.request.contextPath}/signin"
                               class="text-muted text-decoration-none">Sign In</a>
                        </li>
                        <li class="mb-2">
                            <a href="${pageContext.request.contextPath}/user/register"
                               class="text-muted text-decoration-none">Register</a>
                        </li>
                    </c:if>
                    <c:if test="${not empty sessionScope.loggedInUser}">
                        <li class="mb-2">
                            <a href="${pageContext.request.contextPath}/logout"
                               class="text-muted text-decoration-none">Sign Out</a>
                        </li>
                    </c:if>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">Our Story</a></li>
                    <li class="mb-2"><a href="#" class="text-muted text-decoration-none">Sustainability</a></li>
                </ul>
            </div>
            <div class="col-lg-3 col-md-6">
                <h6 class="mb-4">Newsletter</h6>
                <p class="text-muted small">Subscribe to get special offers and updates.</p>
                <div class="input-group mb-3">
                    <input type="email" class="form-control" placeholder="Your email">
                    <button class="btn btn-light" type="button">Subscribe</button>
                </div>
            </div>
        </div>
        <hr class="my-4 bg-secondary">
        <div class="row">
            <div class="col-md-6 text-center text-md-start">
                <p class="text-muted small mb-0">&copy; 2026 Chic Look. All rights reserved.</p>
            </div>
            <div class="col-md-6 text-center text-md-end">
                <a href="#" class="text-muted text-decoration-none small me-3">Privacy Policy</a>
                <a href="#" class="text-muted text-decoration-none small me-3">Terms of Service</a>
                <a href="#" class="text-muted text-decoration-none small">Cookie Policy</a>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<!-- Database Products injected by Spring MVC -->
<script>
    // Injected by ProductController
    var databaseProducts = ${productsJson != null ? productsJson : "[]"};
    var contextPath = "${pageContext.request.contextPath}";
</script>
<!-- Your existing script.js -->
<script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>

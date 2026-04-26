<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Chic Look</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --admin-primary: #1a1a1a;
            --admin-secondary: #2c3e50;
            --admin-accent: #3498db;
            --admin-success: #2ecc71;
            --admin-warning: #f1c40f;
            --admin-danger: #e74c3c;
            --admin-bg: #f4f7f6;
        }

        body { 
            font-family: 'Inter', sans-serif;
            background-color: var(--admin-bg);
            color: #333;
        }

        .dashboard-header { 
            background: var(--admin-primary); 
            color: white; 
            padding: 1.5rem 0; 
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .admin-card { 
            background: #fff; 
            padding: 1.5rem; 
            border-radius: 12px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: none;
            margin-bottom: 2rem;
        }

        .stat-card {
            border-radius: 12px;
            padding: 1.5rem;
            color: white;
            height: 100%;
            transition: transform 0.3s ease;
        }
        .stat-card:hover { transform: translateY(-5px); }
        .bg-gradient-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); }
        .bg-gradient-success { background: linear-gradient(135deg, #2af598 0%, #009efd 100%); }
        .bg-gradient-warning { background: linear-gradient(135deg, #f6d365 0%, #fda085 100%); }
        .bg-gradient-danger { background: linear-gradient(135deg, #ff0844 0%, #ffb199 100%); }

        .table thead th {
            background-color: #f8f9fa;
            border-bottom: 2px solid #dee2e6;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 1px;
            font-weight: 700;
        }

        .product-img-thumb {
            width: 45px;
            height: 45px;
            object-fit: cover;
            border-radius: 8px;
            border: 1px solid #eee;
        }

        .badge-category {
            background-color: #e9ecef;
            color: #495057;
            font-weight: 500;
            padding: 0.5em 0.8em;
        }

        .btn-action {
            width: 32px;
            height: 32px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            margin-left: 5px;
        }

        .footer-version {
            font-size: 0.75rem;
            color: #adb5bd;
            text-align: center;
            padding: 2rem 0;
        }
    </style>
</head>
<body>

<nav class="dashboard-header mb-4">
    <div class="container d-flex justify-content-between align-items-center">
        <div class="d-flex align-items-center">
            <i class="fas fa-gem fa-2x me-3 text-white"></i>
            <div>
                <h4 class="mb-0 fw-bold">CHIC LOOK <span class="badge bg-light text-dark ms-2" style="font-size: 0.6rem;">ADMIN</span></h4>
                <p class="mb-0 small text-light opacity-75">Store Management System</p>
            </div>
        </div>
        <div class="d-flex align-items-center">
            <div class="text-end me-3 d-none d-md-block">
                <p class="mb-0 small opacity-75">Signed in as</p>
                <p class="mb-0 fw-bold">${sessionScope.loggedInUser.name}</p>
            </div>
            <div class="dropdown">
                <button class="btn btn-outline-light rounded-circle p-2" data-bs-toggle="dropdown">
                    <i class="fas fa-user-cog"></i>
                </button>
                <ul class="dropdown-menu dropdown-menu-end shadow border-0">
                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/"><i class="fas fa-external-link-alt me-2"></i>View Store</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout"><i class="fas fa-sign-out-alt me-2"></i>Logout</a></li>
                </ul>
            </div>
        </div>
    </div>
</nav>

<div class="container">
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm" role="alert">
            <i class="fas fa-check-circle me-2"></i> ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Stats Summary -->
    <div class="row g-4 mb-4">
        <div class="col-md-3 col-6">
            <div class="stat-card bg-gradient-primary">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="mb-1 opacity-75 small">Total Products</p>
                        <h3 class="mb-0 fw-bold">${products.size()}</h3>
                    </div>
                    <i class="fas fa-box fa-2x opacity-25"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card bg-gradient-success">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="mb-1 opacity-75 small">Active Orders</p>
                        <h3 class="mb-0 fw-bold">12</h3>
                    </div>
                    <i class="fas fa-shopping-cart fa-2x opacity-25"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card bg-gradient-warning">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="mb-1 opacity-75 small">Total Users</p>
                        <h3 class="mb-0 fw-bold">45</h3>
                    </div>
                    <i class="fas fa-users fa-2x opacity-25"></i>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-6">
            <div class="stat-card bg-gradient-danger">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="mb-1 opacity-75 small">Revenue</p>
                        <h3 class="mb-0 fw-bold">NPR 84k</h3>
                    </div>
                    <i class="fas fa-chart-line fa-2x opacity-25"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Product Management Section -->
    <div class="admin-card">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h5 class="mb-0 fw-bold"><i class="fas fa-table me-2 text-primary"></i> Product Inventory</h5>
            <a href="${pageContext.request.contextPath}/admin/product/add" class="btn btn-dark px-4 rounded-pill shadow-sm">
                <i class="fas fa-plus-circle me-2"></i>Add New Product
            </a>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th class="ps-3">ID</th>
                        <th>Preview</th>
                        <th>Product Details</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th class="text-end pe-3">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${products}" var="product">
                        <tr>
                            <td class="ps-3"><span class="text-muted small">#${product.id}</span></td>
                            <td>
                                <c:choose>
                                    <c:when test="${not empty product.imageUrl}">
                                        <img src="${pageContext.request.contextPath}${product.imageUrl}" 
                                             class="product-img-thumb" 
                                             onerror="this.src='${pageContext.request.contextPath}/images/purse3.jpg'"
                                             alt="${product.name}">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="product-img-thumb bg-light d-flex align-items-center justify-content-center text-muted">
                                            <i class="fas fa-image small"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <div class="fw-bold text-dark">${product.name}</div>
                                <div class="text-primary small fw-medium mb-1">${product.summary}</div>
                                <div class="text-muted small text-truncate" style="max-width: 250px;">${product.description}</div>
                            </td>
                            <td><span class="badge rounded-pill badge-category px-3 shadow-sm">${product.category}</span></td>
                            <td><span class="fw-bold text-dark fs-5">NPR ${product.price}</span></td>
                            <td class="text-end pe-3">
                                <a href="${pageContext.request.contextPath}/admin/product/edit/${product.id}" 
                                   class="btn btn-sm btn-outline-primary btn-action shadow-sm" title="Edit">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <form action="${pageContext.request.contextPath}/admin/product/delete/${product.id}" method="POST" style="display:inline;">
                                    <button type="submit" class="btn btn-sm btn-outline-danger btn-action shadow-sm" 
                                            onclick="return confirm('Are you sure you want to delete this product?');" title="Delete">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty products}">
                        <tr>
                            <td colspan="6" class="text-center py-5">
                                <div class="text-muted">
                                    <i class="fas fa-box-open fa-3x mb-3 opacity-25"></i>
                                    <p>Your store is currently empty.</p>
                                    <a href="${pageContext.request.contextPath}/admin/product/add" class="btn btn-outline-dark btn-sm rounded-pill">Add your first product</a>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div class="footer-version">
    <p class="mb-1">&copy; 2026 Chic Look Dashboard</p>
    <p class="opacity-50">System Version: 2.0.4-LATEST</p>
</div>

<!-- Bootstrap 5 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${empty product.id ? 'Add New Product' : 'Edit Product'} - Chic Look Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .admin-card { background: #fff; padding: 2rem; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
    </style>
</head>
<body>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>${empty product.id ? 'Add New Product' : 'Edit Product'}</h2>
                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-outline-secondary">Back to Dashboard</a>
            </div>

            <div class="admin-card">
                <form action="${pageContext.request.contextPath}/admin/product/${empty product.id ? 'add' : 'edit/' += product.id}" method="POST">
                    
                    <div class="mb-3">
                        <label for="name" class="form-label fw-bold text-secondary">Product Name</label>
                        <input type="text" class="form-control form-control-lg shadow-sm" id="name" name="name" value="${product.name}" placeholder="e.g. Vintage Leather Bag" required>
                    </div>

                    <div class="mb-3">
                        <label for="summary" class="form-label fw-bold text-secondary">Short Summary</label>
                        <input type="text" class="form-control shadow-sm" id="summary" name="summary" value="${product.summary}" placeholder="A brief one-line catchphrase for the product." required>
                    </div>

                    <div class="mb-3">
                        <label for="description" class="form-label fw-bold text-secondary">Full Description</label>
                        <textarea class="form-control shadow-sm" id="description" name="description" rows="4" placeholder="Detailed description of the product features, materials, etc.">${product.description}</textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="price" class="form-label fw-bold text-secondary">Price (NPR)</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light">NPR</span>
                                <input type="number" step="0.01" class="form-control shadow-sm" id="price" name="price" value="${product.price}" required>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="category" class="form-label fw-bold text-secondary">Category</label>
                            <select class="form-select shadow-sm" id="category" name="category" required>
                                <option value="Bags" ${product.category == 'Bags' ? 'selected' : ''}>Bags & Purses</option>
                                <option value="Clothing" ${product.category == 'Clothing' ? 'selected' : ''}>Clothing</option>
                                <option value="Shoes" ${product.category == 'Shoes' ? 'selected' : ''}>Shoes & Heels</option>
                                <option value="Accessories" ${product.category == 'Accessories' ? 'selected' : ''}>Accessories & Glasses</option>
                                <option value="Fragrance" ${product.category == 'Fragrance' ? 'selected' : ''}>Fragrance</option>
                            </select>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="imageUrl" class="form-label fw-bold text-secondary">Image URL</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light"><i class="fas fa-image"></i></span>
                            <input type="text" class="form-control shadow-sm" id="imageUrl" name="imageUrl" value="${product.imageUrl}" placeholder="/resources/images/your-image.jpg">
                        </div>
                        <div class="form-text mt-2 small text-muted">
                            <i class="fas fa-info-circle me-1"></i> Example: <code>/resources/images/purse3.jpg</code>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-dark btn-lg w-100 py-3 rounded-3 shadow">
                        <i class="fas fa-save me-2"></i> ${empty product.id ? 'Add Product' : 'Update Product'}
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Shopping Cart - Chic Look</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .cart-header { padding: 2rem 0; background: #fff; margin-bottom: 2rem; border-bottom: 1px solid #eee; }
        .cart-card { background: #fff; padding: 1.5rem; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); margin-bottom: 1rem; }
        .product-img { width: 80px; height: 80px; object-fit: cover; border-radius: 8px; }
    </style>
</head>
<body>

<div class="cart-header">
    <div class="container d-flex justify-content-between align-items-center">
        <h1 class="mb-0">Shopping Cart</h1>
        <a href="${pageContext.request.contextPath}/" class="btn btn-outline-dark">Continue Shopping</a>
    </div>
</div>

<div class="container pb-5">
    <div class="row">
        <div class="col-lg-8">
            <c:choose>
                <c:when test="${empty cartItems}">
                    <div class="cart-card text-center py-5">
                        <i class="fas fa-shopping-bag fa-4x text-muted mb-3"></i>
                        <h4>Your cart is empty</h4>
                        <p class="text-muted mb-4">Looks like you haven't added anything to your cart yet.</p>
                        <a href="${pageContext.request.contextPath}/" class="btn btn-dark">Start Shopping</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="cart-card">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0">
                                <thead>
                                    <tr>
                                        <th>Product</th>
                                        <th>Price</th>
                                        <th>Quantity</th>
                                        <th>Total</th>
                                        <th></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${cartItems}" var="item">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <c:if test="${not empty item.product.imageUrl}">
                                                        <img src="${pageContext.request.contextPath}${item.product.imageUrl}" class="product-img me-3" alt="${item.product.name}">
                                                    </c:if>
                                                    <c:if test="${empty item.product.imageUrl}">
                                                        <div class="product-img bg-light me-3 d-flex align-items-center justify-content-center">
                                                            <i class="fas fa-image text-muted"></i>
                                                        </div>
                                                    </c:if>
                                                    <div>
                                                        <h6 class="mb-0">${item.product.name}</h6>
                                                        <small class="text-muted">${item.product.category}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>NPR ${item.product.price}</td>
                                            <td>
                                                <span class="badge bg-secondary px-3 py-2 fs-6">${item.quantity}</span>
                                            </td>
                                            <td class="fw-bold">NPR ${item.product.price * item.quantity}</td>
                                            <td class="text-end">
                                                <form action="${pageContext.request.contextPath}/cart/remove" method="POST">
                                                    <input type="hidden" name="cartItemId" value="${item.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger" title="Remove Item">
                                                        <i class="fas fa-times"></i>
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="col-lg-4">
            <div class="cart-card bg-dark text-white sticky-top" style="top: 2rem;">
                <h4 class="mb-4 border-bottom border-secondary pb-3">Order Summary</h4>
                
                <div class="d-flex justify-content-between mb-2">
                    <span>Subtotal</span>
                    <span>NPR ${totalPrice}</span>
                </div>
                <div class="d-flex justify-content-between mb-3 border-bottom border-secondary pb-3">
                    <span>Shipping</span>
                    <span class="text-success">Free</span>
                </div>
                
                <div class="d-flex justify-content-between mb-4">
                    <span class="fs-5 fw-bold">Total</span>
                    <span class="fs-5 fw-bold">NPR ${totalPrice}</span>
                </div>
                
                <button class="btn btn-light w-100 py-3 fw-bold" ${empty cartItems ? 'disabled' : ''}>
                    Proceed to Checkout
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

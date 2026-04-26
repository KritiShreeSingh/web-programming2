// Product Data loaded from Spring MVC
const products = typeof databaseProducts !== 'undefined' && databaseProducts.length > 0 
    ? databaseProducts 
    : [];

// Pagination & Filter Variables
let currentPage = 1;
const itemsPerPage = 10;
let filteredProducts = [...products];
let currentModalIndex = 0;
let filteredGalleryItems = [];

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    loadProducts();
    updatePagination();
});

// Load Products
function loadProducts() {
    const startIndex = (currentPage - 1) * itemsPerPage;
    const endIndex = startIndex + itemsPerPage;
    const pageProducts = filteredProducts.slice(startIndex, endIndex);
    
    const productsGrid = document.getElementById('products-grid');
    productsGrid.innerHTML = '';
    
    pageProducts.forEach((product, index) => {
        const productCard = `
            <div class="col">
                <div class="product-card">
                    ${index < 3 ? '<span class="trending-badge">Trending</span>' : ''}
                    <div class="product-image-wrapper" onclick="showProduct('${product.id}')">
                        <img src="${contextPath}${product.imageUrl || '/images/purse3.jpg'}" 
                             onerror="this.src='${contextPath}/resources/images/purse3.jpg'"
                             alt="${product.name}">
                    </div>
                    <div class="quick-view">
                        <button class="btn btn-sm btn-dark w-100 mb-2" onclick="showProduct('${product.id}')">
                            <i class="fas fa-eye me-1"></i> Details
                        </button>
                        <button class="btn btn-sm btn-outline-dark w-100" onclick="addDirectlyToCart('${product.id}', '${product.name.replace(/'/g, "\\'")}')">
                            <i class="fas fa-cart-plus me-1"></i> Add to Bag
                        </button>
                    </div>
                    <div class="product-info">
                        <div class="product-brand">${product.category}</div>
                        <div class="product-name">${product.name}</div>
                        <div class="product-summary text-muted small mb-2">${product.summary || ''}</div>
                        <div class="product-price">NPR ${product.price.toLocaleString()}</div>
                    </div>
                </div>
            </div>
        `;
        productsGrid.innerHTML += productCard;
    });
    
    // Update pagination info
    const start = filteredProducts.length === 0 ? 0 : startIndex + 1;
    const end = Math.min(endIndex, filteredProducts.length);
    document.getElementById('pagination-info').textContent = 
        `Showing ${start}-${end} of ${filteredProducts.length} products`;
    
    // Scroll to products section
    if (currentPage > 1) {
        document.getElementById('new-arrivals').scrollIntoView({ behavior: 'smooth' });
    }
}

// Update Pagination Controls
function updatePagination() {
    const totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
    const paginationControls = document.getElementById('pagination-controls');
    paginationControls.innerHTML = '';
    
    if (totalPages <= 1) return;
    
    // First button
    paginationControls.innerHTML += `
        <li class="page-item ${currentPage === 1 ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="goToPage(1); return false;">
                <i class="fas fa-angle-double-left"></i>
            </a>
        </li>
    `;
    
    // Previous button
    paginationControls.innerHTML += `
        <li class="page-item ${currentPage === 1 ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="goToPage(${currentPage - 1}); return false;">
                <i class="fas fa-angle-left"></i>
            </a>
        </li>
    `;
    
    // Page numbers
    let startPage = Math.max(1, currentPage - 1);
    let endPage = Math.min(totalPages, currentPage + 1);
    
    if (currentPage === 1) {
        endPage = Math.min(3, totalPages);
    } else if (currentPage === totalPages) {
        startPage = Math.max(1, totalPages - 2);
    }
    
    for (let i = startPage; i <= endPage; i++) {
        paginationControls.innerHTML += `
            <li class="page-item ${i === currentPage ? 'active' : ''}">
                <a class="page-link" href="#" onclick="goToPage(${i}); return false;">${i}</a>
            </li>
        `;
    }
    
    // Next button
    paginationControls.innerHTML += `
        <li class="page-item ${currentPage === totalPages ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="goToPage(${currentPage + 1}); return false;">
                <i class="fas fa-angle-right"></i>
            </a>
        </li>
    `;
    
    // Last button
    paginationControls.innerHTML += `
        <li class="page-item ${currentPage === totalPages ? 'disabled' : ''}">
            <a class="page-link" href="#" onclick="goToPage(${totalPages}); return false;">
                <i class="fas fa-angle-double-right"></i>
            </a>
        </li>
    `;
}

// Navigate to Page
function goToPage(page) {
    const totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
    if (page < 1 || page > totalPages || page === currentPage) return;
    
    currentPage = page;
    loadProducts();
    updatePagination();
}

// Show All Products
function showAllProducts() {
    filteredProducts = [...products];
    currentPage = 1;
    showHome();
    loadProducts();
    updatePagination();
    document.getElementById('new-arrivals').scrollIntoView({ behavior: 'smooth' });
}

// Filter Products by Category
function filterProducts(category) {
    filteredProducts = products.filter(p => p.category === category);
    currentPage = 1;
    showHome();
    loadProducts();
    updatePagination();
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Search Products
function searchProducts(query) {
    const searchModal = bootstrap.Modal.getInstance(document.getElementById('searchModal'));
    if (searchModal) searchModal.hide();
    
    filteredProducts = products.filter(p => 
        p.name.toLowerCase().includes(query.toLowerCase()) ||
        p.category.toLowerCase().includes(query.toLowerCase()) ||
        p.description.toLowerCase().includes(query.toLowerCase())
    );
    currentPage = 1;
    showHome();
    loadProducts();
    updatePagination();
}

// Show Product Detail
function showProduct(productId) {
    const product = products.find(p => p.id == productId);
    if (!product) return;
    
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'block';
    document.getElementById('contact-content').style.display = 'none';
    if(document.getElementById('signin-content')) document.getElementById('signin-content').style.display = 'none';
    if(document.getElementById('register-content')) document.getElementById('register-content').style.display = 'none';
    if(document.getElementById('account-content')) document.getElementById('account-content').style.display = 'none';
    
    document.getElementById('detail-image').src = contextPath + (product.imageUrl || '/images/purse3.jpg');
    document.getElementById('detail-name').textContent = product.name;
    document.getElementById('detail-category').textContent = product.category;
    document.getElementById('detail-price').textContent = `NPR ${product.price.toLocaleString()}`;
    document.getElementById('detail-description').innerHTML = `<strong>${product.summary || ''}</strong><br><br>${product.description}`;
    document.getElementById('breadcrumb-product').textContent = product.name;
    document.getElementById('qty').value = 1;
    document.getElementById('detail-id').value = product.id;
    
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Show Home Page
function showHome() {
    document.getElementById('home-content').style.display = 'block';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'none';
    document.getElementById('signin-content').style.display = 'none';
    document.getElementById('register-content').style.display = 'none';
    document.getElementById('account-content').style.display = 'none';
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Show Gallery Page
function showGallery() {
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'block';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'none';
    document.getElementById('signin-content').style.display = 'none';
    document.getElementById('register-content').style.display = 'none';
    document.getElementById('account-content').style.display = 'none';
    
    loadGallery('all');
    window.scrollTo({ top: 0, behavior: 'smooth' });
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Show Contact Page
function showContact() {
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'block';
    document.getElementById('signin-content').style.display = 'none';
    document.getElementById('register-content').style.display = 'none';
    document.getElementById('account-content').style.display = 'none';
    
    window.scrollTo({ top: 0, behavior: 'smooth' });
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Show Sign In Page
function showSignIn() {
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'none';
    document.getElementById('signin-content').style.display = 'block';
    document.getElementById('register-content').style.display = 'none';
    document.getElementById('account-content').style.display = 'none';
    
    window.scrollTo({ top: 0, behavior: 'smooth' });
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Show Register Page
function showRegister() {
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'none';
    document.getElementById('signin-content').style.display = 'none';
    document.getElementById('register-content').style.display = 'block';
    document.getElementById('account-content').style.display = 'none';
    
    window.scrollTo({ top: 0, behavior: 'smooth' });
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Show Account Page
function showAccount() {
    document.getElementById('home-content').style.display = 'none';
    document.getElementById('gallery-content').style.display = 'none';
    document.getElementById('product-detail').style.display = 'none';
    document.getElementById('contact-content').style.display = 'none';
    document.getElementById('signin-content').style.display = 'none';
    document.getElementById('register-content').style.display = 'none';
    document.getElementById('account-content').style.display = 'block';
    
    showAccountSection('profile');
    window.scrollTo({ top: 0, behavior: 'smooth' });
    
    // Close mobile menu
    const navbarCollapse = document.getElementById('navbarMain');
    const bsCollapse = bootstrap.Collapse.getInstance(navbarCollapse);
    if (bsCollapse) {
        bsCollapse.hide();
    }
}

// Show Orders (direct to orders section in account)
function showOrders() {
    showAccount();
    setTimeout(() => showAccountSection('orders'), 100);
}

// Submit Sign In Form
function submitSignIn(event) {
    event.preventDefault();
    
    const email = document.getElementById('signinEmail').value;
    const password = document.getElementById('signinPassword').value;
    const remember = document.getElementById('rememberMe').checked;
    
    // In a real application, you would authenticate with a server
    console.log({ email, password, remember });
    
    // Store user session (simplified)
    localStorage.setItem('userLoggedIn', 'true');
    localStorage.setItem('userEmail', email);
    
    // Show success message
    document.getElementById('signinSuccess').style.display = 'block';
    
    // Redirect to account page after 1.5 seconds
    setTimeout(() => {
        showAccount();
        updateUserDisplay();
    }, 1500);
}

// Submit Register Form
function submitRegister(event) {
    event.preventDefault();
    
    const firstName = document.getElementById('regFirstName').value;
    const lastName = document.getElementById('regLastName').value;
    const email = document.getElementById('regEmail').value;
    const phone = document.getElementById('regPhone').value;
    const password = document.getElementById('regPassword').value;
    const confirmPassword = document.getElementById('regConfirmPassword').value;
    const newsletter = document.getElementById('regNewsletter').checked;
    
    // Validate passwords match
    if (password !== confirmPassword) {
        alert('Passwords do not match!');
        return;
    }
    
    // In a real application, you would send this to a server
    console.log({ firstName, lastName, email, phone, password, newsletter });
    
    // Store user session (simplified)
    localStorage.setItem('userLoggedIn', 'true');
    localStorage.setItem('userEmail', email);
    localStorage.setItem('userName', `${firstName} ${lastName}`);
    
    // Show success message
    document.getElementById('registerSuccess').style.display = 'block';
    
    // Redirect to account page after 1.5 seconds
    setTimeout(() => {
        showAccount();
        updateUserDisplay();
    }, 1500);
}

// Update User Display
function updateUserDisplay() {
    const email = localStorage.getItem('userEmail') || 'guest@example.com';
    const name = localStorage.getItem('userName') || 'Guest User';
    
    document.getElementById('accountUserEmail').textContent = email;
    document.getElementById('accountUserName').textContent = name;
    
    // Update profile form
    const names = name.split(' ');
    if (names.length >= 2) {
        document.getElementById('profileFirstName').value = names[0];
        document.getElementById('profileLastName').value = names.slice(1).join(' ');
    }
    document.getElementById('profileEmail').value = email;
}

// Show Account Section
function showAccountSection(section) {
    // Hide all sections
    document.querySelectorAll('.account-section').forEach(el => {
        el.style.display = 'none';
    });
    
    // Remove active class from menu items
    document.querySelectorAll('.account-menu li').forEach(el => {
        el.classList.remove('active');
    });
    
    // Show selected section
    document.getElementById(`${section}-section`).style.display = 'block';
    
    // Add active class to corresponding menu item
    const menuItems = document.querySelectorAll('.account-menu li');
    const sectionMap = {
        'profile': 0,
        'orders': 1,
        'addresses': 2,
        'wishlist': 3,
        'settings': 4
    };
    
    if (menuItems[sectionMap[section]]) {
        menuItems[sectionMap[section]].classList.add('active');
    }
}

// Update Profile
function updateProfile(event) {
    event.preventDefault();
    
    const firstName = document.getElementById('profileFirstName').value;
    const lastName = document.getElementById('profileLastName').value;
    const email = document.getElementById('profileEmail').value;
    const phone = document.getElementById('profilePhone').value;
    
    // In a real application, you would send this to a server
    console.log({ firstName, lastName, email, phone });
    
    // Update local storage
    localStorage.setItem('userName', `${firstName} ${lastName}`);
    localStorage.setItem('userEmail', email);
    
    updateUserDisplay();
    
    alert('Profile updated successfully!');
}

// Change Password
function changePassword(event) {
    event.preventDefault();
    
    // In a real application, you would validate and send this to a server
    alert('Password changed successfully!');
    event.target.reset();
}

// Sign Out
function signOut() {
    if (confirm('Are you sure you want to sign out?')) {
        localStorage.removeItem('userLoggedIn');
        localStorage.removeItem('userEmail');
        localStorage.removeItem('userName');
        
        alert('Signed out successfully!');
        showHome();
    }
}

// Submit Contact Form
function submitContactForm(event) {
    event.preventDefault();
    
    // Get form values
    const firstName = document.getElementById('firstName').value;
    const lastName = document.getElementById('lastName').value;
    const email = document.getElementById('email').value;
    const phone = document.getElementById('phone').value;
    const subject = document.getElementById('subject').value;
    const message = document.getElementById('message').value;
    const newsletter = document.getElementById('newsletter').checked;
    
    // In a real application, you would send this data to a server
    console.log({
        firstName,
        lastName,
        email,
        phone,
        subject,
        message,
        newsletter
    });
    
    // Show success message
    document.getElementById('formSuccess').style.display = 'block';
    
    // Reset form
    document.getElementById('contactForm').reset();
    
    // Hide success message after 5 seconds
    setTimeout(() => {
        document.getElementById('formSuccess').style.display = 'none';
    }, 5000);
    
    // Scroll to success message
    document.getElementById('formSuccess').scrollIntoView({ behavior: 'smooth', block: 'center' });
}

// Load Gallery
function loadGallery(filter) {
    const galleryGrid = document.getElementById('gallery-grid');
    galleryGrid.innerHTML = '';
    
    // Update active filter button
    document.querySelectorAll('#gallery-filters .btn').forEach(btn => {
        btn.classList.remove('active');
    });
    event.target.classList.add('active');
    
    // Filter products
    filteredGalleryItems = products.filter(product => {
        if (filter === 'all') return true;
        if (filter === 'purse') return product.category === 'Purse';
        if (filter === 'clothing') return product.category === 'Ladies Wear' || product.category === 'Clothing' || product.category === 'Elegant for Anytime';
        if (filter === 'perfume') return product.category === 'Fragrance';
        if (filter === 'glasses') return product.category === 'Accessories' && product.name.toLowerCase().includes('glass');
        if (filter === 'heels') return product.category === 'Women';
        return false;
    });
    
    filteredGalleryItems.forEach((product, index) => {
        const galleryItem = `
            <div class="col">
                <div class="gallery-item" onclick="openModal(${index})">
                    <img src="${contextPath}${product.imageUrl || '/images/purse3.jpg'}" alt="${product.name}">
                    <div class="gallery-item-overlay">
                        <div class="gallery-item-name">${product.name}</div>
                        <div class="gallery-item-category">${product.category}</div>
                    </div>
                </div>
            </div>
        `;
        galleryGrid.innerHTML += galleryItem;
    });
}

// Filter Gallery
function filterGallery(category) {
    loadGallery(category);
}

// Open Image Modal
function openModal(index) {
    currentModalIndex = index;
    const product = filteredGalleryItems[index];
    
    const modal = new bootstrap.Modal(document.getElementById('imageModal'));
    document.getElementById('modalImage').src = contextPath + (product.imageUrl || '/images/purse3.jpg');
    document.getElementById('modalCaption').innerHTML = 
        `<strong>${product.name}</strong><br>${product.category} - NPR ${product.price.toLocaleString()}`;
    
    modal.show();
}

// Navigate Modal
function navigateModal(direction) {
    currentModalIndex += direction;
    
    if (currentModalIndex < 0) {
        currentModalIndex = filteredGalleryItems.length - 1;
    } else if (currentModalIndex >= filteredGalleryItems.length) {
        currentModalIndex = 0;
    }
    
    const product = filteredGalleryItems[currentModalIndex];
    document.getElementById('modalImage').src = contextPath + (product.imageUrl || '/images/purse3.jpg');
    document.getElementById('modalCaption').innerHTML = 
        `<strong>${product.name}</strong><br>${product.category} - NPR ${product.price.toLocaleString()}`;
}

// Quantity Controls
function increaseQty() {
    const qtyInput = document.getElementById('qty');
    qtyInput.value = parseInt(qtyInput.value) + 1;
}

function decreaseQty() {
    const qtyInput = document.getElementById('qty');
    if (parseInt(qtyInput.value) > 1) {
        qtyInput.value = parseInt(qtyInput.value) - 1;
    }
}

// Add to Cart (Submits to backend)
function addToCart(contextPath) {
    const productId = document.getElementById('detail-id').value;
    const qty = document.getElementById('qty').value;
    
    // Check if user is logged in (simplified check based on token or session info)
    // The server will redirect to /signin if not authenticated anyway.
    
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = (contextPath ? contextPath : '') + '/cart/add';
    
    const idInput = document.createElement('input');
    idInput.type = 'hidden';
    idInput.name = 'productId';
    idInput.value = productId;
    
    const qtyInput = document.createElement('input');
    qtyInput.type = 'hidden';
    qtyInput.name = 'quantity';
    qtyInput.value = qty;
    
    form.appendChild(idInput);
    form.appendChild(qtyInput);
    document.body.appendChild(form);
    form.submit();
}

// Add Directly to Cart from grid
function addDirectlyToCart(productId, productName) {
    // Optional: Show a quick toast instead of immediate redirect if you want to stay on page
    // For now, we will proceed with the form submission as per current architecture
    
    showToast(`Adding ${productName || 'product'} to bag...`);
    
    setTimeout(() => {
        const form = document.createElement('form');
        form.method = 'POST';
        form.action = contextPath + '/cart/add';
        
        const idInput = document.createElement('input');
        idInput.type = 'hidden';
        idInput.name = 'productId';
        idInput.value = productId;
        
        const qtyInput = document.createElement('input');
        qtyInput.type = 'hidden';
        qtyInput.name = 'quantity';
        qtyInput.value = 1;
        
        form.appendChild(idInput);
        form.appendChild(qtyInput);
        document.body.appendChild(form);
        form.submit();
    }, 800);
}

// Toast Notification Helper
function showToast(message) {
    let toastContainer = document.getElementById('toast-container');
    if (!toastContainer) {
        toastContainer = document.createElement('div');
        toastContainer.id = 'toast-container';
        toastContainer.className = 'toast-container position-fixed bottom-0 end-0 p-3';
        toastContainer.style.zIndex = '9999';
        document.body.appendChild(toastContainer);
    }
    
    const toastId = 'toast-' + Date.now();
    const toastHtml = `
        <div id="${toastId}" class="toast align-items-center text-white bg-dark border-0 shadow-lg" role="alert" aria-live="assertive" aria-atomic="true">
            <div class="d-flex">
                <div class="toast-body">
                    <i class="fas fa-shopping-bag me-2 text-warning"></i> ${message}
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
            </div>
        </div>
    `;
    
    toastContainer.innerHTML += toastHtml;
    const toastElement = document.getElementById(toastId);
    const bsToast = new bootstrap.Toast(toastElement, { delay: 3000 });
    bsToast.show();
    
    toastElement.addEventListener('hidden.bs.toast', () => {
        toastElement.remove();
    });
}

// Add to Wishlist
function addToWishlist() {
    const productName = document.getElementById('detail-name').textContent;
    
    // Show success message
    alert(`Added ${productName} to your wishlist!`);
    
    // Update wishlist badge (in a real app, this would update actual wishlist)
    const wishlistBadge = document.querySelector('.fa-heart + .badge');
    if (wishlistBadge) {
        const currentCount = parseInt(wishlistBadge.textContent) || 0;
        wishlistBadge.textContent = currentCount + 1;
    }
}

// Keyboard Navigation for Modal
document.addEventListener('keydown', function(e) {
    const modal = document.getElementById('imageModal');
    const bsModal = bootstrap.Modal.getInstance(modal);
    
    if (bsModal && bsModal._isShown) {
        if (e.key === 'ArrowLeft') {
            navigateModal(-1);
        } else if (e.key === 'ArrowRight') {
            navigateModal(1);
        }
    }
});

// Search on Enter key
document.addEventListener('DOMContentLoaded', function() {
    const searchInput = document.getElementById('searchInput');
    if (searchInput) {
        searchInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                searchProducts(this.value);
            }
        });
    }
});

// Smooth scroll for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        const href = this.getAttribute('href');
        if (href !== '#' && href.length > 1) {
            const target = document.querySelector(href);
            if (target) {
                e.preventDefault();
                target.scrollIntoView({ behavior: 'smooth' });
            }
        }
    });
});

// Toggle password visibility
function togglePassword(inputId) {
    const input = document.getElementById(inputId);
    const eyeIcon = document.getElementById('eye-' + inputId);
    
    if (input.type === 'password') {
        input.type = 'text';
        eyeIcon.classList.remove('fa-eye');
        eyeIcon.classList.add('fa-eye-slash');
    } else {
        input.type = 'password';
        eyeIcon.classList.remove('fa-eye-slash');
        eyeIcon.classList.add('fa-eye');
    }
}

// Enhanced registration validation
document.getElementById('regConfirmPassword')?.addEventListener('input', function() {
    const password = document.getElementById('regPassword').value;
    if (this.value !== password) {
        this.setCustomValidity('Passwords do not match');
    } else {
        this.setCustomValidity('');
    }
});

// Update submitRegister function
function submitRegister(event) {
    event.preventDefault();
    
    const form = document.getElementById('registerForm');
    
    if (!form.checkValidity()) {
        event.stopPropagation();
        form.classList.add('was-validated');
        return;
    }
    
    const firstName = document.getElementById('regFirstName').value;
    const lastName = document.getElementById('regLastName').value;
    const email = document.getElementById('regEmail').value;
    const phone = document.getElementById('regPhone').value;
    const password = document.getElementById('regPassword').value;
    const confirmPassword = document.getElementById('regConfirmPassword').value;
    const newsletter = document.getElementById('regNewsletter').checked;
    
    if (password !== confirmPassword) {
        document.getElementById('registerErrorMsg').textContent = 'Passwords do not match!';
        document.getElementById('registerError').style.display = 'block';
        return;
    }
    
    // Check if email already exists
    const existingUsers = JSON.parse(localStorage.getItem('chiclook_users') || '[]');
    if (existingUsers.find(u => u.email === email)) {
        document.getElementById('registerErrorMsg').textContent = 'An account with this email already exists.';
        document.getElementById('registerError').style.display = 'block';
        return;
    }
    
    // Create user
    const newUser = {
        id: 'user_' + Date.now(),
        firstName,
        lastName,
        email,
        phone,
        newsletter,
        createdAt: new Date().toISOString()
    };
    
    existingUsers.push(newUser);
    localStorage.setItem('chiclook_users', JSON.stringify(existingUsers));
    localStorage.setItem('userLoggedIn', 'true');
    localStorage.setItem('userEmail', email);
    localStorage.setItem('userName', `${firstName} ${lastName}`);
    
    document.getElementById('registerError').style.display = 'none';
    document.getElementById('registerSuccess').style.display = 'block';
    form.reset();
    form.classList.remove('was-validated');
    
    setTimeout(() => {
        showAccount();
        updateUserDisplay();
    }, 1500);
}
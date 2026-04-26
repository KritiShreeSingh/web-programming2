package com.example.service;

import com.example.model.Product;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AdminService {

    private final ProductService productService;

    public AdminService(ProductService productService) {
        this.productService = productService;
    }

    public Product addProduct(Product product) {
        return productService.addProduct(product);
    }

    public Product updateProduct(Long id, Product product) {
        return productService.updateProduct(id, product);
    }

    public boolean deleteProduct(Long id) {
        return productService.deleteProduct(id);
    }

    public List<Product> getAllProducts() {
        return productService.getAllProducts();
    }
    
    public Product getProductById(Long id) {
        return productService.getProductById(id);
    }
}

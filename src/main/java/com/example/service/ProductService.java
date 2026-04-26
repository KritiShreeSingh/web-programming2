package com.example.service;

import com.example.dao.ProductDAO;
import com.example.dto.ProductDTO;
import com.example.model.Product;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class ProductService {

    private final ProductDAO productDAO;

    public ProductService(ProductDAO productDAO) {
        this.productDAO = productDAO;
    }

    public Product addProduct(Product product) {
        ProductDTO dto = new ProductDTO(product.getName(), product.getDescription(), product.getSummary(), product.getPrice(), product.getImageUrl(), product.getCategory());
        ProductDTO saved = productDAO.save(dto);
        return toProduct(saved);
    }

    public List<Product> getAllProducts() {
        List<ProductDTO> dtos = productDAO.findAll();
        List<Product> products = new ArrayList<>();
        for (ProductDTO dto : dtos) {
            products.add(toProduct(dto));
        }
        return products;
    }

    public Product getProductById(Long id) {
        ProductDTO dto = productDAO.findById(id);
        return dto != null ? toProduct(dto) : null;
    }

    public List<Product> getProductsByCategory(String category) {
        List<ProductDTO> dtos = productDAO.findByCategory(category);
        List<Product> products = new ArrayList<>();
        for (ProductDTO dto : dtos) {
            products.add(toProduct(dto));
        }
        return products;
    }

    public Product updateProduct(Long id, Product updatedProduct) {
        ProductDTO dto = new ProductDTO(updatedProduct.getName(), updatedProduct.getDescription(), updatedProduct.getSummary(), updatedProduct.getPrice(), updatedProduct.getImageUrl(), updatedProduct.getCategory());
        ProductDTO updated = productDAO.update(id, dto);
        return updated != null ? toProduct(updated) : null;
    }

    public boolean deleteProduct(Long id) {
        return productDAO.delete(id);
    }

    private Product toProduct(ProductDTO dto) {
        Product p = new Product(dto.getName(), dto.getDescription(), dto.getSummary(), dto.getPrice(), dto.getImageUrl(), dto.getCategory());
        p.setId(dto.getId());
        return p;
    }
}

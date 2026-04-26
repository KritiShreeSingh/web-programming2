package com.example.dao;

import com.example.dto.ProductDTO;
import java.util.List;

public interface ProductDAO {
    ProductDTO save(ProductDTO product);
    List<ProductDTO> findAll();
    ProductDTO findById(Long id);
    List<ProductDTO> findByCategory(String category);
    ProductDTO update(Long id, ProductDTO product);
    boolean delete(Long id);
}

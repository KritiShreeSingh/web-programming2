package com.example.dao;

import com.example.dto.CartDTO;
import java.util.List;

public interface CartDAO {
    CartDTO save(CartDTO cartItem);
    List<CartDTO> findByUserId(Long userId);
    CartDTO findByUserIdAndProductId(Long userId, Long productId);
    CartDTO update(Long id, CartDTO cartItem);
    boolean delete(Long id);
    boolean clearCartByUserId(Long userId);
}

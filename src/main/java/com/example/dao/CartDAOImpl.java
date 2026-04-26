package com.example.dao;

import com.example.dto.CartDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

@Repository
public class CartDAOImpl implements CartDAO {

    private static final Logger logger = LoggerFactory.getLogger(CartDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<CartDTO> rowMapper = (rs, rowNum) -> new CartDTO(
            rs.getLong("id"),
            rs.getLong("user_id"),
            rs.getLong("product_id"),
            rs.getInt("quantity")
    );

    public CartDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        try {
            jdbcTemplate.execute("DROP TABLE IF EXISTS cart_items");
            jdbcTemplate.execute(
                    "CREATE TABLE IF NOT EXISTS cart_items (" +
                    "id         BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                    "user_id    BIGINT NOT NULL, " +
                    "product_id BIGINT NOT NULL, " +
                    "quantity   INT NOT NULL" +
                    ")"
            );
            logger.info("Cart items table initialized successfully");
        } catch (Exception e) {
            logger.error("Failed to initialize cart_items table: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public CartDTO save(CartDTO cartItem) {
        String sql = "INSERT INTO cart_items (user_id, product_id, quantity) VALUES (?, ?, ?)";
        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();

            jdbcTemplate.update(connection -> {
                PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                ps.setLong(1, cartItem.getUserId());
                ps.setLong(2, cartItem.getProductId());
                ps.setInt(3, cartItem.getQuantity());
                return ps;
            }, keyHolder);

            Number key = keyHolder.getKey();
            if (key != null) {
                cartItem.setId(key.longValue());
            }
            return cartItem;
        } catch (Exception e) {
            logger.error("Error saving cart item: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public List<CartDTO> findByUserId(Long userId) {
        return jdbcTemplate.query("SELECT * FROM cart_items WHERE user_id = ?", rowMapper, userId);
    }

    @Override
    public CartDTO findByUserIdAndProductId(Long userId, Long productId) {
        List<CartDTO> results = jdbcTemplate.query(
                "SELECT * FROM cart_items WHERE user_id = ? AND product_id = ?", rowMapper, userId, productId);
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public CartDTO update(Long id, CartDTO cartItem) {
        int rows = jdbcTemplate.update(
                "UPDATE cart_items SET quantity = ? WHERE id = ?",
                cartItem.getQuantity(), id);
        if (rows == 0) return null;
        cartItem.setId(id);
        return cartItem;
    }

    @Override
    public boolean delete(Long id) {
        int rows = jdbcTemplate.update("DELETE FROM cart_items WHERE id = ?", id);
        return rows > 0;
    }

    @Override
    public boolean clearCartByUserId(Long userId) {
        int rows = jdbcTemplate.update("DELETE FROM cart_items WHERE user_id = ?", userId);
        return rows > 0;
    }
}

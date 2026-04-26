package com.example.dao;

import com.example.dto.ProductDTO;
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
public class ProductDAOImpl implements ProductDAO {

    private static final Logger logger = LoggerFactory.getLogger(ProductDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    private final RowMapper<ProductDTO> rowMapper = (rs, rowNum) -> new ProductDTO(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("description"),
            rs.getString("summary"),
            rs.getDouble("price"),
            rs.getString("image_url"),
            rs.getString("category")
    );

    public ProductDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    private void initTable() {
        try {
            // Re-create the table schema if it's completely missing
            jdbcTemplate.execute(
                    "CREATE TABLE IF NOT EXISTS products (" +
                    "id          BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                    "name        VARCHAR(255) NOT NULL, " +
                    "description VARCHAR(1000), " +
                    "summary     VARCHAR(500), " +
                    "price       DECIMAL(10, 2) NOT NULL, " +
                    "image_url   VARCHAR(500), " +
                    "category    VARCHAR(100)" +
                    ")"
            );

            // Ensure 'summary' column exists in case an old table version is present
            try {
                jdbcTemplate.execute("ALTER TABLE products ADD COLUMN IF NOT EXISTS summary VARCHAR(500)");
            } catch (Exception e) {
                logger.warn("Could not add 'summary' column (it might already exist): {}", e.getMessage());
            }
            
            // Insert default products if the table is empty
            jdbcTemplate.execute("INSERT INTO products (name, description, summary, price, image_url, category) SELECT 'Luxury Bag', 'Premium leather bag.', 'Stylish and durable leather bag for everyday use.', 1500, '/images/purse3.jpg', 'Bags' WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Luxury Bag')");
            jdbcTemplate.execute("INSERT INTO products (name, description, summary, price, image_url, category) SELECT 'Signature Scent', 'Long lasting perfume.', 'A captive fragrance that lasts all day long.', 780, '/images/louis cardin perfume.jpg', 'Fragrance' WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Signature Scent')");
            jdbcTemplate.execute("INSERT INTO products (name, description, summary, price, image_url, category) SELECT 'Designer Heels', 'Elegant high heels.', 'Perfect for formal events and parties.', 2000, '/images/heels1.jpg', 'Shoes' WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Designer Heels')");

            logger.info("Products table initialized successfully");
        } catch (Exception e) {
            logger.error("Failed to initialize products table: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public ProductDTO save(ProductDTO product) {
        String sql = "INSERT INTO products (name, description, summary, price, image_url, category) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();

            jdbcTemplate.update(connection -> {
                PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                ps.setString(1, product.getName());
                ps.setString(2, product.getDescription());
                ps.setString(3, product.getSummary());
                ps.setDouble(4, product.getPrice() != null ? product.getPrice() : 0.0);
                ps.setString(5, product.getImageUrl());
                ps.setString(6, product.getCategory());
                return ps;
            }, keyHolder);

            Number key = keyHolder.getKey();
            if (key != null) {
                product.setId(key.longValue());
            }
            return product;
        } catch (Exception e) {
            logger.error("Error saving product: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public List<ProductDTO> findAll() {
        return jdbcTemplate.query("SELECT * FROM products", rowMapper);
    }

    @Override
    public ProductDTO findById(Long id) {
        List<ProductDTO> results = jdbcTemplate.query("SELECT * FROM products WHERE id = ?", rowMapper, id);
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public List<ProductDTO> findByCategory(String category) {
        return jdbcTemplate.query("SELECT * FROM products WHERE category = ?", rowMapper, category);
    }

    @Override
    public ProductDTO update(Long id, ProductDTO product) {
        int rows = jdbcTemplate.update(
                "UPDATE products SET name = ?, description = ?, summary = ?, price = ?, image_url = ?, category = ? WHERE id = ?",
                product.getName(), product.getDescription(), product.getSummary(), product.getPrice(), product.getImageUrl(), product.getCategory(), id);
        if (rows == 0) return null;
        product.setId(id);
        return product;
    }

    @Override
    public boolean delete(Long id) {
        int rows = jdbcTemplate.update("DELETE FROM products WHERE id = ?", id);
        return rows > 0;
    }
}

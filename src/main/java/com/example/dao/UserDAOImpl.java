package com.example.dao;

import com.example.dto.UserDTO;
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

/**
 * UserDAOImpl — handles all SQL operations for the "users" table.
 * 
 * Simplified to include just name, username, email, and password.
 */
@Repository
public class UserDAOImpl implements UserDAO {

    private static final Logger logger = LoggerFactory.getLogger(UserDAOImpl.class);

    private final JdbcTemplate jdbcTemplate;

    /** RowMapper transforms database row to UserDTO. */
    private final RowMapper<UserDTO> rowMapper = (rs, rowNum) -> new UserDTO(
            rs.getLong("id"),
            rs.getString("name"),
            rs.getString("username"),
            rs.getString("email"),
            rs.getString("password")
    );

    public UserDAOImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
        initTable();
    }

    /**
     * Initializes the table. 
     * Added 'DROP TABLE' check to resolve 'Column FIRST_NAME not found' 500 error.
     */
    private void initTable() {
        try {
            // Drop the table to ensure the new schema (with 'name' instead of first/last) is applied.
            // This is necessary because H2 'CREATE TABLE IF NOT EXISTS' doesn't add missing columns.
            jdbcTemplate.execute("DROP TABLE IF EXISTS users");

            jdbcTemplate.execute(
                    "CREATE TABLE IF NOT EXISTS users (" +
                    "id       BIGINT AUTO_INCREMENT PRIMARY KEY, " +
                    "name     VARCHAR(255) NOT NULL, " +
                    "username VARCHAR(30)  NOT NULL UNIQUE, " +
                    "email    VARCHAR(255) NOT NULL UNIQUE, " +
                    "password VARCHAR(255) NOT NULL" +
                    ")"
            );
            logger.info("Users table (simplified schema) initialized successfully");
        } catch (Exception e) {
            logger.error("Failed to initialize users table: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO save(UserDTO user) {
        String sql = "INSERT INTO users (name, username, email, password) VALUES (?, ?, ?, ?)";
        try {
            KeyHolder keyHolder = new GeneratedKeyHolder();

            jdbcTemplate.update(connection -> {
                PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
                ps.setString(1, user.getName());
                ps.setString(2, user.getUsername());
                ps.setString(3, user.getEmail());
                ps.setString(4, user.getPassword());
                return ps;
            }, keyHolder);

            Number key = keyHolder.getKey();
            if (key != null) {
                user.setId(key.longValue());
                logger.info("User registered successfully with id: {}", user.getId());
            }
            return user;
        } catch (Exception e) {
            logger.error("Database error while saving user: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public List<UserDTO> findAll() {
        try {
            return jdbcTemplate.query("SELECT * FROM users", rowMapper);
        } catch (Exception e) {
            logger.error("Database error while fetching all users: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO findById(Long id) {
        try {
            List<UserDTO> results = jdbcTemplate.query(
                    "SELECT * FROM users WHERE id = ?", rowMapper, id);
            return results.isEmpty() ? null : results.get(0);
        } catch (Exception e) {
            logger.error("Database error while fetching user by id: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO findByUsername(String username) {
        try {
            List<UserDTO> results = jdbcTemplate.query(
                    "SELECT * FROM users WHERE LOWER(username) = LOWER(?)", rowMapper, username);
            return results.isEmpty() ? null : results.get(0);
        } catch (Exception e) {
            logger.error("Database error while fetching user by username: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO findByEmail(String email) {
        try {
            List<UserDTO> results = jdbcTemplate.query(
                    "SELECT * FROM users WHERE LOWER(email) = LOWER(?)", rowMapper, email);
            return results.isEmpty() ? null : results.get(0);
        } catch (Exception e) {
            logger.error("Database error while fetching user by email: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public UserDTO update(Long id, UserDTO user) {
        try {
            int rows = jdbcTemplate.update(
                    "UPDATE users SET name = ?, username = ?, email = ?, password = ? WHERE id = ?",
                    user.getName(), user.getUsername(), user.getEmail(), user.getPassword(), id);
            if (rows == 0) return null;
            user.setId(id);
            return user;
        } catch (Exception e) {
            logger.error("Database error while updating user: {}", e.getMessage(), e);
            throw e;
        }
    }

    @Override
    public boolean delete(Long id) {
        try {
            int rows = jdbcTemplate.update("DELETE FROM users WHERE id = ?", id);
            return rows > 0;
        } catch (Exception e) {
            logger.error("Database error while deleting user: {}", e.getMessage(), e);
            throw e;
        }
    }
}

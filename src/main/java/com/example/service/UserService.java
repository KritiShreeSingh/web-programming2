package com.example.service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * Service layer between Controller and DAO.
 */
@Service
public class UserService {

    private static final Logger logger = LoggerFactory.getLogger(UserService.class);

    private final UserDAO userDAO;

    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    /**
     * Registers a new user.
     */
    public User registerUser(String name, String username, String email, String password) {
        logger.info("Registering user: username={}, email={}, name={}", username, email, name);

        if (userDAO.findByUsername(username) != null) {
            logger.warn("Registration failed — username '{}' already taken", username);
            return null;
        }
        if (userDAO.findByEmail(email) != null) {
            logger.warn("Registration failed — email '{}' already registered", email);
            return null;
        }

        // Hardcode a user as ADMIN for testing, e.g., if username is 'admin'
        String role = "admin".equalsIgnoreCase(username) ? "ADMIN" : "USER";

        UserDTO dto = new UserDTO(name, username, email, password, role);
        UserDTO saved = userDAO.save(dto);
        logger.info("User registered successfully with id: {}", saved.getId());
        return toUser(saved);
    }

    /**
     * Authenticates a user.
     */
    public User loginUser(String username, String password) {
        UserDTO dto = userDAO.findByUsername(username);
        if (dto == null || !dto.getPassword().equals(password)) {
            logger.warn("Login failed for username: {}", username);
            return null;
        }
        logger.info("User logged in: id={}, username={}, role={}", dto.getId(), username, dto.getRole());
        return toUser(dto);
    }

    public List<User> getAllUsers() {
        List<UserDTO> dtos = userDAO.findAll();
        List<User> users = new ArrayList<>();
        for (UserDTO dto : dtos) users.add(toUser(dto));
        return users;
    }

    public User getUserById(Long id) {
        UserDTO dto = userDAO.findById(id);
        return (dto != null) ? toUser(dto) : null;
    }

    public User updateUser(Long id, User updated) {
        UserDTO dto = new UserDTO(updated.getName(), updated.getUsername(), updated.getEmail(), updated.getPassword(), updated.getRole());
        UserDTO result = userDAO.update(id, dto);
        return (result != null) ? toUser(result) : null;
    }

    public boolean deleteUser(Long id) {
        return userDAO.delete(id);
    }

    public boolean isUsernameTaken(String username) {
        return userDAO.findByUsername(username) != null;
    }

    public boolean isEmailTaken(String email) {
        return userDAO.findByEmail(email) != null;
    }

    /** Helper to convert DTO to Model. */
    private User toUser(UserDTO dto) {
        User u = new User(dto.getName(), dto.getUsername(), dto.getEmail(), dto.getPassword());
        u.setId(dto.getId());
        u.setRole(dto.getRole());
        return u;
    }
}
package com.example.service;

import com.example.model.User;
import java.util.ArrayList;
import java.util.List;

public class UserService {

    // In-memory user store (replace with database in production)
    private static List<User> users = new ArrayList<>();
    private static int nextId = 1;

    /**
     * Register a new user.
     * Returns null if username or email already exists.
     */
    public User registerUser(User user) {
        // Check for duplicate username
        for (User u : users) {
            if (u.getUsername().equalsIgnoreCase(user.getUsername())) {
                return null; // username taken
            }
            if (u.getEmail().equalsIgnoreCase(user.getEmail())) {
                return null; // email taken
            }
        }
        user.setId(nextId++);
        users.add(user);
        return user;
    }

    /**
     * Authenticate a user by username and password.
     * Returns the User object if valid, null otherwise.
     */
    public User loginUser(String username, String password) {
        for (User u : users) {
            if (u.getUsername().equalsIgnoreCase(username)
                    && u.getPassword().equals(password)) {
                return u;
            }
        }
        return null;
    }

    /**
     * Find user by username.
     */
    public User findByUsername(String username) {
        for (User u : users) {
            if (u.getUsername().equalsIgnoreCase(username)) {
                return u;
            }
        }
        return null;
    }

    /**
     * Check if a username is already taken.
     */
    public boolean isUsernameTaken(String username) {
        return findByUsername(username) != null;
    }

    /**
     * Check if an email is already registered.
     */
    public boolean isEmailTaken(String email) {
        for (User u : users) {
            if (u.getEmail().equalsIgnoreCase(email)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Get all registered users.
     */
    public List<User> getAllUsers() {
        return users;
    }
}
package com.example.controller;

import com.example.model.User;
import com.example.security.JwtUtil;
import com.example.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private static final Logger logger = LoggerFactory.getLogger(AuthController.class);

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private UserService userService;

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody Map<String, String> body) {
        String name     = body.get("name");        // ← added
        String username = body.get("username");
        String password = body.get("password");
        String email    = body.get("email");

        if (name == null || name.isBlank()
                || username == null || username.isBlank()
                || password == null || password.isBlank()
                || email == null || email.isBlank()) {
            logger.warn("API registration failed — missing required fields");
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "All fields are required (name, username, password, email)");
            return ResponseEntity.badRequest().body(response);
        }

        if (password.length() < 6) {
            logger.warn("API registration failed — password too short for user '{}'", username);
            Map<String, Object> response = new HashMap<>();
            response.put("status", "error");
            response.put("message", "Password must be at least 6 characters");
            return ResponseEntity.badRequest().body(response);
        }

        // ← Fix 1: 4 args now, returns User instead of boolean
        User registered = userService.registerUser(name, username, email, password);
        if (registered != null) {
            String token = jwtUtil.generateToken(username);
            logger.info("API registration success for user: {}", username);
            Map<String, Object> response = new HashMap<>();
            response.put("status", "success");
            response.put("token", token);
            return ResponseEntity.ok(response);
        }

        logger.warn("API registration failed — username '{}' or email already exists", username);
        Map<String, Object> response = new HashMap<>();
        response.put("status", "error");
        response.put("message", "Username or email already exists");
        return ResponseEntity.badRequest().body(response);
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> body) {
        String username = body.get("username");
        String password = body.get("password");

        // ← Fix 2: authenticate() → loginUser(), check for non-null User
        User loggedIn = userService.loginUser(username, password);
        if (loggedIn != null) {
            String token = jwtUtil.generateToken(username);
            logger.info("API login success for user: {}", username);
            Map<String, Object> response = new HashMap<>();
            response.put("status", "success");
            response.put("token", token);
            return ResponseEntity.ok(response);
        }

        logger.warn("API login failed for user: {}", username);
        Map<String, Object> response = new HashMap<>();
        response.put("status", "error");
        response.put("message", "Invalid credentials");
        return ResponseEntity.status(401).body(response);
    }
}
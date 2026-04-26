package com.example.controller;

import com.example.model.User;
import com.example.security.JwtUtil;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    // ==================== LOGIN ====================
    
    /**
     * Shows the login page.
     * URL: GET /signin
     */
    @GetMapping("/signin")
    public String showLoginPage() {
        return "SignIn";
    }

    /**
     * Handles the login form submission.
     * URL: POST /signin
     */
    @PostMapping("/signin")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        User loggedIn = userService.loginUser(username, password);
        if (loggedIn != null) {
            // Store the whole user object or just the username
            session.setAttribute("loggedInUser", loggedIn);
            String token = jwtUtil.generateToken(username);
            session.setAttribute("jwtToken", token);
            
            logger.info("User logged in successfully: {} with role {}", username, loggedIn.getRole());
            
            // Redirect based on role
            if ("ADMIN".equals(loggedIn.getRole())) {
                return "redirect:/admin/dashboard";
            }
            return "redirect:/home"; // Redirect to the home page (products view)
        }

        logger.warn("Login failed for user: {}", username);
        model.addAttribute("error", "Invalid username or password.");
        return "SignIn";
    }

    // ==================== REGISTER (User Account) ====================

    /**
     * Shows the user registration page.
     * URL: GET /user/register
     */
    @GetMapping("/user/register")
    public String showRegisterPage() {
        return "UserForm";
    }

    /**
     * Handles the user registration form submission.
     * URL: POST /user/register
     */
    @PostMapping("/user/register")
    public String processRegistration(
            @RequestParam("name") String name,
            @RequestParam("username") String username,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model,
            org.springframework.web.servlet.mvc.support.RedirectAttributes redirectAttributes) {

        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match!");
            return "UserForm";
        }

        User registered = userService.registerUser(name, username, email, password);
        if (registered != null) {
            logger.info("User registered successfully: {}", username);
            redirectAttributes.addFlashAttribute("info", "Registration successful! Please sign in.");
            return "redirect:/signin";
        }

        model.addAttribute("error", "Username or email already exists.");
        return "UserForm";
    }

    // ==================== LOGOUT ====================

    /**
     * Logs the user out.
     * URL: GET /logout
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/signin?loggedOut=true";
    }
}
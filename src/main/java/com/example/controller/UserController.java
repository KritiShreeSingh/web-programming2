package com.example.controller;

import com.example.model.User;
import com.example.service.UserService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Controller for User Registration and Authentication. 
 * 
 * Simplified to use 'name' and ensure a smooth Register -> Login flow.
 */
@Controller
public class UserController {

    private static final Logger logger = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserService userService;

    // ================================================================
    //  JSP VIEW ENDPOINTS
    // ================================================================

    /** GET /user/register — Show the form */
    @GetMapping("/user/register")
    public String showRegisterForm() {
        return "UserForm";
    }

    /**
     * POST /user/register — Process registration.
     * Redirects to login on success.
     */
    @PostMapping("/user/register")
    public String processRegister(
            @RequestParam("name")            String name,
            @RequestParam("username")        String username,
            @RequestParam("email")           String email,
            @RequestParam("password")        String password,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model) {

        // Validations
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match.");
            populateModel(model, name, username, email);
            return "UserForm";
        }
        if (password.length() < 8) {
            model.addAttribute("error", "Password must be at least 8 characters.");
            populateModel(model, name, username, email);
            return "UserForm";
        }
        if (userService.isEmailTaken(email)) {
            model.addAttribute("error", "This email is already registered. Please login.");
            model.addAttribute("alreadyRegistered", true);
            populateModel(model, name, username, email);
            return "UserForm";
        }
        if (userService.isUsernameTaken(username)) {
            model.addAttribute("error", "Username '" + username + "' is taken. Please pick another.");
            populateModel(model, name, username, email);
            return "UserForm";
        }

        User saved = userService.registerUser(name, username, email, password);
        if (saved == null) {
            model.addAttribute("error", "Registration failed. Try again.");
            return "UserForm";
        }

        logger.info("User registered via form: id={}, name={}", saved.getId(), name);
        // Move to login after successful registration as requested
        return "redirect:/user/login?registered=true";
    }

    private void populateModel(Model model, String name, String user, String email) {
        model.addAttribute("name", name);
        model.addAttribute("username", user);
        model.addAttribute("email", email);
    }

    /** GET /user/login — Show login form */
    @GetMapping("/user/login")
    public String showLoginForm(
            @RequestParam(value = "registered", required = false) String registered,
            Model model) {
        if ("true".equals(registered)) {
            model.addAttribute("info", "Registration successful! Please login.");
        }
        return "SignIn";
    }

    /** POST /user/login — Process login */
    @PostMapping("/user/login")
    public String processLogin(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            Model model,
            HttpSession session) {

        User user = userService.loginUser(username, password);

        if (user == null) {
            model.addAttribute("error", "Invalid username or password.");
            return "SignIn";
        }

        session.setAttribute("loggedInUser", user);
        logger.info("User logged in via form: id={}, name={}", user.getId(), user.getName());
        // Success message after login as requested
        model.addAttribute("successMessage", "Login successfully!");
        model.addAttribute("user", user);
        return "UserSummery";
    }

    @GetMapping("/user/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/login";
    }

    // Direct redirects for common URIs
    @GetMapping("/signup")  public String redirSignup() { return "redirect:/user/register"; }
    @GetMapping("/signin")  public String redirSignin() { return "redirect:/user/login"; }
    @GetMapping("/signout") public String redirSignout(HttpSession s) { s.invalidate(); return "redirect:/user/login"; }

    // ================================================================
    //  REST API (JSON — Postman ready)
    // ================================================================

    @PostMapping("/api/users/register")
    @ResponseBody
    public ResponseEntity<?> apiRegister(@Valid @RequestBody User user, BindingResult result) {
        if (result.hasErrors()) return ResponseEntity.badRequest().body(result.getAllErrors());
        if (userService.isEmailTaken(user.getEmail())) return ResponseEntity.status(409).body("Email taken.");
        User saved = userService.registerUser(user.getName(), user.getUsername(), user.getEmail(), user.getPassword());
        return saved != null ? ResponseEntity.ok(saved) : ResponseEntity.status(500).body("Error.");
    }

    @PostMapping("/api/users/login")
    @ResponseBody
    public ResponseEntity<?> apiLogin(@RequestBody Map<String, String> body) {
        User user = userService.loginUser(body.get("username"), body.get("password"));
        if (user == null) return ResponseEntity.status(401).body("Invalid credentials.");
        return ResponseEntity.ok(user);
    }

    // --- GET /api/users — List all users (Postman check) ---
    @GetMapping("/api/users")
    @ResponseBody
    public ResponseEntity<List<User>> getAllUsers() {
        List<User> users = userService.getAllUsers();
        logger.info("API request: GET all users. Count={}", users.size());
        return ResponseEntity.ok(users);
    }

    // --- GET /api/users/{id} — Get single user ---
    @GetMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> getUserById(@PathVariable Long id) {
        User user = userService.getUserById(id);
        if (user == null) return ResponseEntity.status(404).body("User not found.");
        return ResponseEntity.ok(user);
    }

    // --- PUT /api/users/{id} — Update user ---
    @PutMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> updateUser(@PathVariable Long id, @RequestBody User user) {
        User updated = userService.updateUser(id, user);
        if (updated == null) return ResponseEntity.status(404).body("User not found or update failed.");
        return ResponseEntity.ok(updated);
    }

    // --- DELETE /api/users/{id} — Delete user ---
    @DeleteMapping("/api/users/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteUser(@PathVariable Long id) {
        boolean deleted = userService.deleteUser(id);
        if (!deleted) return ResponseEntity.status(404).body("User not found.");
        return ResponseEntity.ok("User deleted successfully.");
    }
}

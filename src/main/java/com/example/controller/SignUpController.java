package com.example.controller;

import com.example.model.User;
import com.example.service.UserService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;

@Controller
public class SignUpController {

    private UserService userService = new UserService();

    // ──────────────────────────────────────────────
    //  SHOW REGISTRATION FORM
    // ──────────────────────────────────────────────
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("user", new User());
        return "UserForm";          // → WEB-INF/views/UserForm.jsp
    }

    // ──────────────────────────────────────────────
    //  HANDLE REGISTRATION SUBMIT
    // ──────────────────────────────────────────────
    @PostMapping("/register")
    public String processRegister(
            @RequestParam("firstName")  String firstName,
            @RequestParam("lastName")   String lastName,
            @RequestParam("email")      String email,
            @RequestParam(value = "phone", required = false) String phone,
            @RequestParam("username")   String username,
            @RequestParam("password")   String password,
            @RequestParam("confirmPassword") String confirmPassword,
            @RequestParam(value = "newsletter", required = false) boolean newsletter,
            Model model,
            HttpSession session) {

        // --- Validation ---
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match.");
            model.addAttribute("user", buildUser(firstName, lastName, email, phone, username, newsletter));
            return "UserForm";
        }

        if (password.length() < 8) {
            model.addAttribute("error", "Password must be at least 8 characters.");
            model.addAttribute("user", buildUser(firstName, lastName, email, phone, username, newsletter));
            return "UserForm";
        }

        if (userService.isUsernameTaken(username)) {
            model.addAttribute("error", "Username '" + username + "' is already taken. Please choose another.");
            model.addAttribute("user", buildUser(firstName, lastName, email, phone, username, newsletter));
            return "UserForm";
        }

        if (userService.isEmailTaken(email)) {
            model.addAttribute("error", "An account with this email already exists.");
            model.addAttribute("user", buildUser(firstName, lastName, email, phone, username, newsletter));
            return "UserForm";
        }

        // --- Create & save user ---
        User newUser = buildUser(firstName, lastName, email, phone, username, newsletter);
        newUser.setPassword(password);

        User saved = userService.registerUser(newUser);

        if (saved == null) {
            model.addAttribute("error", "Registration failed. Please try again.");
            model.addAttribute("user", newUser);
            return "UserForm";
        }

        // Store user in session
        session.setAttribute("loggedInUser", saved);

        // Redirect to summary page
        model.addAttribute("user", saved);
        return "UserSummery";       // → WEB-INF/views/UserSummery.jsp
    }

    // ──────────────────────────────────────────────
    //  SHOW SIGN-IN FORM
    // ──────────────────────────────────────────────
    @GetMapping("/signin")
    public String showSignInForm() {
        return "SignIn";            // → WEB-INF/views/SignIn.jsp
    }

    // ──────────────────────────────────────────────
    //  HANDLE SIGN-IN SUBMIT
    // ──────────────────────────────────────────────
    @PostMapping("/signin")
    public String processSignIn(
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
        model.addAttribute("user", user);
        return "UserSummery";       // → WEB-INF/views/UserSummery.jsp
    }

    // ──────────────────────────────────────────────
    //  SIGN OUT
    // ──────────────────────────────────────────────
    @GetMapping("/signout")
    public String signOut(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // ──────────────────────────────────────────────
    //  Helper
    // ──────────────────────────────────────────────
    private User buildUser(String firstName, String lastName, String email,
                           String phone, String username, boolean newsletter) {
        User u = new User();
        u.setFirstName(firstName);
        u.setLastName(lastName);
        u.setEmail(email);
        u.setPhone(phone);
        u.setUsername(username);
        u.setNewsletter(newsletter);
        return u;
    }
}
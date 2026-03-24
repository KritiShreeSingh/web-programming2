package com.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class HelloController {

    // Simple in-memory user storage (no User.java class needed)
    private static List<Map<String, String>> registeredUsers = new ArrayList<>();

    @GetMapping("/")
    public String home() {
        return "redirect:/hello";
    }

    @GetMapping("/hello")
    public String hello(
            @RequestParam(value = "name", defaultValue = "World") String name,
            Model model) {
        model.addAttribute("greeting", "Hello, " + name + "!");
        return "hello";
    }

    @GetMapping("/home")
    public String index() {
        return "index";
    }

    @PostMapping("/user/register")
    @ResponseBody
    public Map<String, String> handleUserRegister(
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam String email,
            @RequestParam String phone,
            @RequestParam String password
    ) {
        Map<String, String> response = new HashMap<>();

        // Check duplicate email
        for (Map<String, String> u : registeredUsers) {
            if (u.get("email").equals(email)) {
                response.put("status", "error");
                response.put("message", "Email already registered!");
                return response;
            }
        }

        // Save user as a simple Map — no User.java needed
        Map<String, String> newUser = new HashMap<>();
        newUser.put("firstName", firstName);
        newUser.put("lastName",  lastName);
        newUser.put("email",     email);
        newUser.put("phone",     phone);
        newUser.put("password",  password);
        registeredUsers.add(newUser);

        System.out.println("✅ New user registered: " + firstName + " " + lastName + " | " + email);

        response.put("status", "success");
        response.put("message", "Account created for " + firstName);
        return response;
    }
}
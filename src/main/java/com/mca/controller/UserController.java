package com.mca.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.mca.entity.User;
import com.mca.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // Open Registration Page
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // Register User
    @PostMapping("/register")
    public String register(User user, Model model) {

        User savedUser = userService.register(user);

        if (savedUser == null) {

            model.addAttribute("msg", "Email already exists");

            return "register";
        }

        model.addAttribute("msg", "Registration Successful");

        return "login";
    }

    // Open Login Page
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    // Login User
    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {

        User user = userService.login(email, password);

        if (user == null) {

            model.addAttribute("msg", "Invalid Email or Password");
            return "login";
        }

        session.setAttribute("user", user);

        if (user.getRole().equalsIgnoreCase("ADMIN")) {

            return "admin-dashboard";
        }

        return "user-dashboard";
    }
  
    @GetMapping("/user-dashboard")
    public String userDashboard() {
        return "user-dashboard";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "login";
    }

}
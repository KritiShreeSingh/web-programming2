package com.example.controller;

import com.example.model.Product;
import com.example.service.AdminService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final AdminService adminService;

    public AdminController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("products", adminService.getAllProducts());
        return "AdminDashboard";
    }

    @GetMapping("/product/add")
    public String showAddProductForm(Model model) {
        model.addAttribute("product", new Product());
        return "ProductForm";
    }

    @PostMapping("/product/add")
    public String addProduct(@ModelAttribute Product product, RedirectAttributes redirectAttributes) {
        adminService.addProduct(product);
        redirectAttributes.addFlashAttribute("success", "Product added successfully!");
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/product/edit/{id}")
    public String showEditProductForm(@PathVariable Long id, Model model) {
        Product product = adminService.getProductById(id);
        if (product == null) {
            return "redirect:/admin/dashboard";
        }
        model.addAttribute("product", product);
        return "ProductForm";
    }

    @PostMapping("/product/edit/{id}")
    public String updateProduct(@PathVariable Long id, @ModelAttribute Product product, RedirectAttributes redirectAttributes) {
        adminService.updateProduct(id, product);
        redirectAttributes.addFlashAttribute("success", "Product updated successfully!");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/product/delete/{id}")
    public String deleteProduct(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        adminService.deleteProduct(id);
        redirectAttributes.addFlashAttribute("success", "Product deleted successfully!");
        return "redirect:/admin/dashboard";
    }
}

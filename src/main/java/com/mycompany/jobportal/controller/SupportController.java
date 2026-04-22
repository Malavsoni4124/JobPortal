package com.mycompany.jobportal.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class SupportController {

    @GetMapping("/support")
    public String showSupport(Model model) {
        model.addAttribute("pageTitle", "Support Help Center | JobPortal");
        return "support";
    }

    @PostMapping("/support/send")
    public String sendSupportRequest(@RequestParam("name") String name,
                                     @RequestParam("email") String email,
                                     @RequestParam("subject") String subject,
                                     @RequestParam("message") String message,
                                     RedirectAttributes ra) {
        // Logic to save or email support ticket
        ra.addFlashAttribute("success", "Support ticket submitted! Our team will contact you within 24 hours.");
        return "redirect:/support";
    }
}

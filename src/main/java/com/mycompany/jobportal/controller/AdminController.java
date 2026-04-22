package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.service.AdminService;
import com.mycompany.jobportal.service.JobService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Map;
import com.mycompany.jobportal.service.UserService;
import com.mycompany.jobportal.service.SettingsService;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired private AdminService adminService;
    @Autowired private JobService jobService;
    @Autowired private UserService userService;
    @Autowired private SettingsService settingsService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        Map<String, Long> stats = adminService.getDashboardStats();
        model.addAttribute("stats", stats);
        model.addAttribute("pendingJobs", jobService.findAllPendingJobs());
        return "admin_dashboard";
    }

    @GetMapping("/users")
    public String manageUsers(HttpSession session, Model model) {
        List<User> users = adminService.getAllUsers();
        model.addAttribute("users", users);
        return "admin_users";
    }

    @PostMapping("/users/{id}/delete")
    public String deleteUser(@PathVariable("id") Long userId,
                             HttpSession session,
                             RedirectAttributes ra) {
        adminService.deleteUser(userId);
        ra.addFlashAttribute("success", "User deleted successfully.");
        return "redirect:/admin/users";
    }

    @PostMapping("/users/create")
    public String createUser(@RequestParam("name") String name,
                             @RequestParam("email") String email,
                             @RequestParam("password") String password,
                             @RequestParam("role") String role,
                             RedirectAttributes ra) {
        try {
            User user = new User();
            user.setName(name);
            user.setEmail(email.toLowerCase());
            // Set raw password — registerUser() will BCrypt-encode it
            user.setPasswordHash(password);
            if ("RECRUITER".equals(role)) {
                userService.registerRecruiter(user, name + " Company", "", "Profile created by Administrator.");
            } else {
                userService.registerUser(user);
            }
            ra.addFlashAttribute("success", "User created successfully!");
        } catch (Exception e) {
            ra.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/users";
    }

    @PostMapping("/users/{id}/edit")
    public String updateUser(@PathVariable("id") Long id,
                             @RequestParam("name") String name,
                             @RequestParam("role") String role,
                             RedirectAttributes ra) {
        User user = userService.findById(id);
        if (user != null) {
            String oldRole = user.getRole();
            user.setName(name);
            user.setRole(role);
            userService.updateUser(user);
            
            // If changing to Recruiter role, ensure a profile exists
            if (!"RECRUITER".equals(oldRole) && "RECRUITER".equals(role)) {
                com.mycompany.jobportal.model.Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
                if (recruiter == null) {
                    recruiter = new com.mycompany.jobportal.model.Recruiter();
                    recruiter.setUser(user);
                    recruiter.setCompanyName(name + " Company");
                    recruiter.setOverview("Profile updated by Administrator.");
                    userService.updateRecruiter(recruiter);
                }
            }
            
            ra.addFlashAttribute("success", "User details updated.");
        } else {
            ra.addFlashAttribute("error", "User not found.");
        }
        return "redirect:/admin/users";
    }

    @PostMapping("/jobs/{id}/close")
    public String closeJob(@PathVariable("id") Long jobId,
                           HttpSession session,
                           RedirectAttributes ra) {
        jobService.closeJob(jobId);
        ra.addFlashAttribute("success", "Job closed successfully.");
        return "redirect:/admin/dashboard";
    }

    @PostMapping("/jobs/{id}/approve")
    public String approveJob(@PathVariable("id") Long jobId,
                             HttpSession session,
                             RedirectAttributes ra) {
        Job job = jobService.findJobById(jobId);
        if(job != null) {
            job.setStatus("OPEN");
            jobService.saveJob(job);
            ra.addFlashAttribute("success", "Job officially approved and opened!");
        }
        return "redirect:/admin/dashboard";
    }

    @GetMapping("/settings")
    public String platformSettings(Model model) {
        model.addAttribute("aiEngineEnabled", settingsService.isAiEngineEnabled());
        model.addAttribute("freeJobLimit", settingsService.getFreeJobLimit());
        model.addAttribute("stripeMonthlyPrice", settingsService.getStripeMonthlyPrice());
        model.addAttribute("maintenanceMode", settingsService.isMaintenanceMode());
        model.addAttribute("registrationEnabled", settingsService.isRegistrationEnabled());
        model.addAttribute("autoApproveJobs", settingsService.isAutoApproveJobs());
        model.addAttribute("systemAnnouncement", settingsService.getSystemAnnouncement());
        model.addAttribute("otpEnabled", settingsService.isOtpEnabled());
        model.addAttribute("showSalary", settingsService.isShowSalary());
        model.addAttribute("emailNotificationsEnabled", settingsService.isEmailNotificationsEnabled());
        model.addAttribute("forceResumeUpload", settingsService.isForceResumeUpload());
        return "admin_settings";
    }

    @PostMapping("/settings/update")
    public String updateSettings(@RequestParam(value = "aiEngineEnabled", required = false) String aiEngineEnabled,
                                 @RequestParam(value = "freeJobLimit", defaultValue = "1") int freeJobLimit,
                                 @RequestParam(value = "stripeMonthlyPrice", defaultValue = "99") String stripeMonthlyPrice,
                                 @RequestParam(value = "maintenanceMode", required = false) String maintenanceMode,
                                 @RequestParam(value = "registrationEnabled", required = false) String registrationEnabled,
                                 @RequestParam(value = "autoApproveJobs", required = false) String autoApproveJobs,
                                 @RequestParam(value = "otpEnabled", required = false) String otpEnabled,
                                 @RequestParam(value = "showSalary", required = false) String showSalary,
                                 @RequestParam(value = "emailNotificationsEnabled", required = false) String emailNotificationsEnabled,
                                 @RequestParam(value = "forceResumeUpload", required = false) String forceResumeUpload,
                                 @RequestParam(value = "systemAnnouncement", defaultValue = "") String systemAnnouncement,
                                 RedirectAttributes ra) {
        settingsService.setAiEngineEnabled(aiEngineEnabled != null);
        settingsService.setMaintenanceMode(maintenanceMode != null);
        settingsService.setRegistrationEnabled(registrationEnabled != null);
        settingsService.setAutoApproveJobs(autoApproveJobs != null);
        settingsService.setOtpEnabled(otpEnabled != null);
        settingsService.setShowSalary(showSalary != null);
        settingsService.setEmailNotificationsEnabled(emailNotificationsEnabled != null);
        settingsService.setForceResumeUpload(forceResumeUpload != null);
        settingsService.setFreeJobLimit(freeJobLimit);
        settingsService.setStripeMonthlyPrice(stripeMonthlyPrice);
        settingsService.setSystemAnnouncement(systemAnnouncement);
        
        ra.addFlashAttribute("success", "Platform Settings successfully updated!");
        return "redirect:/admin/settings";
    }
}

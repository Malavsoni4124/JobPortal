package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.service.EmailService;
import com.mycompany.jobportal.service.OtpService;
import com.mycompany.jobportal.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Collections;

@Controller
public class AuthController {

    @Autowired private UserService  userService;
    @Autowired private OtpService   otpService;
    @Autowired private EmailService emailService;
    @Autowired private com.mycompany.jobportal.service.SettingsService settingsService;

    // ─── Login ───────────────────────────────────────────────────────────────

    @GetMapping("/login")
    public String showLoginForm() {
        return "login";
    }

    /**
     * Step 1 of login: validate credentials, then either send OTP or log in directly.
     */
    @PostMapping("/login")
    public String loginUser(@RequestParam("email") String email,
                            @RequestParam("password") String password,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        // Basic input validation
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Email and password are required.");
            return "redirect:/login";
        }

        User user;
        try {
            user = userService.login(email.trim().toLowerCase(), password);
        } catch (Exception e) {
            // DB connection failure or other error during authentication
            redirectAttributes.addFlashAttribute("error", "Login failed due to a server error. Please try again.");
            return "redirect:/login";
        }

        if (user == null) {
            redirectAttributes.addFlashAttribute("error", "Invalid email or password.");
            return "redirect:/login";
        }

        // Check maintenance mode (with safe fallback if settings DB fails)
        boolean maintenanceMode = false;
        try {
            maintenanceMode = settingsService.isMaintenanceMode();
        } catch (Exception ignored) {}

        if (maintenanceMode && !"ADMIN".equals(user.getRole())) {
            redirectAttributes.addFlashAttribute("error", "Platform is currently down for maintenance. Please try again later.");
            return "redirect:/login";
        }

        // Check if OTP is enabled (with safe fallback — default to NO OTP if settings fail)
        boolean otpEnabled = false;
        try {
            otpEnabled = settingsService.isOtpEnabled();
        } catch (Exception ignored) {}

        if (otpEnabled) {
            // Generate OTP in-memory (synchronous — always succeeds)
            String otp = otpService.generateOtp(email.trim().toLowerCase());
            // Fire email asynchronously — failures are silently logged by EmailService's own try-catch
            emailService.sendOtpEmail(email.trim(), user.getName(), otp);
            // Store pending email in session and redirect to OTP verification page
            session.setAttribute("pendingLoginEmail", email.trim().toLowerCase());
            return "redirect:/verify-otp?type=login";
        }

        // Direct login (OTP disabled)
        completeLogin(user, session);
        return getRoleBasedRedirect(user.getRole());
    }


    // ─── Register ────────────────────────────────────────────────────────────

    @GetMapping("/register")
    public String showRegistrationForm() {
        return "register";
    }

    /**
     * Registration: directly create account, no OTP needed.
     */
    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user,
                               @RequestParam(value = "roleType",    required = false) String roleType,
                               @RequestParam(value = "companyName", required = false) String companyName,
                               @RequestParam(value = "website",     required = false) String website,
                               @RequestParam(value = "overview",    required = false) String overview,
                               RedirectAttributes redirectAttributes) {

        if (!settingsService.isRegistrationEnabled()) {
            redirectAttributes.addFlashAttribute("error", "Error: New user registrations are currently disabled by the Administrator.");
            return "redirect:/register";
        }

        try {
            if ("RECRUITER".equals(roleType)) {
                userService.registerRecruiter(user, companyName, website, overview);
            } else {
                user.setRole("USER");
                userService.registerUser(user);
            }
            redirectAttributes.addFlashAttribute("success", "Account created successfully! Please login.");
            return "redirect:/login";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/register";
        }
    }

    // ─── OTP Verification ────────────────────────────────────────────────────

    @GetMapping("/verify-otp")
    public String showOtpPage(@RequestParam(value = "type", defaultValue = "login") String type,
                              Model model, HttpSession session) {
        // Only login uses OTP now
        if (session.getAttribute("pendingLoginEmail") == null) {
            return "redirect:/login";
        }

        model.addAttribute("type", "login");

        String email = (String) session.getAttribute("pendingLoginEmail");
        model.addAttribute("maskedEmail", maskEmail(email));

        return "verify_otp";
    }

    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam("type")    String type,
                            @RequestParam("otp")     String otp,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {

        if ("login".equals(type)) {
            String email = (String) session.getAttribute("pendingLoginEmail");
            if (email == null) {
                redirectAttributes.addFlashAttribute("error", "Session expired. Please login again.");
                return "redirect:/login";
            }

            if (otp == null || otp.trim().isEmpty()) {
                redirectAttributes.addFlashAttribute("error", "Please enter the OTP code.");
                return "redirect:/verify-otp?type=login";
            }

            if (!otpService.validateOtp(email, otp.trim())) {
                redirectAttributes.addFlashAttribute("error", "Invalid or expired OTP. Please try again.");
                return "redirect:/verify-otp?type=login";
            }

            // OTP is correct → fully complete the login
            User user = userService.findByEmail(email);
            if (user == null) {
                redirectAttributes.addFlashAttribute("error", "User account not found. Please login again.");
                session.removeAttribute("pendingLoginEmail");
                return "redirect:/login";
            }

            session.removeAttribute("pendingLoginEmail");
            completeLogin(user, session);
            return getRoleBasedRedirect(user.getRole());
        }

        // Unknown type
        return "redirect:/login";
    }

    /** Resend OTP for the current pending action. */
    @GetMapping("/resend-otp")
    public String resendOtp(@RequestParam("type") String type,
                            HttpSession session,
                            RedirectAttributes redirectAttributes) {
        String email;
        String name;

        if ("login".equals(type)) {
            email = (String) session.getAttribute("pendingLoginEmail");
            if (email == null) return "redirect:/login";
            User user = userService.findByEmail(email);
            name = (user != null) ? user.getName() : email;
        } else {
            return "redirect:/login";
        }

        String otp = otpService.generateOtp(email);
        emailService.sendOtpEmail(email, name, otp);
        redirectAttributes.addFlashAttribute("info", "A new OTP has been sent to your email.");
        return "redirect:/verify-otp?type=" + type;
    }

    // ─── Logout ──────────────────────────────────────────────────────────────

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // ─── Helpers ─────────────────────────────────────────────────────────────

    /**
     * Completes the login by setting session attributes and Spring Security context.
     * Called from both the non-OTP path and the OTP-verified path.
     */
    private void completeLogin(User user, HttpSession session) {
        session.setAttribute("user", user);
        session.setAttribute("role", user.getRole());

        // Spring Security context — required for hasAuthority() checks on secured routes
        UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(
            user.getEmail(), null,
            Collections.singletonList(new SimpleGrantedAuthority(user.getRole()))
        );
        SecurityContext sc = SecurityContextHolder.getContext();
        sc.setAuthentication(authToken);
        session.setAttribute(HttpSessionSecurityContextRepository.SPRING_SECURITY_CONTEXT_KEY, sc);
    }

    /** Returns the redirect URL after login — always the home page. Users navigate via the navbar. */
    private String getRoleBasedRedirect(String role) {
        return "redirect:/";
    }


    /** Masks an email like m****i@gmail.com */
    private String maskEmail(String email) {
        if (email == null || !email.contains("@")) return email;
        String[] parts = email.split("@");
        String local = parts[0];
        String masked = local.length() <= 2
                ? local.charAt(0) + "****"
                : local.charAt(0) + "*".repeat(local.length() - 2) + local.charAt(local.length() - 1);
        return masked + "@" + parts[1];
    }

    // ─── Forgot Password ─────────────────────────────────────────────────────

    @GetMapping("/forgot-password")
    public String showForgotPasswordForm() {
        return "forgot_password";
    }

    @PostMapping("/forgot-password")
    public String handleForgotPassword(@RequestParam("email") String email,
                                       HttpSession session,
                                       RedirectAttributes redirectAttributes) {
        User user = userService.findByEmail(email);
        if (user == null) {
            redirectAttributes.addFlashAttribute("error", "No account found with that email address.");
            return "redirect:/forgot-password";
        }

        String otp = otpService.generateOtp(email);
        emailService.sendOtpEmail(email, user.getName(), otp);
        session.setAttribute("resetEmail", email);

        redirectAttributes.addFlashAttribute("maskedEmail", maskEmail(email));
        return "redirect:/reset-password";
    }

    @GetMapping("/reset-password")
    public String showResetPasswordForm(HttpSession session, Model model) {
        if (session.getAttribute("resetEmail") == null) {
            return "redirect:/forgot-password";
        }
        String email = (String) session.getAttribute("resetEmail");
        model.addAttribute("maskedEmail", maskEmail(email));
        return "reset_password";
    }

    @PostMapping("/reset-password")
    public String handleResetPassword(@RequestParam("otp") String otp,
                                      @RequestParam("newPassword") String newPassword,
                                      @RequestParam("confirmPassword") String confirmPassword,
                                      HttpSession session,
                                      RedirectAttributes redirectAttributes) {
        String email = (String) session.getAttribute("resetEmail");
        if (email == null) return "redirect:/forgot-password";

        if (!newPassword.equals(confirmPassword)) {
            redirectAttributes.addFlashAttribute("error", "Passwords do not match.");
            return "redirect:/reset-password";
        }

        if (newPassword.length() < 8) {
            redirectAttributes.addFlashAttribute("error", "Password must be at least 8 characters.");
            return "redirect:/reset-password";
        }

        if (!otpService.validateOtp(email, otp)) {
            redirectAttributes.addFlashAttribute("error", "Invalid or expired verification code.");
            return "redirect:/reset-password";
        }

        userService.updatePassword(email, newPassword);
        session.removeAttribute("resetEmail");
        redirectAttributes.addFlashAttribute("success", "Password reset successful! Please login with your new password.");
        return "redirect:/login";
    }
}

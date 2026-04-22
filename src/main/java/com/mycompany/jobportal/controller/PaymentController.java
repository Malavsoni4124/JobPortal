package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.Recruiter;
import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.service.UserService;
import com.stripe.exception.StripeException;
import com.stripe.model.checkout.Session;
import com.stripe.param.checkout.SessionCreateParams;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/payment")
public class PaymentController {

    @Autowired
    private UserService userService;
    
    @Autowired
    private com.mycompany.jobportal.service.SettingsService settingsService;

    @GetMapping("/pricing")
    public String showPricing(Model model) {
        model.addAttribute("stripeMonthlyPrice", settingsService.getStripeMonthlyPrice());
        return "pricing";
    }

    @PostMapping("/create-checkout-session")
    @ResponseBody
    public Map<String, String> createCheckoutSession(HttpServletRequest request, HttpSession httpSession) {
        Map<String, String> responseData = new HashMap<>();
        
        User user = (User) httpSession.getAttribute("user");
        if (user == null || !"RECRUITER".equals(user.getRole())) {
            responseData.put("error", "You must be logged in as a recruiter.");
            return responseData;
        }

        Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
        if (recruiter.isPremium()) {
            responseData.put("error", "You already have a premium subscription.");
            return responseData;
        }

        String domain = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + request.getContextPath();

        try {
            SessionCreateParams params = SessionCreateParams.builder()
                .setMode(SessionCreateParams.Mode.SUBSCRIPTION)
                .setSuccessUrl(domain + "/payment/success?session_id={CHECKOUT_SESSION_ID}")
                .setCancelUrl(domain + "/payment/cancel")
                .addLineItem(
                    SessionCreateParams.LineItem.builder()
                        .setQuantity(1L)
                        // This Price ID should be replaced with a real recurring price ID from Stripe Dashboard (e.g. price_1Mo...)
                        // For testing, we use a basic placeholder string that requires an actual valid Stripe price ID
                        // Note: you must create a product in Stripe test mode and use its price id!
                        .setPrice("price_placeholder") 
                        .build()
                )
                .setCustomerEmail(user.getEmail())
                .setClientReferenceId(String.valueOf(user.getId()))
                .build();

            Session session = Session.create(params);
            responseData.put("url", session.getUrl());
            
        } catch (StripeException e) {
            responseData.put("error", e.getMessage());
        }

        return responseData;
    }

    @GetMapping("/success")
    public String paymentSuccess(@RequestParam("session_id") String sessionId, Model model) {
        try {
            Session session = Session.retrieve(sessionId);
            
            // Check if paid
            if ("paid".equals(session.getPaymentStatus())) {
                String userIdStr = session.getClientReferenceId();
                if (userIdStr != null) {
                    Long userId = Long.parseLong(userIdStr);
                    Recruiter recruiter = userService.findRecruiterByUserId(userId);
                    
                    if (recruiter != null) {
                        recruiter.setPremium(true);
                        recruiter.setStripeCustomerId(session.getCustomer());
                        recruiter.setStripeSubscriptionId(session.getSubscription());
                        userService.updateRecruiter(recruiter);
                    }
                }
                model.addAttribute("message", "Subscription successful! You are now a Premium Recruiter.");
                return "payment_success";
            }
        } catch (StripeException e) {
            model.addAttribute("error", "Failed to retrieve session: " + e.getMessage());
        }
        return "payment_error";
    }

    @GetMapping("/cancel")
    public String paymentCancel() {
        return "payment_cancel";
    }
}

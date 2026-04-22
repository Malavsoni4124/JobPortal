package com.mycompany.jobportal.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    @Autowired
    private JavaMailSender mailSender;

    @Value("${mail.username}")
    private String fromAddress;

    @Async
    public void sendEmail(String to, String subject, String text) {
        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom(fromAddress);
            message.setTo(to);
            message.setSubject(subject);
            message.setText(text);
            mailSender.send(message);
        } catch(Exception e) {
            e.printStackTrace();
            System.err.println("Failed to send email to " + to + " - Error: " + e.getMessage());
        }
    }

    public void sendWelcomeEmail(String to, String name) {
        String subject = "Welcome to JobPortal!";
        String text = "Hi " + name + ",\n\nWelcome to JobPortal! Start searching and applying for your dream jobs today.\n\nBest Regards,\nJobPortal Team";
        sendEmail(to, subject, text);
    }
    
    public void sendApplicationStatusEmail(String to, String applicantName, String jobTitle, String newStatus, String companyName) {
        String subject = "Application Status Update: " + jobTitle;
        String text = "Hi " + applicantName + ",\n\nYour application status for '" + jobTitle + "' at " + companyName + " has been updated to: " + newStatus + ".\n\nBest Regards,\nJobPortal Team";
        sendEmail(to, subject, text);
    }

    public void sendOtpEmail(String to, String name, String otp) {
        String subject = "Your JobPortal Verification Code: " + otp;
        String text =
            "Hi " + name + ",\n\n" +
            "Your One-Time Password (OTP) for JobPortal is:\n\n" +
            "    " + otp + "\n\n" +
            "This code is valid for 5 minutes. Do NOT share it with anyone.\n\n" +
            "If you did not request this, please ignore this email.\n\n" +
            "Best Regards,\nJobPortal Team";
        sendEmail(to, subject, text);
    }
}

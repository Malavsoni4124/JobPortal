package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.UserDAO;
import com.mycompany.jobportal.dao.RecruiterDAO;
import com.mycompany.jobportal.model.Recruiter;
import com.mycompany.jobportal.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
@Transactional
public class UserService {

    @Autowired
    private UserDAO userDAO;

    @Autowired
    private RecruiterDAO recruiterDAO;

    @Autowired
    private EmailService emailService;

    private final PasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public User registerUser(User user) {
        if (userDAO.findByEmail(user.getEmail()).isPresent()) {
            throw new RuntimeException("Email already in use");
        }
        if (user.getPasswordHash() == null || user.getPasswordHash().length() < 8) {
            throw new RuntimeException("Password must be at least 8 characters.");
        }
        user.setPasswordHash(passwordEncoder.encode(user.getPasswordHash()));
        userDAO.save(user);
        emailService.sendWelcomeEmail(user.getEmail(), user.getName());
        return user;
    }

    public User registerRecruiter(User user, String companyName, String website, String overview) {
        if (userDAO.findByEmail(user.getEmail()).isPresent()) {
            throw new RuntimeException("Email already in use");
        }
        user.setRole("RECRUITER");
        user.setPasswordHash(passwordEncoder.encode(user.getPasswordHash()));
        userDAO.save(user);

        Recruiter recruiter = new Recruiter();
        recruiter.setUser(user);
        recruiter.setCompanyName(companyName != null ? companyName : "");
        recruiter.setWebsite(website);
        recruiter.setOverview(overview);
        recruiterDAO.save(recruiter);

        emailService.sendWelcomeEmail(user.getEmail(), user.getName());
        return user;
    }

    public User login(String email, String rawPassword) {
        Optional<User> optUser = userDAO.findByEmail(email);
        if (optUser.isPresent()) {
            User user = optUser.get();
            if (passwordEncoder.matches(rawPassword, user.getPasswordHash())) {
                return user;
            }
            // Legacy Fallback: If user registered before BCrypt was active, authenticate and auto-upgrade securely
            if (rawPassword.equals(user.getPasswordHash())) {
                user.setPasswordHash(passwordEncoder.encode(rawPassword));
                userDAO.save(user);
                return user;
            }
        }
        return null;
    }

    public User findById(Long id) {
        return userDAO.findById(id).orElse(null);
    }

    /** Returns the user with the given email, or null. */
    public User findByEmail(String email) {
        return userDAO.findByEmail(email).orElse(null);
    }

    /** Throws RuntimeException if the email is already registered (used before sending OTP). */
    public void checkEmailAvailable(String email) {
        if (userDAO.findByEmail(email).isPresent()) {
            throw new RuntimeException("An account with this email already exists.");
        }
    }

    public Recruiter findRecruiterByUserId(Long userId) {
        return recruiterDAO.findByUserId(userId).orElse(null);
    }

    /** Update the password for an existing user (used by Forgot Password). */
    public void updatePassword(String email, String newRawPassword) {
        User user = userDAO.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found."));
        user.setPasswordHash(passwordEncoder.encode(newRawPassword));
        userDAO.save(user);
    }

    /** Update user profile fields (name, phone, bio, etc.) */
    public void updateUser(User user) {
        userDAO.save(user);
    }
    
    public void updateRecruiter(Recruiter recruiter) {
        recruiterDAO.save(recruiter);
    }

    public boolean verifyPassword(String rawPassword, String encodedPassword) {
        return passwordEncoder.matches(rawPassword, encodedPassword);
    }
}

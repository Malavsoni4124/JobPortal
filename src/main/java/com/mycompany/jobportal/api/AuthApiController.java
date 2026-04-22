package com.mycompany.jobportal.api;

import com.mycompany.jobportal.dto.AuthResponse;
import com.mycompany.jobportal.dto.LoginRequest;
import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/auth")
@CrossOrigin(origins = "*")
public class AuthApiController {

    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(@RequestBody LoginRequest loginReq) {
        User user = userService.findByEmail(loginReq.getEmail());
        
        if (user == null || !userService.verifyPassword(loginReq.getPassword(), user.getPasswordHash())) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                    .body(new AuthResponse(null, null, "Invalid credentials"));
        }

        // Ideally, we would generate a JWT token here.
        // For now, we return a mock token.
        String token = "mock-jwt-token-for-" + user.getId();
        return ResponseEntity.ok(new AuthResponse(token, user, "Login successful"));
    }
}

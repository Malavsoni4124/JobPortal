package com.mycompany.jobportal.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.context.HttpSessionSecurityContextRepository;
import org.springframework.security.web.context.SecurityContextRepository;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/admin/**").hasAuthority("ADMIN")
                .requestMatchers("/recruiter/**").hasAuthority("RECRUITER")
                .requestMatchers("/user/**").hasAnyAuthority("USER", "RECRUITER", "ADMIN")
                .requestMatchers("/api/v1/auth/**", "/login", "/register", "/verify-otp", "/forgot-password", "/reset-password", "/", "/home", "/jobs", "/job/**").permitAll()
                .anyRequest().permitAll()
            )
            .exceptionHandling(ex -> ex
                // Redirect unauthorized requests to /login instead of returning 403
                .authenticationEntryPoint((request, response, authException) -> 
                    response.sendRedirect(request.getContextPath() + "/login")
                )
                .accessDeniedHandler((request, response, accessDeniedException) ->
                    response.sendRedirect(request.getContextPath() + "/login")
                )
            )
            .csrf(csrf -> csrf.disable()) // Since we are upgrading an existing legacy app, disable CSRF for now. Can be enabled later.
            .securityContext(context -> context.securityContextRepository(securityContextRepository()))
            .logout(logout -> logout
                .logoutUrl("/logout")
                .logoutSuccessUrl("/")
                .invalidateHttpSession(true)
            );
            
        return http.build();
    }

    @Bean
    public SecurityContextRepository securityContextRepository() {
        return new HttpSessionSecurityContextRepository();
    }
}

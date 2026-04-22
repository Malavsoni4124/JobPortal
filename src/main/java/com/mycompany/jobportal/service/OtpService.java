package com.mycompany.jobportal.service;

import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.time.Instant;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Manages in-memory OTP storage with 5-minute expiry.
 * Uses a ConcurrentHashMap so it is thread-safe without extra locking.
 */
@Service
public class OtpService {

    private static final int OTP_LENGTH = 6;
    private static final long EXPIRY_MILLIS = 5 * 60 * 1000L; // 5 minutes

    private final SecureRandom random = new SecureRandom();

    // Key = email address, Value = OtpEntry (code + expiry)
    private final ConcurrentHashMap<String, OtpEntry> store = new ConcurrentHashMap<>();

    /** Generates a 6-digit OTP, stores it against the email, and returns the code. */
    public String generateOtp(String email) {
        int code = 100000 + random.nextInt(900000); // always 6 digits
        String otp = String.valueOf(code);
        store.put(email.toLowerCase(), new OtpEntry(otp, Instant.now().toEpochMilli() + EXPIRY_MILLIS));
        return otp;
    }

    /** Returns true if the provided OTP matches what was stored and has not expired. */
    public boolean validateOtp(String email, String otp) {
        OtpEntry entry = store.get(email.toLowerCase());
        if (entry == null) return false;
        if (Instant.now().toEpochMilli() > entry.expiryMillis) {
            store.remove(email.toLowerCase());
            return false;
        }
        boolean valid = entry.otp.equals(otp.trim());
        if (valid) store.remove(email.toLowerCase()); // one-time use
        return valid;
    }

    /** Removes any existing OTP for the given email (e.g. on logout). */
    public void clearOtp(String email) {
        store.remove(email.toLowerCase());
    }

    // ── Inner record ─────────────────────────────────────────────────────────
    private static class OtpEntry {
        final String otp;
        final long   expiryMillis;

        OtpEntry(String otp, long expiryMillis) {
            this.otp          = otp;
            this.expiryMillis = expiryMillis;
        }
    }
}

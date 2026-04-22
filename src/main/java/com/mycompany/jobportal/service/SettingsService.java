package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.PlatformSettingDAO;
import com.mycompany.jobportal.model.PlatformSetting;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class SettingsService {

    @Autowired
    private PlatformSettingDAO platformSettingDAO;

    // AI Engine Config
    public boolean isAiEngineEnabled() {
        return getSettingValue("ai_engine_enabled", "true").equalsIgnoreCase("true");
    }

    public void setAiEngineEnabled(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("ai_engine_enabled", String.valueOf(enabled)));
    }

    // Job Posting Limits for Free Tier
    public int getFreeJobLimit() {
        try {
            return Integer.parseInt(getSettingValue("free_job_limit", "1"));
        } catch (NumberFormatException e) {
            return 1;
        }
    }

    public void setFreeJobLimit(int limit) {
        platformSettingDAO.save(new PlatformSetting("free_job_limit", String.valueOf(limit)));
    }

    // Stripe Subscription Cost Variable (Monthly UI render)
    public String getStripeMonthlyPrice() {
        return getSettingValue("stripe_monthly_price", "99");
    }

    public void setStripeMonthlyPrice(String price) {
        platformSettingDAO.save(new PlatformSetting("stripe_monthly_price", price));
    }

    // Maintenance Mode (locks out logins)
    public boolean isMaintenanceMode() {
        return getSettingValue("maintenance_mode", "false").equalsIgnoreCase("true");
    }

    public void setMaintenanceMode(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("maintenance_mode", String.valueOf(enabled)));
    }

    // System Announcement Banner
    public String getSystemAnnouncement() {
        return getSettingValue("system_announcement", "");
    }

    public void setSystemAnnouncement(String announcement) {
        platformSettingDAO.save(new PlatformSetting("system_announcement", announcement));
    }

    // Toggle New User/Recruiter Registrations
    public boolean isRegistrationEnabled() {
        return getSettingValue("registration_enabled", "true").equalsIgnoreCase("true");
    }

    public void setRegistrationEnabled(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("registration_enabled", String.valueOf(enabled)));
    }
    
    // OTP Required
    public boolean isOtpEnabled() {
        return getSettingValue("otp_enabled", "true").equalsIgnoreCase("true");
    }

    public void setOtpEnabled(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("otp_enabled", String.valueOf(enabled)));
    }
    
    // Show Salary Details
    public boolean isShowSalary() {
        return getSettingValue("show_salary", "true").equalsIgnoreCase("true");
    }

    public void setShowSalary(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("show_salary", String.valueOf(enabled)));
    }
    
    // Email Notifications
    public boolean isEmailNotificationsEnabled() {
        return getSettingValue("email_notifications_enabled", "true").equalsIgnoreCase("true");
    }

    public void setEmailNotificationsEnabled(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("email_notifications_enabled", String.valueOf(enabled)));
    }
    
    // Force Resume Upload
    public boolean isForceResumeUpload() {
        return getSettingValue("force_resume_upload", "true").equalsIgnoreCase("true");
    }

    public void setForceResumeUpload(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("force_resume_upload", String.valueOf(enabled)));
    }

    // Auto-Approve New Jobs
    public boolean isAutoApproveJobs() {
        return getSettingValue("auto_approve_jobs", "true").equalsIgnoreCase("true");
    }

    public void setAutoApproveJobs(boolean enabled) {
        platformSettingDAO.save(new PlatformSetting("auto_approve_jobs", String.valueOf(enabled)));
    }

    // Core lookup with fallback
    private String getSettingValue(String key, String defaultValue) {
        return platformSettingDAO.findByKey(key)
                .map(PlatformSetting::getSettingValue)
                .orElse(defaultValue);
    }
}

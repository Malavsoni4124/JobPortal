package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.service.SettingsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice
public class GlobalControllerAdvice {

    @Autowired
    private SettingsService settingsService;

    @ModelAttribute("globalAnnouncement")
    public String globalAnnouncement() {
        return settingsService.getSystemAnnouncement();
    }

    @ModelAttribute("globalShowSalary")
    public boolean globalShowSalary() {
        return settingsService.isShowSalary();
    }

    @ModelAttribute("globalOtpEnabled")
    public boolean globalOtpEnabled() {
        return settingsService.isOtpEnabled();
    }
}

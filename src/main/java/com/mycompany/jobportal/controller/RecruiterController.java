package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.Application;
import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.model.Recruiter;
import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.service.ApplicationService;
import com.mycompany.jobportal.service.JobService;
import com.mycompany.jobportal.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.util.List;

@Controller
@RequestMapping("/recruiter")
public class RecruiterController {

    @Autowired
    private JobService jobService;
    @Autowired
    private ApplicationService applicationService;
    @Autowired
    private UserService userService;
    @Autowired
    private com.mycompany.jobportal.service.SettingsService settingsService;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");

        // Guard: must be logged in as RECRUITER
        if (user == null || !"RECRUITER".equals(role)) {
            return "redirect:/login";
        }

        Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
        if (recruiter == null) {
            // Session has a user with RECRUITER role but no recruiter profile - data inconsistency
            session.invalidate();
            return "redirect:/login";
        }

        List<Job> myJobs = jobService.findJobsByRecruiter(recruiter.getId());
        if (myJobs == null) myJobs = new java.util.ArrayList<>();

        model.addAttribute("jobs", myJobs);
        model.addAttribute("recruiter", recruiter);

        // Compute stats for Chart.js
        long openJobs = myJobs.stream().filter(j -> "OPEN".equals(j.getStatus())).count();
        long closedJobs = myJobs.size() - openJobs;

        // Sum total applications across all jobs safely
        long totalApplications = 0;
        for (Job job : myJobs) {
            try {
                List<com.mycompany.jobportal.model.Application> apps = applicationService.getApplicationsForJob(job.getId());
                totalApplications += (apps != null ? apps.size() : 0);
            } catch (Exception e) {
                // If applications cannot be fetched for a job, skip (don't crash the whole dashboard)
            }
        }

        model.addAttribute("totalJobs", myJobs.size());
        model.addAttribute("openJobs", openJobs);
        model.addAttribute("closedJobs", closedJobs);
        model.addAttribute("totalApplications", totalApplications);

        return "recruiter_dashboard";
    }

    @GetMapping("/post-job")
    public String showPostJobForm(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"RECRUITER".equals(session.getAttribute("role"))) {
            return "redirect:/login";
        }
        return "post_job";
    }

    @PostMapping("/post-job")
    public String postJob(@ModelAttribute Job job, HttpSession session, RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"RECRUITER".equals(session.getAttribute("role"))) {
            return "redirect:/login";
        }

        Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
        if (recruiter == null) {
            ra.addFlashAttribute("error", "Recruiter profile not found. Please contact support.");
            return "redirect:/recruiter/dashboard";
        }
        
        // Subscription check: Free recruiters can only post limited jobs
        int limit = settingsService.getFreeJobLimit();
        List<Job> existingJobs = jobService.findJobsByRecruiter(recruiter.getId());
        if (!recruiter.isPremium() && existingJobs.size() >= limit) {
            ra.addFlashAttribute("error", "Free recruiters can only post " + limit + " job(s). Please upgrade to Premium!");
            return "redirect:/payment/pricing";
        }

        job.setRecruiter(recruiter);
        
        if (settingsService.isAutoApproveJobs()) {
            job.setStatus("OPEN");
        } else {
            job.setStatus("PENDING");
            ra.addFlashAttribute("info", "Your job has been submitted and is currently PENDING manual approval from an administrator.");
        }
        
        jobService.saveJob(job);
        
        if (settingsService.isAutoApproveJobs()) {
            ra.addFlashAttribute("success", "Job posted successfully!");
        }
        return "redirect:/recruiter/dashboard";
    }

    @GetMapping("/job/{id}/applications")
    public String viewApplications(@PathVariable("id") Long id, HttpSession session, Model model) {
        Job job = jobService.findJobById(id);
        if (job == null) return "redirect:/recruiter/dashboard";
        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";
        
        Recruiter recruiter = userService.findRecruiterByUserId(user.getId());
        if (recruiter == null || !job.getRecruiter().getId().equals(recruiter.getId())) {
            return "redirect:/recruiter/dashboard";
        }
        List<Application> applications = applicationService.getApplicationsForJob(id);
        model.addAttribute("applications", applications);
        model.addAttribute("job", job);
        return "view_applications";
    }

    @PostMapping("/application/{id}/status")
    public String updateStatus(@PathVariable("id") Long id,
                               @RequestParam("status") String status,
                               @RequestParam("jobId") Long jobId,
                               HttpSession session) {
        applicationService.updateApplicationStatus(id, status);
        return "redirect:/recruiter/job/" + jobId + "/applications";
    }

    @PostMapping("/close-job/{id}")
    public String closeJob(@PathVariable("id") Long id, HttpSession session, RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        if (user == null) return "redirect:/login";

        Job job = jobService.findJobById(id);
        Recruiter recruiter = userService.findRecruiterByUserId(user.getId());

        if (job != null && recruiter != null && job.getRecruiter().getId().equals(recruiter.getId())) {
            jobService.closeJob(id);
            ra.addFlashAttribute("success", "Job closed successfully!");
        } else {
            ra.addFlashAttribute("error", "Unauthorized action or job not found.");
        }
        return "redirect:/recruiter/dashboard";
    }
}

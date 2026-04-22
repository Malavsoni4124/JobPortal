package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.Application;
import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.model.SavedJob;
import com.mycompany.jobportal.model.User;
import com.mycompany.jobportal.service.ApplicationService;
import com.mycompany.jobportal.service.JobService;
import com.mycompany.jobportal.service.SavedJobService;
import com.mycompany.jobportal.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired private ApplicationService applicationService;
    @Autowired private JobService jobService;
    @Autowired private UserService userService;
    @Autowired private SavedJobService savedJobService;
    @Autowired private com.mycompany.jobportal.service.SettingsService settingsService;

    @GetMapping("/dashboard")
    public String userDashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        List<Application> myApplications = applicationService.getApplicationsByUser(user.getId());
        model.addAttribute("applications", myApplications);
        return "user_dashboard";
    }

    @PostMapping("/apply/{jobId}")
    public String applyForJob(@PathVariable("jobId") Long jobId,
                              @RequestParam("resumeUrl") String resumeUrl,
                              @RequestParam("coverLetter") String coverLetter,
                              HttpSession session,
                              RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"USER".equals(user.getRole())) {
             ra.addFlashAttribute("error", "You must be logged in as a candidate to apply.");
             return "redirect:/login";
        }
        Job job = jobService.findJobById(jobId);
        if (job == null) return "redirect:/jobs";

        if (settingsService.isForceResumeUpload() && (resumeUrl == null || resumeUrl.trim().isEmpty())) {
            ra.addFlashAttribute("error", "Error: A valid Resume URL is required by the Platform Administrator.");
            return "redirect:/job/" + jobId;
        }

        try {
            Application app = new Application();
            app.setUser(user);
            app.setJob(job);
            app.setResumeUrl(resumeUrl);
            app.setCoverLetter(coverLetter);
            app.setStatus("APPLIED");
            applicationService.applyForJob(app);
            ra.addFlashAttribute("success", "Successfully applied for " + job.getTitle() + "!");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/user/dashboard";
    }

    // ─── Profile ─────────────────────────────────────────────────────────────

    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        // Reload from DB to get latest data
        User freshUser = userService.findById(user.getId());
        model.addAttribute("profile", freshUser);
        return "user_profile";
    }

    @PostMapping("/profile")
    public String updateProfile(@RequestParam("name") String name,
                                @RequestParam(value = "phone", required = false) String phone,
                                @RequestParam(value = "bio", required = false) String bio,
                                @RequestParam(value = "linkedinUrl", required = false) String linkedinUrl,
                                HttpSession session,
                                RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        User freshUser = userService.findById(user.getId());

        freshUser.setName(name);
        freshUser.setPhone(phone);
        freshUser.setBio(bio);
        freshUser.setLinkedinUrl(linkedinUrl);
        userService.updateUser(freshUser);

        // Update session with new data
        session.setAttribute("user", freshUser);
        ra.addFlashAttribute("success", "Profile updated successfully!");
        return "redirect:/user/profile";
    }

    @PostMapping("/upload-resume")
    public String uploadResume(@RequestParam("resumeFile") MultipartFile file,
                               HttpSession session,
                               RedirectAttributes ra) {
        if (file.isEmpty()) {
            ra.addFlashAttribute("error", "Please select a file to upload.");
            return "redirect:/user/profile";
        }

        // Validate file type
        String contentType = file.getContentType();
        if (contentType == null || (!contentType.equals("application/pdf")
                && !contentType.equals("application/msword")
                && !contentType.equals("application/vnd.openxmlformats-officedocument.wordprocessingml.document"))) {
            ra.addFlashAttribute("error", "Only PDF and Word documents are accepted.");
            return "redirect:/user/profile";
        }

        // Validate file size (max 5MB)
        if (file.getSize() > 5 * 1024 * 1024) {
            ra.addFlashAttribute("error", "File size must be under 5MB.");
            return "redirect:/user/profile";
        }

        try {
            User user = (User) session.getAttribute("user");
            String uploadDir = System.getProperty("catalina.base") + "/uploads/resumes/";
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdirs();

            String fileName = user.getId() + "_" + UUID.randomUUID() + "_" + file.getOriginalFilename();
            File dest = new File(uploadDir + fileName);
            file.transferTo(dest);

            User freshUser = userService.findById(user.getId());
            freshUser.setResumePath(fileName);
            userService.updateUser(freshUser);
            session.setAttribute("user", freshUser);

            ra.addFlashAttribute("success", "Resume uploaded successfully!");
        } catch (IOException e) {
            ra.addFlashAttribute("error", "Failed to upload resume: " + e.getMessage());
        }

        return "redirect:/user/profile";
    }

    // ─── Saved Jobs ──────────────────────────────────────────────────────────

    @GetMapping("/saved-jobs")
    public String savedJobs(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        List<SavedJob> saved = savedJobService.getSavedJobs(user.getId());
        model.addAttribute("savedJobs", saved);
        return "saved_jobs";
    }

    @PostMapping("/save-job/{jobId}")
    public String saveJob(@PathVariable("jobId") Long jobId,
                          HttpSession session,
                          RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        Job job = jobService.findJobById(jobId);
        if (job == null) return "redirect:/jobs";

        try {
            savedJobService.saveJob(user, job);
            ra.addFlashAttribute("success", "Job saved!");
        } catch (RuntimeException e) {
            ra.addFlashAttribute("info", e.getMessage());
        }
        return "redirect:/job/" + jobId;
    }

    @PostMapping("/unsave-job/{jobId}")
    public String unsaveJob(@PathVariable("jobId") Long jobId,
                            HttpSession session,
                            RedirectAttributes ra) {
        User user = (User) session.getAttribute("user");
        savedJobService.unsaveJob(user.getId(), jobId);
        ra.addFlashAttribute("success", "Job removed from saved list.");
        return "redirect:/user/saved-jobs";
    }
}

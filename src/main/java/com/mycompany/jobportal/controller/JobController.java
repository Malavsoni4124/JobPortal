package com.mycompany.jobportal.controller;

import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class JobController {

    @Autowired private JobService jobService;
    @Autowired private com.mycompany.jobportal.service.AdminService adminService;

    private static final int PAGE_SIZE = 10;

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("pageTitle", "JobPortal | Hire & Get Hired Worldwide");
        List<Job> latestJobs = jobService.findTopOpenJobs(6);
        model.addAttribute("jobs", latestJobs);
        model.addAttribute("stats", adminService.getDashboardStats());
        return "home";
    }

    @GetMapping("/jobs")
    public String searchJobs(@RequestParam(value = "keyword", required = false) String keyword,
                             @RequestParam(value = "location", required = false) String location,
                             @RequestParam(value = "page", required = false, defaultValue = "0") int page,
                             Model model) {

        boolean isSearch = (keyword != null && !keyword.trim().isEmpty())
                        || (location != null && !location.trim().isEmpty());

        List<Job> jobs;
        long totalJobs;
        int totalPages;

        if (isSearch) {
            jobs = jobService.searchJobs(keyword, location);
            totalJobs = jobs.size();
            totalPages = 1; // search results are not paginated yet
        } else {
            jobs = jobService.findAllOpenJobsPaginated(page, PAGE_SIZE);
            totalJobs = jobService.countOpenJobs();
            totalPages = (int) Math.ceil((double) totalJobs / PAGE_SIZE);
        }

        model.addAttribute("jobs", jobs);
        model.addAttribute("keyword", keyword);
        model.addAttribute("location", location);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("totalJobs", totalJobs);
        return "jobs";
    }

    @GetMapping("/job/{id}")
    public String viewJob(@PathVariable("id") Long id, Model model) {
        Job job = jobService.findJobById(id);
        if (job == null) {
            return "redirect:/jobs";
        }
        model.addAttribute("job", job);
        return "job_details";
    }
}

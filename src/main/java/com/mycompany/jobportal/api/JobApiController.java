package com.mycompany.jobportal.api;

import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/jobs")
@CrossOrigin(origins = "*") // For mobile apps / SPA
public class JobApiController {

    @Autowired
    private JobService jobService;

    @GetMapping
    public ResponseEntity<List<Job>> getAllJobs(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        List<Job> jobs = jobService.findAllOpenJobsPaginated(page, size);
        return ResponseEntity.ok(jobs);
    }

    @GetMapping("/search")
    public ResponseEntity<List<Job>> searchJobs(
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) String location,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        
        List<Job> jobs;
        if ((keyword == null || keyword.isEmpty()) && (location == null || location.isEmpty())) {
            jobs = jobService.findAllOpenJobsPaginated(page, size);
        } else {
            // Note: JobDAO searchJobs doesn't natively support pagination yet.
            // Using existing signature.
            jobs = jobService.searchJobs(keyword != null ? keyword : "", location != null ? location : "");
        }
        return ResponseEntity.ok(jobs);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Job> getJobById(@PathVariable Long id) {
        Job job = jobService.findJobById(id);
        if (job == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(job);
    }
}

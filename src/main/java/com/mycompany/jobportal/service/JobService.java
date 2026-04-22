package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.JobDAO;
import com.mycompany.jobportal.model.Job;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class JobService {

    @Autowired
    private JobDAO jobDAO;

    public void saveJob(Job job) {
        jobDAO.save(job);
    }

    public Job findJobById(Long id) {
        return jobDAO.findById(id).orElse(null);
    }

    public List<Job> findAllOpenJobs() {
        return jobDAO.findAllOpenJobs();
    }

    public List<Job> findAllPendingJobs() {
        return jobDAO.findAllPendingJobs();
    }

    public List<Job> findAllOpenJobsPaginated(int page, int size) {
        return jobDAO.findAllOpenJobsPaginated(page, size);
    }

    public long countOpenJobs() {
        return jobDAO.countOpenJobs();
    }

    public List<Job> findTopOpenJobs(int n) {
        return jobDAO.findTopNOpenJobs(n);
    }

    public List<Job> searchJobs(String keyword, String location) {
        return jobDAO.searchJobs(keyword, location);
    }
    
    public List<Job> findJobsByRecruiter(Long recruiterId) {
        return jobDAO.findByRecruiterId(recruiterId);
    }
    
    public void closeJob(Long id) {
        Job job = jobDAO.findById(id).orElse(null);
        if(job != null) {
            job.setStatus("CLOSED");
            jobDAO.save(job);
        }
    }
}

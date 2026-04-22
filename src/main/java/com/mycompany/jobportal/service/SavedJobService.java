package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.SavedJobDAO;
import com.mycompany.jobportal.model.Job;
import com.mycompany.jobportal.model.SavedJob;
import com.mycompany.jobportal.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class SavedJobService {

    @Autowired
    private SavedJobDAO savedJobDAO;

    public void saveJob(User user, Job job) {
        if (savedJobDAO.existsByUserIdAndJobId(user.getId(), job.getId())) {
            throw new RuntimeException("Job is already saved.");
        }
        SavedJob sj = new SavedJob();
        sj.setUser(user);
        sj.setJob(job);
        savedJobDAO.save(sj);
    }

    public void unsaveJob(Long userId, Long jobId) {
        savedJobDAO.deleteByUserAndJob(userId, jobId);
    }

    public List<SavedJob> getSavedJobs(Long userId) {
        return savedJobDAO.findByUserId(userId);
    }

    public boolean isJobSaved(Long userId, Long jobId) {
        return savedJobDAO.existsByUserIdAndJobId(userId, jobId);
    }
}

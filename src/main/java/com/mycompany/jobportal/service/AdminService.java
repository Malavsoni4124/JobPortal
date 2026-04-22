package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.AdminDAO;
import com.mycompany.jobportal.dao.JobDAO;
import com.mycompany.jobportal.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
@Transactional
public class AdminService {

    @Autowired private AdminDAO adminDAO;

    public Map<String, Long> getDashboardStats() {
        Map<String, Long> stats = new HashMap<>();
        stats.put("totalUsers", adminDAO.countUsers());
        stats.put("totalCandidates", adminDAO.countCandidates());
        stats.put("totalRecruiters", adminDAO.countRecruiters());
        stats.put("totalJobs", adminDAO.countJobs());
        stats.put("openJobs", adminDAO.countOpenJobs());
        stats.put("totalApplications", adminDAO.countApplications());
        return stats;
    }

    public List<User> getAllUsers() {
        return adminDAO.findAllUsers();
    }

    public void deleteUser(Long userId) {
        adminDAO.deleteUser(userId);
    }
}

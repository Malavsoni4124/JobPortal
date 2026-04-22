package com.mycompany.jobportal.service;

import com.mycompany.jobportal.dao.ApplicationDAO;
import com.mycompany.jobportal.dao.StatusHistoryDAO;
import com.mycompany.jobportal.model.Application;
import com.mycompany.jobportal.model.StatusHistory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Random;

@Service
@Transactional
public class ApplicationService {

    @Autowired
    private ApplicationDAO applicationDAO;

    @Autowired
    private StatusHistoryDAO statusHistoryDAO;

    @Autowired
    private EmailService emailService;

    @Autowired
    private SimpMessagingTemplate messagingTemplate;

    @Autowired
    private com.mycompany.jobportal.service.SettingsService settingsService;

    public void applyForJob(Application application) {
        // Check for duplicate application
        if (applicationDAO.existsByUserIdAndJobId(
                application.getUser().getId(), application.getJob().getId())) {
            throw new RuntimeException("You have already applied to this job.");
        }
        
        // Simulate AI ATS Match Scoring if enabled in Platform Settings
        if (settingsService.isAiEngineEnabled()) {
            int aiScore = new Random().nextInt(50) + 50; 
            application.setAiMatchScore(aiScore);
        } else {
            application.setAiMatchScore(null);
        }
        
        applicationDAO.save(application);
    }

    public List<Application> getApplicationsByUser(Long userId) {
        return applicationDAO.findByUserId(userId);
    }

    public List<Application> getApplicationsForJob(Long jobId) {
        List<Application> apps = applicationDAO.findByJobId(jobId);
        if (apps == null) return new java.util.ArrayList<>();
        
        // Sort by AI Match Score descending for the Recruiter list
        apps.sort((a,b) -> {
            Integer scoreA = a.getAiMatchScore() != null ? a.getAiMatchScore() : 0;
            Integer scoreB = b.getAiMatchScore() != null ? b.getAiMatchScore() : 0;
            return scoreB.compareTo(scoreA);
        });
        return apps;
    }
    
    public void updateApplicationStatus(Long applicationId, String status) {
        Application app = applicationDAO.findById(applicationId);
        if(app != null) {
            String oldStatus = app.getStatus();
            app.setStatus(status);
            applicationDAO.save(app);

            // Record status change history
            StatusHistory history = new StatusHistory();
            history.setApplication(app);
            history.setOldStatus(oldStatus);
            history.setNewStatus(status);
            history.setChangedBy("RECRUITER");
            statusHistoryDAO.save(history);

            // Send email notification about status change
            emailService.sendApplicationStatusEmail(
                app.getUser().getEmail(),
                app.getUser().getName(),
                app.getJob().getTitle(),
                status,
                app.getJob().getRecruiter().getCompanyName()
            );

            // Send real-time notification via WebSocket
            String notificationMessage = "Update on your application for " + app.getJob().getTitle() + ": Status changed to " + status;
            messagingTemplate.convertAndSend("/topic/user/" + app.getUser().getId(), notificationMessage);
        }
    }
}

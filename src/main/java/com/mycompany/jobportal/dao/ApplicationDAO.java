package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.Application;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ApplicationDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Application application) {
        if (application.getId() == null) {
            entityManager.persist(application);
        } else {
            entityManager.merge(application);
        }
    }

    public List<Application> findByUserId(Long userId) {
        return entityManager.createQuery("SELECT a FROM Application a JOIN FETCH a.job WHERE a.user.id = :userId ORDER BY a.appliedAt DESC", Application.class)
                .setParameter("userId", userId)
                .getResultList();
    }

    public List<Application> findByJobId(Long jobId) {
        return entityManager.createQuery("SELECT a FROM Application a JOIN FETCH a.user WHERE a.job.id = :jobId ORDER BY a.appliedAt DESC", Application.class)
                .setParameter("jobId", jobId)
                .getResultList();
    }
    
    public Application findById(Long id) {
        return entityManager.find(Application.class, id);
    }

    public boolean existsByUserIdAndJobId(Long userId, Long jobId) {
        Long count = entityManager.createQuery(
                "SELECT COUNT(a) FROM Application a WHERE a.user.id = :userId AND a.job.id = :jobId", Long.class)
                .setParameter("userId", userId)
                .setParameter("jobId", jobId)
                .getSingleResult();
        return count > 0;
    }
}

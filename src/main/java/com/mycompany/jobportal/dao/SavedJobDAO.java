package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.SavedJob;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class SavedJobDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(SavedJob savedJob) {
        entityManager.persist(savedJob);
    }

    public void delete(Long id) {
        SavedJob sj = entityManager.find(SavedJob.class, id);
        if (sj != null) entityManager.remove(sj);
    }

    public void deleteByUserAndJob(Long userId, Long jobId) {
        entityManager.createQuery(
                "DELETE FROM SavedJob s WHERE s.user.id = :userId AND s.job.id = :jobId")
                .setParameter("userId", userId)
                .setParameter("jobId", jobId)
                .executeUpdate();
    }

    public List<SavedJob> findByUserId(Long userId) {
        return entityManager.createQuery(
                "SELECT s FROM SavedJob s JOIN FETCH s.job WHERE s.user.id = :userId ORDER BY s.savedAt DESC", SavedJob.class)
                .setParameter("userId", userId)
                .getResultList();
    }

    public boolean existsByUserIdAndJobId(Long userId, Long jobId) {
        Long count = entityManager.createQuery(
                "SELECT COUNT(s) FROM SavedJob s WHERE s.user.id = :userId AND s.job.id = :jobId", Long.class)
                .setParameter("userId", userId)
                .setParameter("jobId", jobId)
                .getSingleResult();
        return count > 0;
    }
}

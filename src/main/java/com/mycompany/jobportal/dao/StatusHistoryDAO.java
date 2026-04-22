package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.StatusHistory;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class StatusHistoryDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(StatusHistory history) {
        entityManager.persist(history);
    }

    public List<StatusHistory> findByApplicationId(Long applicationId) {
        return entityManager.createQuery(
                "SELECT h FROM StatusHistory h WHERE h.application.id = :appId ORDER BY h.changedAt DESC",
                StatusHistory.class)
                .setParameter("appId", applicationId)
                .getResultList();
    }
}

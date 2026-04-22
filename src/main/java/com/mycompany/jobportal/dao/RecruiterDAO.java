package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.Recruiter;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public class RecruiterDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Recruiter recruiter) {
        if (recruiter.getId() == null) {
            entityManager.persist(recruiter);
        } else {
            entityManager.merge(recruiter);
        }
    }

    public Optional<Recruiter> findById(Long id) {
        return Optional.ofNullable(entityManager.find(Recruiter.class, id));
    }

    public Optional<Recruiter> findByUserId(Long userId) {
        return entityManager.createQuery("SELECT r FROM Recruiter r WHERE r.user.id = :userId", Recruiter.class)
                .setParameter("userId", userId)
                .getResultStream()
                .findFirst();
    }
}

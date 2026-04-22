package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Extended DAO for admin-level user queries.
 */
@Repository
public class AdminDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public List<User> findAllUsers() {
        return entityManager.createQuery("SELECT u FROM User u ORDER BY u.createdAt DESC", User.class)
                .getResultList();
    }

    public long countUsers() {
        return entityManager.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
    }

    public long countRecruiters() {
        return entityManager.createQuery("SELECT COUNT(u) FROM User u WHERE u.role = 'RECRUITER'", Long.class).getSingleResult();
    }

    public long countCandidates() {
        return entityManager.createQuery("SELECT COUNT(u) FROM User u WHERE u.role = 'USER'", Long.class).getSingleResult();
    }

    public long countJobs() {
        return entityManager.createQuery("SELECT COUNT(j) FROM Job j", Long.class).getSingleResult();
    }

    public long countOpenJobs() {
        return entityManager.createQuery("SELECT COUNT(j) FROM Job j WHERE j.status = 'OPEN'", Long.class).getSingleResult();
    }

    public long countApplications() {
        return entityManager.createQuery("SELECT COUNT(a) FROM Application a", Long.class).getSingleResult();
    }

    public void deleteUser(Long userId) {
        User user = entityManager.find(User.class, userId);
        if (user != null) entityManager.remove(user);
    }
}

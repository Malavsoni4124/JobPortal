package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.Job;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class JobDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Job job) {
        if (job.getId() == null) {
            entityManager.persist(job);
        } else {
            entityManager.merge(job);
        }
    }

    public Optional<Job> findById(Long id) {
        return Optional.ofNullable(entityManager.find(Job.class, id));
    }

    public List<Job> findAllOpenJobs() {
        return entityManager.createQuery("SELECT j FROM Job j WHERE j.status = 'OPEN' ORDER BY j.postedAt DESC", Job.class)
                .getResultList();
    }

    public List<Job> findAllPendingJobs() {
        return entityManager.createQuery("SELECT j FROM Job j WHERE j.status = 'PENDING' ORDER BY j.postedAt ASC", Job.class)
                .getResultList();
    }

    public List<Job> findAllOpenJobsPaginated(int page, int size) {
        return entityManager.createQuery("SELECT j FROM Job j WHERE j.status = 'OPEN' ORDER BY j.postedAt DESC", Job.class)
                .setFirstResult(page * size)
                .setMaxResults(size)
                .getResultList();
    }

    public long countOpenJobs() {
        return entityManager.createQuery("SELECT COUNT(j) FROM Job j WHERE j.status = 'OPEN'", Long.class)
                .getSingleResult();
    }

    public List<Job> findTopNOpenJobs(int n) {
        return entityManager.createQuery("SELECT j FROM Job j WHERE j.status = 'OPEN' ORDER BY j.postedAt DESC", Job.class)
                .setMaxResults(n)
                .getResultList();
    }

    public List<Job> searchJobs(String keyword, String location) {
        String baseQuery = "SELECT j FROM Job j WHERE j.status = 'OPEN'";
        if (keyword != null && !keyword.trim().isEmpty()) {
            baseQuery += " AND (LOWER(j.title) LIKE :keyword OR LOWER(j.description) LIKE :keyword)";
        }
        if (location != null && !location.trim().isEmpty()) {
             baseQuery += " AND LOWER(j.location) LIKE :location";
        }
        baseQuery += " ORDER BY j.postedAt DESC";

        var query = entityManager.createQuery(baseQuery, Job.class);
        if (keyword != null && !keyword.trim().isEmpty()) {
            query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
        }
        if (location != null && !location.trim().isEmpty()) {
             query.setParameter("location", "%" + location.toLowerCase() + "%");
        }
        return query.getResultList();
    }
    
    public List<Job> findByRecruiterId(Long recruiterId) {
        return entityManager.createQuery("SELECT j FROM Job j WHERE j.recruiter.id = :recruiterId ORDER BY j.postedAt DESC", Job.class)
                .setParameter("recruiterId", recruiterId)
                .getResultList();
    }
}

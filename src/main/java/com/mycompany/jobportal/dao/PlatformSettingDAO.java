package com.mycompany.jobportal.dao;

import com.mycompany.jobportal.model.PlatformSetting;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class PlatformSettingDAO {

    @PersistenceContext
    private EntityManager entityManager;

    public Optional<PlatformSetting> findByKey(String key) {
        PlatformSetting setting = entityManager.find(PlatformSetting.class, key);
        return Optional.ofNullable(setting);
    }

    public List<PlatformSetting> findAll() {
        return entityManager.createQuery("SELECT s FROM PlatformSetting s", PlatformSetting.class)
                .getResultList();
    }

    public void save(PlatformSetting setting) {
        if (entityManager.find(PlatformSetting.class, setting.getSettingKey()) == null) {
            entityManager.persist(setting);
        } else {
            entityManager.merge(setting);
        }
    }
}

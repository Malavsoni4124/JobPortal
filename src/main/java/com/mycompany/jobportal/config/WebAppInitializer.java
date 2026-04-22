package com.mycompany.jobportal.config;

import jakarta.servlet.Filter;
import jakarta.servlet.MultipartConfigElement;
import org.springframework.orm.jpa.support.OpenEntityManagerInViewFilter;
import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class WebAppInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

    @Override
    protected Class<?>[] getRootConfigClasses() {
        return new Class[] { AppConfig.class };
    }

    @Override
    protected Class<?>[] getServletConfigClasses() {
        return new Class[] { WebMvcConfig.class };
    }

    @Override
    protected String[] getServletMappings() {
        return new String[] { "/" };
    }

    /**
     * OpenEntityManagerInViewFilter keeps the JPA EntityManager/Hibernate session open
     * for the entire request lifecycle — including JSP rendering.
     * This prevents LazyInitializationException when a JSP accesses a lazy-loaded property
     * after the service @Transactional boundary has closed its own transaction.
     */
    @Override
    protected Filter[] getServletFilters() {
        return new Filter[] { new OpenEntityManagerInViewFilter() };
    }

    @Override
    protected void customizeRegistration(jakarta.servlet.ServletRegistration.Dynamic registration) {
        // Max file size 10MB, max request size 10MB, threshold 0 (always write to disk)
        registration.setMultipartConfig(new MultipartConfigElement("",
                10 * 1024 * 1024, 10 * 1024 * 1024, 0));
    }
}

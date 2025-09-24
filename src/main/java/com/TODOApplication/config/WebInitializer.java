package com.TODOApplication.config;

import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class WebInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

    @Override
    protected Class<?>[] getRootConfigClasses() {
        // register global beans (JPA, services, repositories)
        return null;
    }

    @Override
    protected Class<?>[] getServletConfigClasses() {
        // not using a separate servlet-specific config
        return  new Class[] {ApplicationConfig.class};    }

    @Override
    protected String[] getServletMappings() {
        return new String[] {"/"};
    }
}

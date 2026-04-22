package com.mycompany.jobportal.controller;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.NoHandlerFoundException;

/**
 * Catches unhandled exceptions across ALL controllers and renders
 * a user-friendly error page instead of raw Tomcat stack traces.
 */
@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(NoHandlerFoundException.class)
    public ModelAndView handle404(NoHandlerFoundException ex) {
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorCode", "404");
        mav.addObject("errorTitle", "Page Not Found");
        mav.addObject("errorMessage", "The page you are looking for doesn't exist or has been moved.");
        return mav;
    }

    @ExceptionHandler(Exception.class)
    public ModelAndView handleAll(Exception ex) {
        ModelAndView mav = new ModelAndView("error");
        mav.addObject("errorCode", "500");
        mav.addObject("errorTitle", "Something Went Wrong");
        mav.addObject("errorMessage", ex.toString() + " | " + (ex.getStackTrace().length > 0 ? ex.getStackTrace()[0].toString() : ""));
        ex.printStackTrace();
        return mav;
    }
}

package com.ip302.assignment.service;
import com.ip302.assignment.model.*;
import java.util.ArrayList;
import java.util.List;

public class ValidationService {

    // Now returns List<String> as your AuthServlet expects
    public List<String> validateRegistration(User user, String confirmPassword) {
        List<String> errors = new ArrayList<>();
        
        if (user.getStudentNumber() == null || user.getStudentNumber().trim().isEmpty()) {
            errors.add("Student number is required");
        }
        if (user.getFullName() == null || user.getFullName().trim().isEmpty()) {
            errors.add("Full name is required");
        }
        if (user.getEmail() == null || !user.getEmail().contains("@")) {
            errors.add("Valid email is required");
        }
        if (user.getPassword() == null || user.getPassword().length() < 4) {
            errors.add("Password must be at least 4 characters");
        }
        if (!user.getPassword().equals(confirmPassword)) {
            errors.add("Passwords do not match");
        }
        return errors; // empty list = valid
    }

    public boolean validateUser(User user) {
        if (user == null) return false;
        if (user.getStudentNumber() == null || user.getStudentNumber().isEmpty()) return false;
        if (user.getPassword() == null || user.getPassword().length() < 3) return false;
        return true;
    }

    public boolean validateApplication(Application app) {
        if (app == null) return false;
        if (app.getCoverLetter() != null && !app.getCoverLetter().isEmpty() && app.getCoverLetter().length() < 10) {
            return false;
        }
        return true;
    }
}
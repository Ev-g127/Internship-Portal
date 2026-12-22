package com.ip302.assignment.service;
import com.ip302.assignment.model.User;
import com.ip302.assignment.repository.ApplicationRepository;

public class AuthenticationService {
    private ApplicationRepository repository = ApplicationRepository.getInstance();
    public User authenticate(String username, String password) {
        User user = repository.findUserByStudentNumber(username);
        if (user != null && user.getPassword().equals(password)) return user;
        return null;
    }
}
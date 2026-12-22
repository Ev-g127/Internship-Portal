package com.ip302.assignment.controller;

import com.ip302.assignment.model.User;
import com.ip302.assignment.repository.ApplicationRepository;
import com.ip302.assignment.service.ValidationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AuthServlet", urlPatterns = {"/login", "/register", "/logout"})
public class AuthServlet extends HttpServlet {

    private final ApplicationRepository repository = ApplicationRepository.getInstance();
    private final ValidationService validationService = new ValidationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        
        if ("/logout".equals(path)) {
            HttpSession session = req.getSession(false);
            if (session != null) session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        if ("/register".equals(path)) {
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if ("/login".equals(path)) {
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }
        req.getRequestDispatcher("/index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/register".equals(path)) {
            handleRegister(req, resp);
        } else if ("/login".equals(path)) {
            handleLogin(req, resp);
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        try {
            String studentNumber = req.getParameter("studentNumber");
            String fullName = req.getParameter("fullName");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String confirmPassword = req.getParameter("confirmPassword");

            // FIX: set role properly - default STUDENT, email contains admin?
            String role = "STUDENT";
            if (studentNumber != null && studentNumber.equalsIgnoreCase("admin")) {
                role = "ADMIN";
            }

            User user = new User(studentNumber, studentNumber, password, fullName, email, role);
            List<String> errors = validationService.validateRegistration(user, confirmPassword);
            
            if (!errors.isEmpty()) {
                req.getSession().setAttribute("errors", errors);
                resp.sendRedirect(req.getContextPath() + "/register");
                return;
            }
            if (repository.findUserByStudentNumber(studentNumber) != null) {
                req.getSession().setAttribute("error", "Student number already exists");
                resp.sendRedirect(req.getContextPath() + "/register");
                return;
            }
            repository.saveUser(user);
            req.getSession().setAttribute("success", "Registration successful! Please login.");
            resp.sendRedirect(req.getContextPath() + "/login");

        } catch (Exception e) { 
            e.printStackTrace(); 
            req.getSession().setAttribute("error", "Registration error: " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/register");
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            String username = req.getParameter("username");
            if (username == null || username.trim().isEmpty()) {
                username = req.getParameter("studentNumber");
            }
            String password = req.getParameter("password");

            if (username == null || username.trim().isEmpty() || password == null) {
                req.getSession().setAttribute("error", "Username and password required");
                resp.sendRedirect(req.getContextPath() + "/login");
                return;
            }

            User user = repository.findUserByUsername(username);
            if (user == null) {
                user = repository.findUserByStudentNumber(username);
            }

            if (user != null && password.equals(user.getPassword())) {
                HttpSession session = req.getSession(true);
                session.setAttribute("user", user);
                session.setAttribute("role", user.getRole());

                if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                    resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/student/dashboard");
                }
            } else {
                req.getSession().setAttribute("error", "Invalid username or password");
                resp.sendRedirect(req.getContextPath() + "/login");
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
            req.getSession().setAttribute("error", "Login error: " + e.getMessage());
            resp.sendRedirect(req.getContextPath() + "/login");
        }
    }
}
package com.ip302.assignment.controller;

import com.ip302.assignment.model.Application;
import com.ip302.assignment.model.User;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/applications")
public class StudentApplicationServlet extends HttpServlet {
    
    private final ApplicationRepository repo = ApplicationRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            return;
        }

        List<Application> apps = repo.getApplicationsByStudent(user.getUsername());
        req.setAttribute("applications", apps);
        req.setAttribute("myApplications", apps); // both names for compatibility
        
        req.getRequestDispatcher("/WEB-INF/views/student/applications.jsp").forward(req, resp);
    }
}
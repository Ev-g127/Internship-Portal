package com.ip302.assignment.controller;

import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/applications", "/admin/admin-applications"})
public class AdminApplicationsServlet extends HttpServlet {
    
    private final ApplicationRepository repo = ApplicationRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        // Support both ?status=PENDING and filter
        String status = req.getParameter("status");
        if (status == null) status = req.getParameter("filter");
        
        if (status != null && !status.equalsIgnoreCase("ALL") && !status.isBlank()) {
            req.setAttribute("applications", repo.getApplicationsByStatus(status.toUpperCase()));
            req.setAttribute("filter", status.toUpperCase());
        } else {
            req.setAttribute("applications", repo.getAllApplications());
            req.setAttribute("filter", "ALL");
        }

        req.getRequestDispatcher("/WEB-INF/views/admin/applications.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");
        String status = req.getParameter("status");
        if (id != null && status != null) {
            repo.updateStatus(id, status);
            req.getSession().setAttribute("success", "Status updated to " + status);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/applications");
    }
}
package com.ip302.assignment.controller;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final ApplicationRepository repo = ApplicationRepository.getInstance();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.setAttribute("totalInternships", repo.getAllInternships().size());
        req.setAttribute("totalApplications", repo.getAllApplications().size());
        req.setAttribute("pendingCount", repo.getApplicationsByStatus("PENDING").size());
        req.setAttribute("recentApplications", repo.getAllApplications());
        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }
}
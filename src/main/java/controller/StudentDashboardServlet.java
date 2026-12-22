package com.ip302.assignment.controller;
import com.ip302.assignment.model.User;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/student/dashboard")
public class StudentDashboardServlet extends HttpServlet {
    private final ApplicationRepository repo = ApplicationRepository.getInstance();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User user = (User) session.getAttribute("user");
        req.setAttribute("internships", repo.getAllInternships());
        req.setAttribute("myApplications", repo.getApplicationsByStudent(user.getUsername()));
        req.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(req, resp);
    }
}
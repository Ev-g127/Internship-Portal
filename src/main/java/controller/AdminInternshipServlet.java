package com.ip302.assignment.controller;
import com.ip302.assignment.model.Internship;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.UUID;
@WebServlet(urlPatterns = {"/admin/internships", "/admin/internships/*"})
public class AdminInternshipServlet extends HttpServlet {
    private final ApplicationRepository repo = ApplicationRepository.getInstance();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("internships", repo.getAllInternships());
        req.getRequestDispatcher("/WEB-INF/views/admin/internships.jsp").forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("delete".equals(req.getParameter("action"))) {
            repo.deleteInternship(req.getParameter("id"));
        } else {
            String title = req.getParameter("title");
            String company = req.getParameter("company");
            String location = req.getParameter("location");
            String desc = req.getParameter("description");
            String reqs = req.getParameter("requirements");
            if (title != null && !title.isBlank()) {
                Internship i = new Internship(UUID.randomUUID().toString(), title, company, location, desc, reqs);
                repo.saveInternship(i);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/internships");
    }
}
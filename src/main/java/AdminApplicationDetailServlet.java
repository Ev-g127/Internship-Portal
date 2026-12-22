package com.ip302.assignment.controller;

import com.ip302.assignment.model.Application;
import com.ip302.assignment.model.User;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/application-detail")
public class AdminApplicationDetailServlet extends HttpServlet {
    
    private final ApplicationRepository repo = ApplicationRepository.getInstance();

    private boolean isAdmin(HttpSession session){
        if(session == null) return false;
        // support both ways: role attribute OR user object
        String role = (String) session.getAttribute("role");
        if("ADMIN".equalsIgnoreCase(role)) return true;
        User u = (User) session.getAttribute("user");
        return u != null && "ADMIN".equalsIgnoreCase(u.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (!isAdmin(req.getSession(false))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String id = req.getParameter("id");
        if (id == null) {
            resp.sendRedirect(req.getContextPath() + "/admin/applications");
            return;
        }
        Application app = repo.getApplicationById(id);
        if (app == null) {
            req.getSession().setAttribute("error", "Application not found");
            resp.sendRedirect(req.getContextPath() + "/admin/applications");
            return;
        }
        req.setAttribute("application", app);
        req.getRequestDispatcher("/WEB-INF/views/admin/application-detail.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (!isAdmin(req.getSession(false))) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        String id = req.getParameter("id");
        String status = req.getParameter("status");
        String feedback = req.getParameter("feedback");
        
        System.out.println("UPDATE APP: id=" + id + " status=" + status);
        
        if (id != null && status != null) {
            Application app = repo.getApplicationById(id);
            if (app != null) {
                app.setStatus(status.toUpperCase().trim());
                app.setAdminFeedback(feedback != null ? feedback : "");
                repo.saveApplication(app); // your save replaces existing, that's perfect
                req.getSession().setAttribute("success", "Application " + status + " successfully");
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/applications");
    }
}
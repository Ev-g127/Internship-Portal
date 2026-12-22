package com.ip302.assignment.controller;
import com.ip302.assignment.model.*;
import com.ip302.assignment.repository.ApplicationRepository;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.time.LocalDate;
import java.util.UUID;

@WebServlet("/student/apply")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class ApplyServlet extends HttpServlet {
    private final ApplicationRepository repo = ApplicationRepository.getInstance();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String internshipId = req.getParameter("internshipId");
        Internship internship = repo.getInternshipById(internshipId);
        if (internship == null) {
            resp.sendRedirect(req.getContextPath() + "/student/internships");
            return;
        }
        req.setAttribute("internship", internship);
        req.getRequestDispatcher("/WEB-INF/views/student/apply.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User user = (User) session.getAttribute("user");
        String internshipId = req.getParameter("internshipId");
        String coverLetter = req.getParameter("coverLetter");
        Part filePart = req.getPart("cvFile"); // <--- NEW

        Internship internship = repo.getInternshipById(internshipId);
        if (internship == null) {
            resp.sendRedirect(req.getContextPath() + "/student/internships");
            return;
        }

        boolean alreadyApplied = repo.getApplicationsByStudent(user.getUsername()).stream().anyMatch(a -> a.getInternshipId().equals(internshipId));
        if (alreadyApplied) {
            req.getSession().setAttribute("error", "Already applied");
            resp.sendRedirect(req.getContextPath() + "/student/applications");
            return;
        }

        // --- HANDLE CV UPLOAD ---
        String originalFileName = null;
        String savedPath = null;
        if (filePart != null && filePart.getSize() > 0) {
            originalFileName = filePart.getSubmittedFileName();
            if (!originalFileName.toLowerCase().endsWith(".pdf")) {
                req.setAttribute("error", "Only PDF allowed");
                req.setAttribute("internship", internship);
                req.getRequestDispatcher("/WEB-INF/views/student/apply.jsp").forward(req, resp);
                return;
            }
            String uploadDir = getServletContext().getRealPath("") + File.separator + "uploads";
            File folder = new File(uploadDir);
            if (!folder.exists()) folder.mkdirs();

            String uniqueName = UUID.randomUUID() + "_" + originalFileName;
            filePart.write(uploadDir + File.separator + uniqueName);
            savedPath = "uploads/" + uniqueName;
        }

        Application app = new Application();
        app.setId(UUID.randomUUID().toString());
        app.setStudentNumber(user.getUsername());
        app.setStudentFullName(user.getFullName());
        app.setInternshipId(internship.getId());
        app.setInternshipTitle(internship.getTitle());
        app.setCompanyName(internship.getCompany());
        app.setStatus("PENDING");
        app.setCoverLetter(coverLetter != null ? coverLetter : "");
        app.setApplicationDate(LocalDate.now());
        app.setCvFileName(originalFileName);
        app.setCvPath(savedPath);

        repo.saveApplication(app);
        resp.sendRedirect(req.getContextPath() + "/student/applications");
    }
}
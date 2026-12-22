package com.ip302.assignment.repository;
import com.ip302.assignment.model.*;
import java.util.*;
import java.util.stream.Collectors;

public class ApplicationRepository {
    private static ApplicationRepository instance;
    private List<Internship> internships = new ArrayList<>();
    private List<Application> applications = new ArrayList<>();
    private List<User> users = new ArrayList<>();

    private ApplicationRepository() {
        internships.add(new Internship("1", "Java Developer Intern", "ABC Corp", "Durban", "Learn Java EE", "Java basics"));
        internships.add(new Internship("2", "Web Dev Intern", "Tech Solutions", "Remote", "Frontend work", "HTML/CSS/JS"));
        internships.add(new Internship("3", "Data Science Intern", "DataTech", "Cape Town", "Work with ML models", "Python, Statistics"));
        
        User admin = new User();
        admin.setUsername("admin");
        admin.setStudentNumber("admin");
        admin.setPassword("admin123");
        admin.setFullName("Administrator");
        admin.setRole("ADMIN");
        admin.setEmail("admin@portal.com");
        users.add(admin);
        
        User student = new User();
        student.setUsername("student1");
        student.setStudentNumber("student1");
        student.setPassword("student1");
        student.setFullName("John Doe");
        student.setRole("STUDENT");
        student.setEmail("john@test.com");
        users.add(student);
        
        User student2 = new User();
        student2.setUsername("student2");
        student2.setStudentNumber("student2");
        student2.setPassword("student2");
        student2.setFullName("Jane Smith");
        student2.setRole("STUDENT");
        student2.setEmail("jane@test.com");
        users.add(student2);
    }

    public static synchronized ApplicationRepository getInstance() {
        if (instance == null) instance = new ApplicationRepository();
        return instance;
    }

    // Internship methods
    public List<Internship> getAllInternships() { return internships; }
    public Internship getInternshipById(String id) { 
        if (id == null) return null;
        return internships.stream().filter(i -> i.getId().equals(id)).findFirst().orElse(null); 
    }
    public void saveInternship(Internship i) { internships.add(i); }
    public void deleteInternship(String id) { internships.removeIf(i -> i.getId().equals(id)); }

    // Application methods - FIXED AND ADDED
    public List<Application> getAllApplications() { return applications; }
    
    public Application getApplicationById(String id) {
        if (id == null) return null;
        return applications.stream().filter(a -> a.getId().equals(id)).findFirst().orElse(null);
    }
    
    public List<Application> getApplicationsByStatus(String status) {
        if (status == null) return applications;
        return applications.stream()
                .filter(a -> a.getStatus() != null && a.getStatus().equalsIgnoreCase(status))
                .collect(Collectors.toList());
    }
    
    public void saveApplication(Application app) { 
        // if exists, replace it (for update)
        Application existing = getApplicationById(app.getId());
        if (existing != null) {
            applications.remove(existing);
        }
        applications.add(app); 
    }
    
    public void updateApplication(Application app) {
        saveApplication(app);
    }

    public List<Application> getApplicationsByStudent(String username) {
        if (username == null) return new ArrayList<>();
        return applications.stream()
                .filter(a -> {
                    try {
                        return (a.getStudentUsername() != null && a.getStudentUsername().equals(username)) ||
                               (a.getStudentNumber() != null && a.getStudentNumber().equals(username));
                    } catch (Exception e) {
                        // fallback to studentNumber only if getStudentUsername doesn't exist
                        return a.getStudentNumber() != null && a.getStudentNumber().equals(username);
                    }
                })
                .collect(Collectors.toList());
    }
    
    public void updateStatus(String appId, String status) {
        Application app = getApplicationById(appId);
        if (app != null) {
            app.setStatus(status);
            saveApplication(app);
        }
    }

    // User methods
    public User findUserByStudentNumber(String studentNumber) {
        if (studentNumber == null) return null;
        return users.stream()
                .filter(u -> u.getStudentNumber() != null && u.getStudentNumber().equals(studentNumber))
                .findFirst()
                .orElse(null);
    }
    
    public User findUserByUsername(String username) {
        if (username == null) return null;
        return users.stream()
                .filter(u -> u.getUsername() != null && u.getUsername().equals(username))
                .findFirst()
                .orElse(null);
    }
    
    public void saveUser(User user) { 
        if (findUserByStudentNumber(user.getStudentNumber()) == null) {
            users.add(user); 
        }
    }
    
    public List<User> getAllUsers() { return users; }
}
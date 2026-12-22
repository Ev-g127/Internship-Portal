package com.ip302.assignment.model;

public class User {
    private String username; // = student number
    private String studentNumber;
    private String password;
    private String fullName;
    private String role;
    private String email;
    private String phone;
    private String course;

    public User() {}

    // 6-arg constructor that AuthServlet is calling
    public User(String username, String studentNumber, String password, String fullName, String email, String course) {
        this.username = username;
        this.studentNumber = studentNumber;
        this.password = password;
        this.fullName = fullName;
        this.role = "STUDENT";
        this.email = email;
        this.course = course;
    }

    public User(String username, String password, String fullName, String role, String email) {
        this.username = username;
        this.studentNumber = username;
        this.password = password;
        this.fullName = fullName;
        this.role = role;
        this.email = email;
    }

    public String getUsername() { return username; }
    public void setUsername(String u) { this.username = u; }
    public String getStudentNumber() { return studentNumber; }
    public void setStudentNumber(String s) { this.studentNumber = s; }
    public String getPassword() { return password; }
    public void setPassword(String p) { this.password = p; }
    public String getFullName() { return fullName; }
    public void setFullName(String f) { this.fullName = f; }
    public String getRole() { return role; }
    public void setRole(String r) { this.role = r; }
    public String getEmail() { return email; }
    public void setEmail(String e) { this.email = e; }
    public String getPhone() { return phone; }
    public void setPhone(String p) { this.phone = p; }
    public String getCourse() { return course; }
    public void setCourse(String c) { this.course = c; }
}
package com.ip302.assignment.model;
import java.time.LocalDate;

public class Application {
    private String id;
    private String studentUsername;
    private String studentNumber;
    private String studentFullName;
    private String internshipId;
    private String internshipTitle;
    private String companyName;
    private String status = "PENDING";
    private LocalDate applicationDate = LocalDate.now();
    private String coverLetter;
    private String adminFeedback;
    private String cvFileName;
    private String cvPath;

    public Application() {}
    public Application(String id, String studentUsername, String studentFullName, String internshipId, String internshipTitle, String companyName) {
        this.id=id; 
        this.studentUsername=studentUsername; 
        this.studentNumber=studentUsername;
        this.studentFullName=studentFullName; 
        this.internshipId=internshipId;
        this.internshipTitle=internshipTitle; 
        this.companyName=companyName;
    }

    public String getId(){return id;} 
    public void setId(String id){this.id=id;}
    
    public String getStudentUsername(){return studentUsername;} 
    public void setStudentUsername(String s){this.studentUsername=s; this.studentNumber=s;}
    
    public String getStudentNumber(){return studentNumber;} 
    public void setStudentNumber(String s){this.studentNumber=s; if(this.studentUsername==null) this.studentUsername=s;}
    
    public String getStudentFullName(){return studentFullName;} 
    public void setStudentFullName(String s){this.studentFullName=s;}
    
    public String getInternshipId(){return internshipId;} 
    public void setInternshipId(String s){this.internshipId=s;}
    
    public String getInternshipTitle(){return internshipTitle;} 
    public void setInternshipTitle(String s){this.internshipTitle=s;}
    
    public String getCompanyName(){return companyName;} 
    public void setCompanyName(String s){this.companyName=s;}
    
    public String getStatus(){return status;} 
    public void setStatus(String s){this.status=s;}
    
    public LocalDate getApplicationDate(){return applicationDate;} 
    public void setApplicationDate(LocalDate d){this.applicationDate=d;}
    
    public void setApplicationDate(String dateStr) {
        try { this.applicationDate = LocalDate.parse(dateStr); }
        catch (Exception e) { this.applicationDate = LocalDate.now(); }
    }
    
    public String getCoverLetter(){return coverLetter;} 
    public void setCoverLetter(String c){this.coverLetter=c;}
    
    public String getAdminFeedback(){return adminFeedback;} 
    public void setAdminFeedback(String f){this.adminFeedback=f;}

    public String getCvFileName(){return cvFileName;}
    public void setCvFileName(String f){this.cvFileName=f;}

    public String getCvPath(){return cvPath;}
    public void setCvPath(String p){this.cvPath=p;}
}
package com.ip302.assignment.model;
import java.time.LocalDate;
public class Internship {
    private String id; private String title; private String company; private String location; private String description; private String requirements; private LocalDate postedDate = LocalDate.now();
    public Internship() {}
    public Internship(String id, String title, String company, String location, String description, String requirements){
        this.id=id; this.title=title; this.company=company; this.location=location; this.description=description; this.requirements=requirements;
    }
    public String getId(){return id;} public void setId(String id){this.id=id;}
    public String getTitle(){return title;} public void setTitle(String t){this.title=t;}
    public String getCompany(){return company;} public void setCompany(String c){this.company=c;}
    public String getLocation(){return location;} public void setLocation(String l){this.location=l;}
    public String getDescription(){return description;} public void setDescription(String d){this.description=d;}
    public String getRequirements(){return requirements;} public void setRequirements(String r){this.requirements=r;}
    public LocalDate getPostedDate(){return postedDate;} public void setPostedDate(LocalDate d){this.postedDate=d;}
}
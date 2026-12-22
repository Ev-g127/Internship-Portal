package com.ip302.assignment.service;  // FIXED package

import jakarta.servlet.http.Part;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

public class ServletFileUploads {
    
    // This class seems to be a duplicate of FileUploadService
    // You can either delete this file or make it a utility class
    
    private static final String UPLOAD_DIR = "uploads";
    
    public static String saveFile(Part filePart, String uploadPath) throws Exception {
        String fileName = UUID.randomUUID().toString() + "_" + getFileName(filePart);
        Path filePath = Paths.get(uploadPath, fileName);
        Files.createDirectories(filePath.getParent());
        Files.write(filePath, filePart.getInputStream().readAllBytes());
        return fileName;
    }
    
    private static String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return null;
    }
}
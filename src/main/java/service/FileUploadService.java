package com.ip302.assignment.service;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.Part;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class FileUploadService {
    private static final long MAX_FILE_SIZE = 2 * 1024 * 1024; // 2 MB
    private static final List<String> ALLOWED_EXTENSIONS = List.of("pdf");

    private final String uploadPath;

    public FileUploadService(ServletContext context) {
        this.uploadPath = context.getRealPath("/uploads");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }
    }

    public record UploadResult(String fileName, String filePath, List<String> errors) {}

    public UploadResult handleFileUpload(HttpServletRequest request) {
        List<String> errors = new ArrayList<>();
        String fileName = null;
        String filePath = null;

        try {
            // Get the file part from the request
            Part filePart = request.getPart("cvFile");
            
            if (filePart == null || filePart.getSize() == 0) {
                errors.add("No file was uploaded.");
                return new UploadResult(null, null, errors);
            }

            // Get the original filename
            String originalFileName = getFileName(filePart);
            if (originalFileName == null || originalFileName.isEmpty()) {
                errors.add("Invalid file name.");
                return new UploadResult(null, null, errors);
            }

            // Check file size
            if (filePart.getSize() > MAX_FILE_SIZE) {
                errors.add("File size exceeds 2 MB limit.");
                return new UploadResult(null, null, errors);
            }

            // Check file extension
            String extension = getFileExtension(originalFileName).toLowerCase();
            if (!ALLOWED_EXTENSIONS.contains(extension)) {
                errors.add("Only PDF files are allowed. Found: " + extension);
                return new UploadResult(null, null, errors);
            }

            // Generate unique filename
            String newFileName = UUID.randomUUID().toString() + "." + extension;
            Path filePathObj = Paths.get(uploadPath, newFileName);
            
            // Write the file
            Files.write(filePathObj, filePart.getInputStream().readAllBytes());

            fileName = originalFileName;
            filePath = "uploads/" + newFileName;

        } catch (Exception e) {
            errors.add("File upload failed: " + e.getMessage());
        }

        return new UploadResult(fileName, filePath, errors);
    }

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition == null) {
            return null;
        }
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                String filename = token.substring(token.indexOf("=") + 2, token.length() - 1);
                // Handle Windows vs Unix paths
                return new File(filename).getName();
            }
        }
        return null;
    }

    private String getFileExtension(String fileName) {
        int lastDot = fileName.lastIndexOf(".");
        if (lastDot > 0) {
            return fileName.substring(lastDot + 1);
        }
        return "";
    }

    public boolean deleteFile(String filePath) {
        if (filePath == null) return false;
        try {
            // Remove "uploads/" prefix if present
            String path = filePath.startsWith("uploads/") ? 
                filePath.substring("uploads/".length()) : filePath;
            File file = new File(uploadPath, path);
            return file.exists() && file.delete();
        } catch (Exception e) {
            return false;
        }
    }
}
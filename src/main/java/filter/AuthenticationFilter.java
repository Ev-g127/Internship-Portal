package com.ip302.assignment.filter;

import com.ip302.assignment.model.User;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {
    private static final String[] PUBLIC_PATHS = {
        "/login", "/register", "/css/", "/js/", "/uploads/", 
        "/index.jsp", "/", ""
    };

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        String path = httpRequest.getServletPath();
        
        System.out.println("Filter - Path: " + path);

        // Check if the path is public
        for (String publicPath : PUBLIC_PATHS) {
            if (path.startsWith(publicPath) || path.equals(publicPath)) {
                System.out.println("Public path allowed: " + path);
                chain.doFilter(request, response);
                return;
            }
        }

        // Also allow API endpoints
        if (path.startsWith("/api/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = httpRequest.getSession(false);
        User user = (User) (session != null ? session.getAttribute("user") : null);

        if (user == null) {
            System.out.println("User not logged in, redirecting to login");
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login");
            return;
        }

        System.out.println("User logged in: " + user.getUsername() + ", Role: " + user.getRole());

        // Role-based protection
        if (path.startsWith("/admin/") && !"ADMIN".equals(user.getRole())) {
            System.out.println("Access denied - User is not admin");
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }

        if (path.startsWith("/student/") && !"STUDENT".equals(user.getRole())) {
            System.out.println("Access denied - User is not student");
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "Access denied");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
package com.fitcore.controller;

import java.io.IOException;

import com.fitcore.model.UserModel;
import com.fitcore.service.LoginService;
import com.fitcore.util.SessionUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/login"})
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private LoginService loginService = new LoginService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        String error = validateLogin(email, password);

        if (error != null) {
            req.setAttribute("error", error);
            req.setAttribute("emailValue", email);
            req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
            return;
        }

        UserModel user = loginService.loginUser(email.trim().toLowerCase(), password);

        if (user != null) {
            SessionUtil.setSession(req, "userId", user.getUserId());
            SessionUtil.setSession(req, "fullName", user.getFullName());
            SessionUtil.setSession(req, "role", user.getRole());

            if ("admin".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
            }
        } else {
            req.setAttribute("error", "Invalid email or password, or your account is inactive.");
            req.setAttribute("emailValue", email);
            req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
        }
    }

    private String validateLogin(String email, String password) {
        if (isEmpty(email)) {
            return "Email address is required.";
        }

        if (!email.trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Please enter a valid email address.";
        }

        if (isEmpty(password)) {
            return "Password is required.";
        }

        if (password.length() < 6) {
            return "Password must be at least 6 characters long.";
        }

        if (password.length() > 30) {
            return "Password must not exceed 30 characters.";
        }

        if (password.contains(" ")) {
            return "Password must not contain spaces.";
        }

        return null;
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}
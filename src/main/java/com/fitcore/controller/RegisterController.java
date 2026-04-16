package com.fitcore.controller;

import java.io.IOException;

import com.fitcore.model.UserModel;
import com.fitcore.service.RegisterService;
import com.fitcore.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/register"})
public class RegisterController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private RegisterService registerService = new RegisterService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String membershipType = req.getParameter("membershipType");

        if (fullName == null || fullName.trim().isEmpty()) {
            req.setAttribute("error", "Full name is required.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (email == null || !email.contains("@")) {
            req.setAttribute("error", "Please enter a valid email.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (phone == null || phone.trim().isEmpty()) {
            req.setAttribute("error", "Phone number is required.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (password == null || password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (registerService.isEmailExists(email)) {
            req.setAttribute("error", "Email already exists.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (registerService.isPhoneExists(phone)) {
            req.setAttribute("error", "Phone number already exists.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        UserModel user = new UserModel();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPassword(PasswordUtil.encrypt(password));
        user.setMembershipType(membershipType);
        user.setStatus("active");

        boolean result = registerService.registerUser(user);

        if (result) {
            req.setAttribute("success", "Registration successful. Please login.");
            req.getRequestDispatcher("/WEB-INF/pages/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "Registration failed.");
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
        }
    }
}

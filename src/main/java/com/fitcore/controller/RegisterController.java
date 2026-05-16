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

        String error = validateRegistration(fullName, email, phone, password, membershipType);

        if (error != null) {
            req.setAttribute("error", error);
            preserveRegisterValues(req, fullName, email, phone, membershipType);
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        fullName = fullName.trim();
        email = email.trim().toLowerCase();
        phone = phone.trim();
        membershipType = membershipType.trim();

        if (registerService.isEmailExists(email)) {
            req.setAttribute("error", "Email address already exists.");
            preserveRegisterValues(req, fullName, email, phone, membershipType);
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
            return;
        }

        if (registerService.isPhoneExists(phone)) {
            req.setAttribute("error", "Phone number already exists.");
            preserveRegisterValues(req, fullName, email, phone, membershipType);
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
            req.setAttribute("error", "Registration failed. Please try again.");
            preserveRegisterValues(req, fullName, email, phone, membershipType);
            req.getRequestDispatcher("/WEB-INF/pages/register.jsp").forward(req, resp);
        }
    }

    private String validateRegistration(String fullName, String email, String phone,
                                        String password, String membershipType) {

        if (isEmpty(fullName)) {
            return "Full name is required.";
        }

        if (!fullName.trim().matches("^[A-Za-z ]+$")) {
            return "Full name must contain letters and spaces only.";
        }

        if (fullName.trim().length() < 3) {
            return "Full name must be at least 3 characters long.";
        }

        if (fullName.trim().length() > 80) {
            return "Full name must not exceed 80 characters.";
        }

        if (isEmpty(email)) {
            return "Email address is required.";
        }

        if (!email.trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Please enter a valid email address.";
        }

        if (email.trim().length() > 100) {
            return "Email address must not exceed 100 characters.";
        }

        if (isEmpty(phone)) {
            return "Phone number is required.";
        }

        if (!phone.trim().matches("^[0-9]{10}$")) {
            return "Phone number must contain exactly 10 digits.";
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

        if (!password.matches(".*[A-Za-z].*")) {
            return "Password must contain at least one letter.";
        }

        if (!password.matches(".*[0-9].*")) {
            return "Password must contain at least one number.";
        }

        if (isEmpty(membershipType)) {
            return "Membership type is required.";
        }

        if (!membershipType.equals("Standard") && !membershipType.equals("Premium")) {
            return "Membership type must be Standard or Premium.";
        }

        return null;
    }

    private void preserveRegisterValues(HttpServletRequest req, String fullName, String email,
                                        String phone, String membershipType) {
        req.setAttribute("fullNameValue", fullName);
        req.setAttribute("emailValue", email);
        req.setAttribute("phoneValue", phone);
        req.setAttribute("membershipTypeValue", membershipType);
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}
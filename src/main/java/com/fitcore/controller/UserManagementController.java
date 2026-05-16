package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.UserModel;
import com.fitcore.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/users"})
public class UserManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<UserModel> userList = userService.getAllUsers();
        req.setAttribute("userList", userList);
        req.getRequestDispatcher("/WEB-INF/pages/manageUsers.jsp").forward(req, resp);
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String, String> data = parseBody(req);

        String userId = data.get("userId");

        if (isEmpty(userId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "User ID is required.");
            return;
        }

        if (!isPositiveNumber(userId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "User ID must be a valid number.");
            return;
        }

        String error = validateUser(
                data.get("fullName"),
                data.get("email"),
                data.get("phone"),
                data.get("role"),
                data.get("membershipType"),
                data.get("status")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        UserModel user = new UserModel();

        user.setUserId(Integer.parseInt(userId));
        user.setFullName(data.get("fullName").trim());
        user.setEmail(data.get("email").trim());
        user.setPhone(data.get("phone").trim());
        user.setRole(data.get("role"));
        user.setMembershipType(data.get("membershipType"));
        user.setStatus(data.get("status"));

        boolean result = userService.updateUser(user);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "User updated successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to update user.");
        }
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");

        if (isEmpty(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "User ID is required.");
            return;
        }

        if (!isPositiveNumber(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "User ID must be a valid number.");
            return;
        }

        boolean result = userService.deleteUser(Integer.parseInt(id));

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "User deleted successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to delete user.");
        }
    }

    private String validateUser(String fullName, String email, String phone,
                                String role, String membershipType, String status) {

        if (isEmpty(fullName)) {
            return "Full name is required.";
        }

        if (!fullName.trim().matches("^[A-Za-z ]+$")) {
            return "Full name must contain letters and spaces only.";
        }

        if (isEmpty(email)) {
            return "Email is required.";
        }

        if (!email.trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Please enter a valid email address.";
        }

        if (isEmpty(phone)) {
            return "Phone number is required.";
        }

        if (!phone.trim().matches("^[0-9]{10}$")) {
            return "Phone number must contain exactly 10 digits.";
        }

        if (isEmpty(role)) {
            return "Role is required.";
        }

        if (!role.equalsIgnoreCase("admin") && !role.equalsIgnoreCase("user")) {
            return "Role must be admin or user.";
        }

        if (isEmpty(membershipType)) {
            return "Membership type is required.";
        }

        if (!membershipType.equalsIgnoreCase("Admin")
                && !membershipType.equalsIgnoreCase("Standard")
                && !membershipType.equalsIgnoreCase("Premium")) {
            return "Membership type must be Admin, Standard, or Premium.";
        }

        if (isEmpty(status)) {
            return "Status is required.";
        }

        if (!status.equalsIgnoreCase("active") && !status.equalsIgnoreCase("inactive")) {
            return "Status must be active or inactive.";
        }

        return null;
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    private boolean isPositiveNumber(String value) {
        try {
            int number = Integer.parseInt(value);
            return number > 0;
        } catch (Exception e) {
            return false;
        }
    }

    private void sendMessage(HttpServletResponse resp, int status, String message) throws IOException {
        resp.setStatus(status);
        resp.setContentType("text/plain");
        resp.getWriter().write(message);
    }

    private Map<String, String> parseBody(HttpServletRequest req) throws IOException {
        Map<String, String> data = new HashMap<String, String>();

        StringBuilder body = new StringBuilder();
        BufferedReader reader = req.getReader();
        String line;

        while ((line = reader.readLine()) != null) {
            body.append(line);
        }

        if (body.length() == 0) {
            return data;
        }

        String[] pairs = body.toString().split("&");

        for (String pair : pairs) {
            String[] keyValue = pair.split("=", 2);

            String key = URLDecoder.decode(keyValue[0], StandardCharsets.UTF_8.name());
            String value = "";

            if (keyValue.length > 1) {
                value = URLDecoder.decode(keyValue[1], StandardCharsets.UTF_8.name());
            }

            data.put(key, value);
        }

        return data;
    }
}
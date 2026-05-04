package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.StaffModel;
import com.fitcore.service.StaffService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/staff"})
public class StaffManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private StaffService staffService = new StaffService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<StaffModel> staffList = staffService.getAllStaff();
        req.setAttribute("staffList", staffList);
        req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String error = validateStaff(
                req.getParameter("fullName"),
                req.getParameter("email"),
                req.getParameter("phone"),
                req.getParameter("position"),
                req.getParameter("shiftTime"),
                req.getParameter("salary"),
                req.getParameter("status")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        StaffModel staff = new StaffModel();
        staff.setFullName(req.getParameter("fullName").trim());
        staff.setEmail(req.getParameter("email").trim());
        staff.setPhone(req.getParameter("phone").trim());
        staff.setPosition(req.getParameter("position").trim());
        staff.setShiftTime(req.getParameter("shiftTime"));
        staff.setSalary(Double.parseDouble(req.getParameter("salary")));
        staff.setStatus(req.getParameter("status"));

        boolean result = staffService.addStaff(staff);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Staff added successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to add staff.");
        }
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Map<String, String> data = parseBody(req);

        String staffId = data.get("staffId");

        if (isEmpty(staffId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Staff ID is required.");
            return;
        }

        String error = validateStaff(
                data.get("fullName"),
                data.get("email"),
                data.get("phone"),
                data.get("position"),
                data.get("shiftTime"),
                data.get("salary"),
                data.get("status")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        try {
            StaffModel staff = new StaffModel();
            staff.setStaffId(Integer.parseInt(staffId));
            staff.setFullName(data.get("fullName").trim());
            staff.setEmail(data.get("email").trim());
            staff.setPhone(data.get("phone").trim());
            staff.setPosition(data.get("position").trim());
            staff.setShiftTime(data.get("shiftTime"));
            staff.setSalary(Double.parseDouble(data.get("salary")));
            staff.setStatus(data.get("status"));

            boolean result = staffService.updateStaff(staff);

            if (result) {
                sendMessage(resp, HttpServletResponse.SC_OK, "Staff updated successfully.");
            } else {
                sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to update staff.");
            }
        } catch (Exception e) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Invalid staff ID.");
        }
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");

        if (isEmpty(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Staff ID is required.");
            return;
        }

        try {
            boolean result = staffService.deleteStaff(Integer.parseInt(id));

            if (result) {
                sendMessage(resp, HttpServletResponse.SC_OK, "Staff deleted successfully.");
            } else {
                sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to delete staff.");
            }
        } catch (Exception e) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Invalid staff ID.");
        }
    }

    private String validateStaff(String fullName, String email, String phone, String position,
                                 String shiftTime, String salary, String status) {

        if (isEmpty(fullName)) {
            return "Full name is required.";
        }

        if (!fullName.matches("^[A-Za-z ]+$")) {
            return "Full name must contain letters only.";
        }

        if (isEmpty(email)) {
            return "Email is required.";
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            return "Enter a valid email address.";
        }

        if (isEmpty(phone)) {
            return "Phone number is required.";
        }

        if (!phone.matches("^[0-9]{10}$")) {
            return "Phone number must contain exactly 10 digits.";
        }

        if (isEmpty(position)) {
            return "Position is required.";
        }

        if (!position.matches("^[A-Za-z ]+$")) {
            return "Position must contain letters only.";
        }

        if (isEmpty(shiftTime)) {
            return "Please select a shift.";
        }

        if (isEmpty(status)) {
            return "Please select a status.";
        }

        if (isEmpty(salary)) {
            return "Salary is required.";
        }

        try {
            double salaryValue = Double.parseDouble(salary);
            if (salaryValue <= 0) {
                return "Salary must be greater than zero.";
            }
        } catch (Exception e) {
            return "Salary must be a valid number.";
        }

        return null;
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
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
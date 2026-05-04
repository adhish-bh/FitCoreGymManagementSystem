package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.FacilityModel;
import com.fitcore.service.FacilityService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/facilities"})
public class FacilityManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FacilityService facilityService = new FacilityService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<FacilityModel> facilityList = facilityService.getAllFacilities();
        req.setAttribute("facilityList", facilityList);
        req.getRequestDispatcher("/WEB-INF/pages/manageFacilities.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String error = validateFacility(
                req.getParameter("facilityName"),
                req.getParameter("facilityType"),
                req.getParameter("capacity"),
                req.getParameter("availabilityStatus"),
                req.getParameter("description")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        FacilityModel facility = new FacilityModel();
        facility.setFacilityName(req.getParameter("facilityName").trim());
        facility.setFacilityType(req.getParameter("facilityType").trim());
        facility.setCapacity(Integer.parseInt(req.getParameter("capacity")));
        facility.setAvailabilityStatus(req.getParameter("availabilityStatus"));
        facility.setDescription(req.getParameter("description").trim());

        boolean result = facilityService.addFacility(facility);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Facility added successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to add facility.");
        }
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Map<String, String> data = parseBody(req);

        String facilityId = data.get("facilityId");

        if (isEmpty(facilityId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Facility ID is required.");
            return;
        }

        String error = validateFacility(
                data.get("facilityName"),
                data.get("facilityType"),
                data.get("capacity"),
                data.get("availabilityStatus"),
                data.get("description")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        try {
            FacilityModel facility = new FacilityModel();
            facility.setFacilityId(Integer.parseInt(facilityId));
            facility.setFacilityName(data.get("facilityName").trim());
            facility.setFacilityType(data.get("facilityType").trim());
            facility.setCapacity(Integer.parseInt(data.get("capacity")));
            facility.setAvailabilityStatus(data.get("availabilityStatus"));
            facility.setDescription(data.get("description").trim());

            boolean result = facilityService.updateFacility(facility);

            if (result) {
                sendMessage(resp, HttpServletResponse.SC_OK, "Facility updated successfully.");
            } else {
                sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to update facility.");
            }
        } catch (Exception e) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Invalid facility ID.");
        }
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");

        if (isEmpty(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Facility ID is required.");
            return;
        }

        try {
            boolean result = facilityService.deleteFacility(Integer.parseInt(id));

            if (result) {
                sendMessage(resp, HttpServletResponse.SC_OK, "Facility deleted successfully.");
            } else {
                sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to delete facility.");
            }
        } catch (Exception e) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Invalid facility ID.");
        }
    }

    private String validateFacility(String facilityName, String facilityType, String capacity,
                                    String availabilityStatus, String description) {

        if (isEmpty(facilityName)) {
            return "Facility name is required.";
        }

        if (!facilityName.matches("^[A-Za-z0-9 ]+$")) {
            return "Facility name must contain letters, numbers, and spaces only.";
        }

        if (isEmpty(facilityType)) {
            return "Facility type is required.";
        }

        if (!facilityType.matches("^[A-Za-z ]+$")) {
            return "Facility type must contain letters only.";
        }

        if (isEmpty(capacity)) {
            return "Capacity is required.";
        }

        try {
            int capacityValue = Integer.parseInt(capacity);
            if (capacityValue <= 0) {
                return "Capacity must be greater than zero.";
            }
        } catch (Exception e) {
            return "Capacity must be a valid number.";
        }

        if (isEmpty(availabilityStatus)) {
            return "Please select availability status.";
        }

        if (isEmpty(description)) {
            return "Description is required.";
        }

        if (description.trim().length() < 5) {
            return "Description must be at least 5 characters long.";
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
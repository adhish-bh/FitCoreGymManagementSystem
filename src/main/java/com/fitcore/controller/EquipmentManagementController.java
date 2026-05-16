package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.EquipmentModel;
import com.fitcore.service.EquipmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/equipment"})
public class EquipmentManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private EquipmentService equipmentService = new EquipmentService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<EquipmentModel> equipmentList = equipmentService.getAllEquipment();
        req.setAttribute("equipmentList", equipmentList);
        req.getRequestDispatcher("/WEB-INF/pages/manageEquipment.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String error = validateEquipment(
                req.getParameter("equipmentName"),
                req.getParameter("equipmentType"),
                req.getParameter("quantity"),
                req.getParameter("conditionStatus"),
                req.getParameter("purchaseDate")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        EquipmentModel equipment = new EquipmentModel();

        equipment.setEquipmentName(req.getParameter("equipmentName").trim());
        equipment.setEquipmentType(req.getParameter("equipmentType").trim());
        equipment.setQuantity(Integer.parseInt(req.getParameter("quantity")));
        equipment.setConditionStatus(req.getParameter("conditionStatus"));
        equipment.setPurchaseDate(req.getParameter("purchaseDate"));

        boolean result = equipmentService.addEquipment(equipment);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Equipment added successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to add equipment.");
        }
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String, String> data = parseBody(req);

        String equipmentId = data.get("equipmentId");

        if (isEmpty(equipmentId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Equipment ID is required.");
            return;
        }

        if (!isPositiveNumber(equipmentId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Equipment ID must be a valid number.");
            return;
        }

        String error = validateEquipment(
                data.get("equipmentName"),
                data.get("equipmentType"),
                data.get("quantity"),
                data.get("conditionStatus"),
                data.get("purchaseDate")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        EquipmentModel equipment = new EquipmentModel();

        equipment.setEquipmentId(Integer.parseInt(equipmentId));
        equipment.setEquipmentName(data.get("equipmentName").trim());
        equipment.setEquipmentType(data.get("equipmentType").trim());
        equipment.setQuantity(Integer.parseInt(data.get("quantity")));
        equipment.setConditionStatus(data.get("conditionStatus"));
        equipment.setPurchaseDate(data.get("purchaseDate"));

        boolean result = equipmentService.updateEquipment(equipment);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Equipment updated successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to update equipment.");
        }
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");

        if (isEmpty(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Equipment ID is required.");
            return;
        }

        if (!isPositiveNumber(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Equipment ID must be a valid number.");
            return;
        }

        boolean result = equipmentService.deleteEquipment(Integer.parseInt(id));

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Equipment deleted successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to delete equipment.");
        }
    }

    private String validateEquipment(String equipmentName, String equipmentType, String quantity,
                                     String conditionStatus, String purchaseDate) {

        if (isEmpty(equipmentName)) {
            return "Equipment name is required.";
        }

        if (!equipmentName.trim().matches("^[A-Za-z0-9 ]+$")) {
            return "Equipment name must contain letters, numbers, and spaces only.";
        }

        if (isEmpty(equipmentType)) {
            return "Equipment type is required.";
        }

        if (!equipmentType.trim().matches("^[A-Za-z ]+$")) {
            return "Equipment type must contain letters and spaces only.";
        }

        if (isEmpty(quantity)) {
            return "Quantity is required.";
        }

        if (!isPositiveNumber(quantity)) {
            return "Quantity must be a positive number.";
        }

        if (isEmpty(conditionStatus)) {
            return "Condition status is required.";
        }

        if (!conditionStatus.equalsIgnoreCase("good") && !conditionStatus.equalsIgnoreCase("maintenance")) {
            return "Condition status must be good or maintenance.";
        }

        if (isEmpty(purchaseDate)) {
            return "Purchase date is required.";
        }

        if (!purchaseDate.matches("^\\d{4}-\\d{2}-\\d{2}$")) {
            return "Purchase date must be in YYYY-MM-DD format.";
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
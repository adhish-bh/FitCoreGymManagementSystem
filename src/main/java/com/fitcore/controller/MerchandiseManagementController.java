package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.MerchandiseModel;
import com.fitcore.service.MerchandiseService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/merchandise"})
public class MerchandiseManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private MerchandiseService merchandiseService = new MerchandiseService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<MerchandiseModel> merchandiseList = merchandiseService.getAllMerchandise();
        req.setAttribute("merchandiseList", merchandiseList);
        req.getRequestDispatcher("/WEB-INF/pages/manageMerchandise.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String error = validateMerchandise(
                req.getParameter("itemName"),
                req.getParameter("category"),
                req.getParameter("price"),
                req.getParameter("stockQuantity"),
                req.getParameter("size"),
                req.getParameter("status")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        MerchandiseModel merchandise = new MerchandiseModel();

        merchandise.setItemName(req.getParameter("itemName").trim());
        merchandise.setCategory(req.getParameter("category").trim());
        merchandise.setPrice(Double.parseDouble(req.getParameter("price")));
        merchandise.setStockQuantity(Integer.parseInt(req.getParameter("stockQuantity")));
        merchandise.setSize(req.getParameter("size").trim());
        merchandise.setStatus(req.getParameter("status"));

        boolean result = merchandiseService.addMerchandise(merchandise);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Merchandise added successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to add merchandise.");
        }
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String, String> data = parseBody(req);

        String merchandiseId = data.get("merchandiseId");

        if (isEmpty(merchandiseId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Merchandise ID is required.");
            return;
        }

        if (!isPositiveNumber(merchandiseId)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Merchandise ID must be a valid number.");
            return;
        }

        String error = validateMerchandise(
                data.get("itemName"),
                data.get("category"),
                data.get("price"),
                data.get("stockQuantity"),
                data.get("size"),
                data.get("status")
        );

        if (error != null) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, error);
            return;
        }

        MerchandiseModel merchandise = new MerchandiseModel();

        merchandise.setMerchandiseId(Integer.parseInt(merchandiseId));
        merchandise.setItemName(data.get("itemName").trim());
        merchandise.setCategory(data.get("category").trim());
        merchandise.setPrice(Double.parseDouble(data.get("price")));
        merchandise.setStockQuantity(Integer.parseInt(data.get("stockQuantity")));
        merchandise.setSize(data.get("size").trim());
        merchandise.setStatus(data.get("status"));

        boolean result = merchandiseService.updateMerchandise(merchandise);

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Merchandise updated successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to update merchandise.");
        }
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");

        if (isEmpty(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Merchandise ID is required.");
            return;
        }

        if (!isPositiveNumber(id)) {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Merchandise ID must be a valid number.");
            return;
        }

        boolean result = merchandiseService.deleteMerchandise(Integer.parseInt(id));

        if (result) {
            sendMessage(resp, HttpServletResponse.SC_OK, "Merchandise deleted successfully.");
        } else {
            sendMessage(resp, HttpServletResponse.SC_BAD_REQUEST, "Failed to delete merchandise.");
        }
    }

    private String validateMerchandise(String itemName, String category, String price,
                                       String stockQuantity, String size, String status) {

        if (isEmpty(itemName)) {
            return "Item name is required.";
        }

        if (!itemName.trim().matches("^[A-Za-z0-9 ]+$")) {
            return "Item name must contain letters, numbers, and spaces only.";
        }

        if (isEmpty(category)) {
            return "Category is required.";
        }

        if (!category.trim().matches("^[A-Za-z ]+$")) {
            return "Category must contain letters and spaces only.";
        }

        if (isEmpty(price)) {
            return "Price is required.";
        }

        if (!isPositiveDouble(price)) {
            return "Price must be greater than zero.";
        }

        if (isEmpty(stockQuantity)) {
            return "Stock quantity is required.";
        }

        if (!isZeroOrPositiveNumber(stockQuantity)) {
            return "Stock quantity must be zero or a positive number.";
        }

        if (isEmpty(size)) {
            return "Size is required.";
        }

        if (!size.trim().matches("^[A-Za-z0-9 ]+$")) {
            return "Size must contain letters, numbers, and spaces only.";
        }

        if (isEmpty(status)) {
            return "Status is required.";
        }

        if (!status.equalsIgnoreCase("available") && !status.equalsIgnoreCase("out_of_stock")) {
            return "Status must be available or out_of_stock.";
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

    private boolean isZeroOrPositiveNumber(String value) {
        try {
            int number = Integer.parseInt(value);
            return number >= 0;
        } catch (Exception e) {
            return false;
        }
    }

    private boolean isPositiveDouble(String value) {
        try {
            double number = Double.parseDouble(value);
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
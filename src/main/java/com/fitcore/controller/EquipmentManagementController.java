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
        List<EquipmentModel> list = equipmentService.getAllEquipment();
        req.setAttribute("equipmentList", list);
        req.getRequestDispatcher("/WEB-INF/pages/manageEquipment.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        EquipmentModel eq = new EquipmentModel();
        eq.setEquipmentName(req.getParameter("equipmentName"));
        eq.setEquipmentType(req.getParameter("equipmentType"));
        eq.setQuantity(Integer.parseInt(req.getParameter("quantity")));
        eq.setConditionStatus(req.getParameter("conditionStatus"));
        eq.setPurchaseDate(req.getParameter("purchaseDate"));

        boolean result = equipmentService.addEquipment(eq);

        send(resp, result, "Equipment added successfully.");
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String,String> data = parseBody(req);

        EquipmentModel eq = new EquipmentModel();
        eq.setEquipmentId(Integer.parseInt(data.get("equipmentId")));
        eq.setEquipmentName(data.get("equipmentName"));
        eq.setEquipmentType(data.get("equipmentType"));
        eq.setQuantity(Integer.parseInt(data.get("quantity")));
        eq.setConditionStatus(data.get("conditionStatus"));
        eq.setPurchaseDate(data.get("purchaseDate"));

        boolean result = equipmentService.updateEquipment(eq);

        send(resp, result, "Equipment updated successfully.");
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        boolean result = equipmentService.deleteEquipment(id);

        send(resp, result, "Equipment deleted successfully.");
    }

    private void send(HttpServletResponse resp, boolean ok, String msg) throws IOException {
        resp.setStatus(ok ? 200 : 400);
        resp.getWriter().write(msg);
    }

    private Map<String,String> parseBody(HttpServletRequest req) throws IOException {
        Map<String,String> map = new HashMap<>();
        StringBuilder sb = new StringBuilder();
        BufferedReader br = req.getReader();
        String line;

        while ((line = br.readLine()) != null) {
            sb.append(line);
        }

        for (String pair : sb.toString().split("&")) {
            String[] kv = pair.split("=");
            if (kv.length == 2) {
                map.put(
                    URLDecoder.decode(kv[0], StandardCharsets.UTF_8),
                    URLDecoder.decode(kv[1], StandardCharsets.UTF_8)
                );
            }
        }

        return map;
    }
}
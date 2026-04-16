package com.fitcore.controller;

import java.io.IOException;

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
        String action = req.getParameter("action");

        if (action == null) {
            req.setAttribute("equipmentList", equipmentService.getAllEquipment());
            req.getRequestDispatcher("/WEB-INF/pages/manageEquipment.jsp").forward(req, resp);
        } else if ("edit".equals(action)) {
            int equipmentId = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("editEquipment", equipmentService.getEquipmentById(equipmentId));
            req.setAttribute("equipmentList", equipmentService.getAllEquipment());
            req.getRequestDispatcher("/WEB-INF/pages/manageEquipment.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int equipmentId = Integer.parseInt(req.getParameter("id"));
            equipmentService.deleteEquipment(equipmentId);
            resp.sendRedirect(req.getContextPath() + "/admin/equipment");
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String equipmentIdValue = req.getParameter("equipmentId");

        EquipmentModel equipment = new EquipmentModel();
        equipment.setEquipmentName(req.getParameter("equipmentName"));
        equipment.setEquipmentType(req.getParameter("equipmentType"));
        equipment.setQuantity(Integer.parseInt(req.getParameter("quantity")));
        equipment.setConditionStatus(req.getParameter("conditionStatus"));
        equipment.setPurchaseDate(req.getParameter("purchaseDate"));

        boolean result;
        if (equipmentIdValue == null || equipmentIdValue.trim().isEmpty()) {
            result = equipmentService.addEquipment(equipment);
        } else {
            equipment.setEquipmentId(Integer.parseInt(equipmentIdValue));
            result = equipmentService.updateEquipment(equipment);
        }

        if (result) {
            resp.sendRedirect(req.getContextPath() + "/admin/equipment");
        } else {
            req.setAttribute("error", "Operation failed.");
            req.setAttribute("equipmentList", equipmentService.getAllEquipment());
            req.getRequestDispatcher("/WEB-INF/pages/manageEquipment.jsp").forward(req, resp);
        }
    }
}
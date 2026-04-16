package com.fitcore.controller;

import java.io.IOException;
import java.util.List;

import com.fitcore.model.EquipmentModel;
import com.fitcore.service.EquipmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/user/equipment"})
public class UserEquipmentController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private EquipmentService equipmentService = new EquipmentService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<EquipmentModel> equipmentList = equipmentService.getAllEquipment();
        req.setAttribute("equipmentList", equipmentList);
        req.getRequestDispatcher("/WEB-INF/pages/userEquipment.jsp").forward(req, resp);
    }
}
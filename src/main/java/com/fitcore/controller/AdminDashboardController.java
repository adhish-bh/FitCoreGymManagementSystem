package com.fitcore.controller;

import java.io.IOException;

import com.fitcore.service.DashboardService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/dashboard"})
public class AdminDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private DashboardService dashboardService = new DashboardService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        int totalUsers = dashboardService.getTotalUsers();
        int totalStaff = dashboardService.getTotalStaff();
        int totalFacilities = dashboardService.getTotalFacilities();
        int totalEquipment = dashboardService.getTotalEquipment();
        int totalMerchandise = dashboardService.getTotalMerchandise();

        req.setAttribute("totalUsers", totalUsers);
        req.setAttribute("totalStaff", totalStaff);
        req.setAttribute("totalFacilities", totalFacilities);
        req.setAttribute("totalEquipment", totalEquipment);
        req.setAttribute("totalMerchandise", totalMerchandise);

        req.getRequestDispatcher("/WEB-INF/pages/adminDashboard.jsp").forward(req, resp);
    }
}
package com.fitcore.controller;

import java.io.IOException;

import com.fitcore.model.UserModel;
import com.fitcore.service.DashboardService;
import com.fitcore.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(asyncSupported = true, urlPatterns = {"/user/dashboard"})
public class UserDashboardController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private DashboardService dashboardService = new DashboardService();
    private UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);

        int userId = 0;
        if (session != null && session.getAttribute("userId") != null) {
            userId = Integer.parseInt(session.getAttribute("userId").toString());
        }

        UserModel user = userService.getUserById(userId);

        int totalFacilities = dashboardService.getTotalFacilities();
        int totalEquipment = dashboardService.getTotalEquipment();
        int totalMerchandise = dashboardService.getTotalMerchandise();

        if (user != null) {
            req.setAttribute("fullName", user.getFullName());
            req.setAttribute("membershipType", user.getMembershipType());
            req.setAttribute("accountStatus", user.getStatus());
        } else {
            req.setAttribute("fullName", "User");
            req.setAttribute("membershipType", "N/A");
            req.setAttribute("accountStatus", "Unknown");
        }

        req.setAttribute("totalFacilities", totalFacilities);
        req.setAttribute("totalEquipment", totalEquipment);
        req.setAttribute("totalMerchandise", totalMerchandise);

        req.getRequestDispatcher("/WEB-INF/pages/userDashboard.jsp").forward(req, resp);
    }
}
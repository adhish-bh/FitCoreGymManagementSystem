package com.fitcore.controller;

import java.io.IOException;
import java.util.List;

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
        String action = req.getParameter("action");

        if (action == null) {
            req.setAttribute("facilityList", facilityService.getAllFacilities());
            req.getRequestDispatcher("/WEB-INF/pages/manageFacilities.jsp").forward(req, resp);
        } else if ("edit".equals(action)) {
            int facilityId = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("editFacility", facilityService.getFacilityById(facilityId));
            req.setAttribute("facilityList", facilityService.getAllFacilities());
            req.getRequestDispatcher("/WEB-INF/pages/manageFacilities.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int facilityId = Integer.parseInt(req.getParameter("id"));
            facilityService.deleteFacility(facilityId);
            resp.sendRedirect(req.getContextPath() + "/admin/facilities");
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String facilityIdValue = req.getParameter("facilityId");

        FacilityModel facility = new FacilityModel();
        facility.setFacilityName(req.getParameter("facilityName"));
        facility.setFacilityType(req.getParameter("facilityType"));
        facility.setCapacity(Integer.parseInt(req.getParameter("capacity")));
        facility.setAvailabilityStatus(req.getParameter("availabilityStatus"));
        facility.setDescription(req.getParameter("description"));

        boolean result;
        if (facilityIdValue == null || facilityIdValue.trim().isEmpty()) {
            result = facilityService.addFacility(facility);
        } else {
            facility.setFacilityId(Integer.parseInt(facilityIdValue));
            result = facilityService.updateFacility(facility);
        }

        if (result) {
            resp.sendRedirect(req.getContextPath() + "/admin/facilities");
        } else {
            req.setAttribute("error", "Operation failed.");
            req.setAttribute("facilityList", facilityService.getAllFacilities());
            req.getRequestDispatcher("/WEB-INF/pages/manageFacilities.jsp").forward(req, resp);
        }
    }
}
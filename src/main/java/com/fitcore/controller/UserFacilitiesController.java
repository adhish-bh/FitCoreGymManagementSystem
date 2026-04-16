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

@WebServlet(asyncSupported = true, urlPatterns = {"/user/facilities"})
public class UserFacilitiesController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private FacilityService facilityService = new FacilityService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<FacilityModel> facilityList = facilityService.getAllFacilities();
        req.setAttribute("facilityList", facilityList);
        req.getRequestDispatcher("/WEB-INF/pages/userFacilities.jsp").forward(req, resp);
    }
}
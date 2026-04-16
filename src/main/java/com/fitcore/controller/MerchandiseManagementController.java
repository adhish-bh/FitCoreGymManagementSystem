package com.fitcore.controller;

import java.io.IOException;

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
        String action = req.getParameter("action");

        if (action == null) {
            req.setAttribute("merchandiseList", merchandiseService.getAllMerchandise());
            req.getRequestDispatcher("/WEB-INF/pages/manageMerchandise.jsp").forward(req, resp);
        } else if ("edit".equals(action)) {
            int merchandiseId = Integer.parseInt(req.getParameter("id"));
            req.setAttribute("editMerchandise", merchandiseService.getMerchandiseById(merchandiseId));
            req.setAttribute("merchandiseList", merchandiseService.getAllMerchandise());
            req.getRequestDispatcher("/WEB-INF/pages/manageMerchandise.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int merchandiseId = Integer.parseInt(req.getParameter("id"));
            merchandiseService.deleteMerchandise(merchandiseId);
            resp.sendRedirect(req.getContextPath() + "/admin/merchandise");
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String merchandiseIdValue = req.getParameter("merchandiseId");

        MerchandiseModel merchandise = new MerchandiseModel();
        merchandise.setItemName(req.getParameter("itemName"));
        merchandise.setCategory(req.getParameter("category"));
        merchandise.setPrice(Double.parseDouble(req.getParameter("price")));
        merchandise.setStockQuantity(Integer.parseInt(req.getParameter("stockQuantity")));
        merchandise.setSize(req.getParameter("size"));
        merchandise.setStatus(req.getParameter("status"));

        boolean result;
        if (merchandiseIdValue == null || merchandiseIdValue.trim().isEmpty()) {
            result = merchandiseService.addMerchandise(merchandise);
        } else {
            merchandise.setMerchandiseId(Integer.parseInt(merchandiseIdValue));
            result = merchandiseService.updateMerchandise(merchandise);
        }

        if (result) {
            resp.sendRedirect(req.getContextPath() + "/admin/merchandise");
        } else {
            req.setAttribute("error", "Operation failed.");
            req.setAttribute("merchandiseList", merchandiseService.getAllMerchandise());
            req.getRequestDispatcher("/WEB-INF/pages/manageMerchandise.jsp").forward(req, resp);
        }
    }
}
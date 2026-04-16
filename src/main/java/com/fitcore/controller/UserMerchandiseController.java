package com.fitcore.controller;

import java.io.IOException;
import java.util.List;

import com.fitcore.model.MerchandiseModel;
import com.fitcore.service.MerchandiseService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/user/merchandise"})
public class UserMerchandiseController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private MerchandiseService merchandiseService = new MerchandiseService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<MerchandiseModel> merchandiseList = merchandiseService.getAllMerchandise();
        req.setAttribute("merchandiseList", merchandiseList);
        req.getRequestDispatcher("/WEB-INF/pages/userMerchandise.jsp").forward(req, resp);
    }
}
package com.fitcore.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {
        "/about",
        "/about-system",
        "/getting-started",
        "/help",
        "/contact"
})
public class InfoController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String path = req.getServletPath();

        if ("/about".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/pages/about.jsp").forward(req, resp);
        } else if ("/about-system".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/pages/aboutSystem.jsp").forward(req, resp);
        } else if ("/getting-started".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/pages/gettingStarted.jsp").forward(req, resp);
        } else if ("/help".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/pages/help.jsp").forward(req, resp);
        } else if ("/contact".equals(path)) {
            req.getRequestDispatcher("/WEB-INF/pages/contact.jsp").forward(req, resp);
        }
    }
}
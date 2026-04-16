package com.fitcore.controller;

import java.io.IOException;
import java.util.List;

import com.fitcore.model.UserModel;
import com.fitcore.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/users"})
public class UserManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int userId = Integer.parseInt(req.getParameter("id"));
            userService.deleteUser(userId);
            resp.sendRedirect(req.getContextPath() + "/admin/users");
            return;
        }

        List<UserModel> userList = userService.getAllUsers();
        req.setAttribute("userList", userList);
        req.getRequestDispatcher("/WEB-INF/pages/manageUsers.jsp").forward(req, resp);
    }
}
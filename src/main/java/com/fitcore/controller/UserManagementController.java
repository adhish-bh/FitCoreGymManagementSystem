package com.fitcore.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.fitcore.model.UserModel;
import com.fitcore.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/users"})
public class UserManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UserService userService = new UserService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<UserModel> userList = userService.getAllUsers();
        req.setAttribute("userList", userList);
        req.getRequestDispatcher("/WEB-INF/pages/manageUsers.jsp").forward(req, resp);
    }

    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Map<String, String> data = parseBody(req);

        UserModel user = new UserModel();

        user.setUserId(Integer.parseInt(data.get("userId")));
        user.setFullName(data.get("fullName"));
        user.setEmail(data.get("email"));
        user.setPhone(data.get("phone"));
        user.setRole(data.get("role"));
        user.setMembershipType(data.get("membershipType"));
        user.setStatus(data.get("status"));

        boolean result = userService.updateUser(user);

        send(resp, result, "User updated successfully.");
    }

    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        boolean result = userService.deleteUser(id);

        send(resp, result, "User deleted successfully.");
    }

    private void send(HttpServletResponse resp, boolean ok, String message) throws IOException {
        resp.setStatus(ok ? 200 : 400);
        resp.getWriter().write(message);
    }

    private Map<String, String> parseBody(HttpServletRequest req) throws IOException {
        Map<String, String> map = new HashMap<String, String>();

        StringBuilder sb = new StringBuilder();
        BufferedReader br = req.getReader();
        String line;

        while ((line = br.readLine()) != null) {
            sb.append(line);
        }

        for (String pair : sb.toString().split("&")) {
            String[] kv = pair.split("=", 2);

            if (kv.length == 2) {
                map.put(
                    URLDecoder.decode(kv[0], StandardCharsets.UTF_8.name()),
                    URLDecoder.decode(kv[1], StandardCharsets.UTF_8.name())
                );
            }
        }

        return map;
    }
}
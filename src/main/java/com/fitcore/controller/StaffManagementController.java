package com.fitcore.controller;

import java.io.IOException;
import java.util.List;

import com.fitcore.model.StaffModel;
import com.fitcore.service.StaffService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(asyncSupported = true, urlPatterns = {"/admin/staff"})
public class StaffManagementController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private StaffService staffService = new StaffService();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if (action == null) {
            List<StaffModel> staffList = staffService.getAllStaff();
            req.setAttribute("staffList", staffList);
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
        } else if ("edit".equals(action)) {
            int staffId = Integer.parseInt(req.getParameter("id"));
            StaffModel staff = staffService.getStaffById(staffId);
            req.setAttribute("editStaff", staff);
            req.setAttribute("staffList", staffService.getAllStaff());
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int staffId = Integer.parseInt(req.getParameter("id"));
            staffService.deleteStaff(staffId);
            resp.sendRedirect(req.getContextPath() + "/admin/staff");
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String staffIdValue = req.getParameter("staffId");
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String position = req.getParameter("position");
        String shiftTime = req.getParameter("shiftTime");
        String salaryValue = req.getParameter("salary");
        String status = req.getParameter("status");

        if (fullName == null || fullName.trim().isEmpty()) {
            req.setAttribute("error", "Full name is required.");
            req.setAttribute("staffList", staffService.getAllStaff());
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
            return;
        }

        if (position == null || position.trim().isEmpty()) {
            req.setAttribute("error", "Position is required.");
            req.setAttribute("staffList", staffService.getAllStaff());
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
            return;
        }

        double salary = 0;
        try {
            salary = Double.parseDouble(salaryValue);
            if (salary < 0) {
                req.setAttribute("error", "Salary must be a positive number.");
                req.setAttribute("staffList", staffService.getAllStaff());
                req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
                return;
            }
        } catch (Exception e) {
            req.setAttribute("error", "Invalid salary.");
            req.setAttribute("staffList", staffService.getAllStaff());
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
            return;
        }

        StaffModel staff = new StaffModel();
        staff.setFullName(fullName);
        staff.setEmail(email);
        staff.setPhone(phone);
        staff.setPosition(position);
        staff.setShiftTime(shiftTime);
        staff.setSalary(salary);
        staff.setStatus(status);

        boolean result = false;

        if (staffIdValue == null || staffIdValue.trim().isEmpty()) {
            result = staffService.addStaff(staff);
        } else {
            staff.setStaffId(Integer.parseInt(staffIdValue));
            result = staffService.updateStaff(staff);
        }

        if (result) {
            resp.sendRedirect(req.getContextPath() + "/admin/staff");
        } else {
            req.setAttribute("error", "Operation failed.");
            req.setAttribute("staffList", staffService.getAllStaff());
            req.getRequestDispatcher("/WEB-INF/pages/manageStaff.jsp").forward(req, resp);
        }
    }
}
package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fitcore.config.DbConfig;
import com.fitcore.model.StaffModel;

public class StaffService {

    public boolean addStaff(StaffModel staff) {
        boolean result = false;
        String sql = "INSERT INTO staff(full_name, email, phone, position, shift_time, salary, status) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, staff.getFullName());
            ps.setString(2, staff.getEmail());
            ps.setString(3, staff.getPhone());
            ps.setString(4, staff.getPosition());
            ps.setString(5, staff.getShiftTime());
            ps.setDouble(6, staff.getSalary());
            ps.setString(7, staff.getStatus());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public List<StaffModel> getAllStaff() {
        List<StaffModel> staffList = new ArrayList<StaffModel>();
        String sql = "SELECT * FROM staff ORDER BY staff_id DESC";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                StaffModel staff = new StaffModel();
                staff.setStaffId(rs.getInt("staff_id"));
                staff.setFullName(rs.getString("full_name"));
                staff.setEmail(rs.getString("email"));
                staff.setPhone(rs.getString("phone"));
                staff.setPosition(rs.getString("position"));
                staff.setShiftTime(rs.getString("shift_time"));
                staff.setSalary(rs.getDouble("salary"));
                staff.setStatus(rs.getString("status"));

                staffList.add(staff);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return staffList;
    }

    public StaffModel getStaffById(int staffId) {
        StaffModel staff = null;
        String sql = "SELECT * FROM staff WHERE staff_id = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, staffId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                staff = new StaffModel();
                staff.setStaffId(rs.getInt("staff_id"));
                staff.setFullName(rs.getString("full_name"));
                staff.setEmail(rs.getString("email"));
                staff.setPhone(rs.getString("phone"));
                staff.setPosition(rs.getString("position"));
                staff.setShiftTime(rs.getString("shift_time"));
                staff.setSalary(rs.getDouble("salary"));
                staff.setStatus(rs.getString("status"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return staff;
    }

    public boolean updateStaff(StaffModel staff) {
        boolean result = false;
        String sql = "UPDATE staff SET full_name=?, email=?, phone=?, position=?, shift_time=?, salary=?, status=? WHERE staff_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, staff.getFullName());
            ps.setString(2, staff.getEmail());
            ps.setString(3, staff.getPhone());
            ps.setString(4, staff.getPosition());
            ps.setString(5, staff.getShiftTime());
            ps.setDouble(6, staff.getSalary());
            ps.setString(7, staff.getStatus());
            ps.setInt(8, staff.getStaffId());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public boolean deleteStaff(int staffId) {
        boolean result = false;
        String sql = "DELETE FROM staff WHERE staff_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, staffId);

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
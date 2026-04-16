package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.fitcore.config.DbConfig;
import com.fitcore.model.UserModel;

public class RegisterService {

    public boolean isEmailExists(String email) {
        boolean exists = false;
        String sql = "SELECT email FROM users WHERE email = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                exists = true;
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    public boolean isPhoneExists(String phone) {
        boolean exists = false;
        String sql = "SELECT phone FROM users WHERE phone = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, phone);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                exists = true;
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    public boolean registerUser(UserModel user) {
        boolean result = false;
        String sql = "INSERT INTO users(full_name, email, phone, password, role, membership_type, status) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword());
            ps.setString(5, "user");
            ps.setString(6, user.getMembershipType());
            ps.setString(7, "active");

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
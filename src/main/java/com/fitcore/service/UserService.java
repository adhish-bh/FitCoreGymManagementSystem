package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fitcore.config.DbConfig;
import com.fitcore.model.UserModel;

public class UserService {

    public List<UserModel> getAllUsers() {
        List<UserModel> list = new ArrayList<UserModel>();
        String sql = "SELECT * FROM users ORDER BY user_id DESC";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                UserModel user = new UserModel();
                user.setUserId(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setMembershipType(rs.getString("membership_type"));
                user.setStatus(rs.getString("status"));
                list.add(user);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteUser(int userId) {
        boolean result = false;
        String sql = "DELETE FROM users WHERE user_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            result = ps.executeUpdate() > 0;
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public UserModel getUserById(int userId) {
        UserModel user = null;
        String sql = "SELECT * FROM users WHERE user_id = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new UserModel();
                user.setUserId(rs.getInt("user_id"));
                user.setFullName(rs.getString("full_name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setMembershipType(rs.getString("membership_type"));
                user.setStatus(rs.getString("status"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
    public boolean updateUser(UserModel user) {
        boolean result = false;
        String sql = "UPDATE users SET full_name=?, email=?, phone=?, role=?, membership_type=?, status=? WHERE user_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getRole());
            ps.setString(5, user.getMembershipType());
            ps.setString(6, user.getStatus());
            ps.setInt(7, user.getUserId());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
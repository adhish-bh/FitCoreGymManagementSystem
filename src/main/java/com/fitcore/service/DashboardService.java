package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.fitcore.config.DbConfig;

public class DashboardService {

    public int getTotalUsers() {
        return getCount("SELECT COUNT(*) FROM users");
    }

    public int getTotalStaff() {
        return getCount("SELECT COUNT(*) FROM staff");
    }

    public int getTotalFacilities() {
        return getCount("SELECT COUNT(*) FROM facilities");
    }

    public int getTotalEquipment() {
        return getCount("SELECT COUNT(*) FROM equipment");
    }

    public int getTotalMerchandise() {
        return getCount("SELECT COUNT(*) FROM merchandise");
    }

    private int getCount(String sql) {
        int count = 0;

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
}
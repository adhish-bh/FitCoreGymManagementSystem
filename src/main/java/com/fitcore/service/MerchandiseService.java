package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fitcore.config.DbConfig;
import com.fitcore.model.MerchandiseModel;

public class MerchandiseService {

    public boolean addMerchandise(MerchandiseModel merchandise) {
        boolean result = false;
        String sql = "INSERT INTO merchandise(item_name, category, price, stock_quantity, size, status) VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, merchandise.getItemName());
            ps.setString(2, merchandise.getCategory());
            ps.setDouble(3, merchandise.getPrice());
            ps.setInt(4, merchandise.getStockQuantity());
            ps.setString(5, merchandise.getSize());
            ps.setString(6, merchandise.getStatus());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public List<MerchandiseModel> getAllMerchandise() {
        List<MerchandiseModel> list = new ArrayList<MerchandiseModel>();
        String sql = "SELECT * FROM merchandise ORDER BY merchandise_id DESC";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                MerchandiseModel merchandise = new MerchandiseModel();
                merchandise.setMerchandiseId(rs.getInt("merchandise_id"));
                merchandise.setItemName(rs.getString("item_name"));
                merchandise.setCategory(rs.getString("category"));
                merchandise.setPrice(rs.getDouble("price"));
                merchandise.setStockQuantity(rs.getInt("stock_quantity"));
                merchandise.setSize(rs.getString("size"));
                merchandise.setStatus(rs.getString("status"));
                list.add(merchandise);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public MerchandiseModel getMerchandiseById(int merchandiseId) {
        MerchandiseModel merchandise = null;
        String sql = "SELECT * FROM merchandise WHERE merchandise_id = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, merchandiseId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                merchandise = new MerchandiseModel();
                merchandise.setMerchandiseId(rs.getInt("merchandise_id"));
                merchandise.setItemName(rs.getString("item_name"));
                merchandise.setCategory(rs.getString("category"));
                merchandise.setPrice(rs.getDouble("price"));
                merchandise.setStockQuantity(rs.getInt("stock_quantity"));
                merchandise.setSize(rs.getString("size"));
                merchandise.setStatus(rs.getString("status"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return merchandise;
    }

    public boolean updateMerchandise(MerchandiseModel merchandise) {
        boolean result = false;
        String sql = "UPDATE merchandise SET item_name=?, category=?, price=?, stock_quantity=?, size=?, status=? WHERE merchandise_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, merchandise.getItemName());
            ps.setString(2, merchandise.getCategory());
            ps.setDouble(3, merchandise.getPrice());
            ps.setInt(4, merchandise.getStockQuantity());
            ps.setString(5, merchandise.getSize());
            ps.setString(6, merchandise.getStatus());
            ps.setInt(7, merchandise.getMerchandiseId());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public boolean deleteMerchandise(int merchandiseId) {
        boolean result = false;
        String sql = "DELETE FROM merchandise WHERE merchandise_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, merchandiseId);
            result = ps.executeUpdate() > 0;
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
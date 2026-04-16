package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fitcore.config.DbConfig;
import com.fitcore.model.EquipmentModel;

public class EquipmentService {

    public boolean addEquipment(EquipmentModel equipment) {
        boolean result = false;
        String sql = "INSERT INTO equipment(equipment_name, equipment_type, quantity, condition_status, purchase_date) VALUES (?, ?, ?, ?, ?)";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, equipment.getEquipmentName());
            ps.setString(2, equipment.getEquipmentType());
            ps.setInt(3, equipment.getQuantity());
            ps.setString(4, equipment.getConditionStatus());
            ps.setString(5, equipment.getPurchaseDate());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public List<EquipmentModel> getAllEquipment() {
        List<EquipmentModel> list = new ArrayList<EquipmentModel>();
        String sql = "SELECT * FROM equipment ORDER BY equipment_id DESC";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                EquipmentModel equipment = new EquipmentModel();
                equipment.setEquipmentId(rs.getInt("equipment_id"));
                equipment.setEquipmentName(rs.getString("equipment_name"));
                equipment.setEquipmentType(rs.getString("equipment_type"));
                equipment.setQuantity(rs.getInt("quantity"));
                equipment.setConditionStatus(rs.getString("condition_status"));
                equipment.setPurchaseDate(rs.getString("purchase_date"));
                list.add(equipment);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public EquipmentModel getEquipmentById(int equipmentId) {
        EquipmentModel equipment = null;
        String sql = "SELECT * FROM equipment WHERE equipment_id = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, equipmentId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                equipment = new EquipmentModel();
                equipment.setEquipmentId(rs.getInt("equipment_id"));
                equipment.setEquipmentName(rs.getString("equipment_name"));
                equipment.setEquipmentType(rs.getString("equipment_type"));
                equipment.setQuantity(rs.getInt("quantity"));
                equipment.setConditionStatus(rs.getString("condition_status"));
                equipment.setPurchaseDate(rs.getString("purchase_date"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return equipment;
    }

    public boolean updateEquipment(EquipmentModel equipment) {
        boolean result = false;
        String sql = "UPDATE equipment SET equipment_name=?, equipment_type=?, quantity=?, condition_status=?, purchase_date=? WHERE equipment_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, equipment.getEquipmentName());
            ps.setString(2, equipment.getEquipmentType());
            ps.setInt(3, equipment.getQuantity());
            ps.setString(4, equipment.getConditionStatus());
            ps.setString(5, equipment.getPurchaseDate());
            ps.setInt(6, equipment.getEquipmentId());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public boolean deleteEquipment(int equipmentId) {
        boolean result = false;
        String sql = "DELETE FROM equipment WHERE equipment_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, equipmentId);
            result = ps.executeUpdate() > 0;
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
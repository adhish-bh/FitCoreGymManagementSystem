package com.fitcore.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.fitcore.config.DbConfig;
import com.fitcore.model.FacilityModel;

public class FacilityService {

    public boolean addFacility(FacilityModel facility) {
        boolean result = false;
        String sql = "INSERT INTO facilities(facility_name, facility_type, capacity, availability_status, description) VALUES (?, ?, ?, ?, ?)";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, facility.getFacilityName());
            ps.setString(2, facility.getFacilityType());
            ps.setInt(3, facility.getCapacity());
            ps.setString(4, facility.getAvailabilityStatus());
            ps.setString(5, facility.getDescription());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public List<FacilityModel> getAllFacilities() {
        List<FacilityModel> list = new ArrayList<FacilityModel>();
        String sql = "SELECT * FROM facilities ORDER BY facility_id DESC";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                FacilityModel facility = new FacilityModel();
                facility.setFacilityId(rs.getInt("facility_id"));
                facility.setFacilityName(rs.getString("facility_name"));
                facility.setFacilityType(rs.getString("facility_type"));
                facility.setCapacity(rs.getInt("capacity"));
                facility.setAvailabilityStatus(rs.getString("availability_status"));
                facility.setDescription(rs.getString("description"));
                list.add(facility);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public FacilityModel getFacilityById(int facilityId) {
        FacilityModel facility = null;
        String sql = "SELECT * FROM facilities WHERE facility_id = ?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, facilityId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                facility = new FacilityModel();
                facility.setFacilityId(rs.getInt("facility_id"));
                facility.setFacilityName(rs.getString("facility_name"));
                facility.setFacilityType(rs.getString("facility_type"));
                facility.setCapacity(rs.getInt("capacity"));
                facility.setAvailabilityStatus(rs.getString("availability_status"));
                facility.setDescription(rs.getString("description"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return facility;
    }

    public boolean updateFacility(FacilityModel facility) {
        boolean result = false;
        String sql = "UPDATE facilities SET facility_name=?, facility_type=?, capacity=?, availability_status=?, description=? WHERE facility_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, facility.getFacilityName());
            ps.setString(2, facility.getFacilityType());
            ps.setInt(3, facility.getCapacity());
            ps.setString(4, facility.getAvailabilityStatus());
            ps.setString(5, facility.getDescription());
            ps.setInt(6, facility.getFacilityId());

            result = ps.executeUpdate() > 0;

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }

    public boolean deleteFacility(int facilityId) {
        boolean result = false;
        String sql = "DELETE FROM facilities WHERE facility_id=?";

        try {
            Connection con = DbConfig.getDbConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, facilityId);
            result = ps.executeUpdate() > 0;
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return result;
    }
}
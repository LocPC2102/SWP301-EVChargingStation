package dao;

import dto.VehicleTemplate;
import utils.DBUtils;
import java.sql.*;
import java.util.*;

public class VehicleTemplateDAO {

    public List<String> getAllBrands() throws Exception {
        List<String> brands = new ArrayList<>();
        String sql = "SELECT DISTINCT BrandName FROM VehicleTemplates WHERE IsActive = 1 ORDER BY BrandName";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                brands.add(rs.getNString("BrandName"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving brands", e);
        }
        return brands;
    }

    public List<String> getModelsByBrand(String brandName) throws Exception {
        List<String> models = new ArrayList<>();
        String sql = "SELECT ModelName FROM VehicleTemplates WHERE BrandName = ? AND IsActive = 1 ORDER BY ModelName";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setNString(1, brandName);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                models.add(rs.getNString("ModelName"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving models", e);
        }
        return models;
    }

    public VehicleTemplate getTemplateByBrandAndModel(String brandName, String modelName) throws Exception {
        String sql = "SELECT * FROM VehicleTemplates WHERE BrandName = ? AND ModelName = ? AND IsActive = 1";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setNString(1, brandName);
            ps.setNString(2, modelName);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                VehicleTemplate template = new VehicleTemplate();
                template.setTemplateId(rs.getString("TemplateId"));
                template.setBrandName(rs.getNString("BrandName"));
                template.setModelName(rs.getNString("ModelName"));
                template.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));
                
                Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
                template.setMaxChargingPowerKW_AC(acPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_AC"));
                
                Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
                template.setMaxChargingPowerKW_DC(dcPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_DC"));
                
                template.setSupportedConnectors(rs.getNString("SupportedConnectors"));
                return template;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving template", e);
        }
        return null;
    }
}
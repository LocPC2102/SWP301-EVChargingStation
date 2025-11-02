package dao;

import dto.VehicleTemplate;
import utils.DBUtils;
import java.sql.*;
import java.util.*;

public class VehicleTemplateDAO {

    public List<String> getAllBrands() throws Exception {
        List<String> brands = new ArrayList<>();
        String sql = "SELECT DISTINCT BrandName FROM VehicleTemplates WHERE IsActive = 1 ORDER BY BrandName";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql);  ResultSet rs = ps.executeQuery()) {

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

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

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

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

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

    public List<VehicleTemplate> getAllTemplates() throws Exception {
        List<VehicleTemplate> templates = new ArrayList<>();
        String sql = "SELECT * FROM VehicleTemplates WHERE IsActive = 1 ORDER BY BrandName, ModelName";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql);  ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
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
                template.setActive(rs.getBoolean("IsActive"));
                template.setCreatedAt(rs.getTimestamp("CreatedAt"));

                templates.add(template);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving all templates", e);
        }
        return templates;
    }

    public boolean addTemplate(VehicleTemplate template) throws Exception {
        String sql = "INSERT INTO VehicleTemplates (BrandName, ModelName, BatteryCapacityKWH, "
                + "MaxChargingPowerKW_AC, MaxChargingPowerKW_DC, SupportedConnectors, IsActive) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setNString(1, template.getBrandName());
            ps.setNString(2, template.getModelName());
            ps.setDouble(3, template.getBatteryCapacityKWH());

            if (template.getMaxChargingPowerKW_AC() != null) {
                ps.setDouble(4, template.getMaxChargingPowerKW_AC());
            } else {
                ps.setNull(4, java.sql.Types.DECIMAL);
            }

            if (template.getMaxChargingPowerKW_DC() != null) {
                ps.setDouble(5, template.getMaxChargingPowerKW_DC());
            } else {
                ps.setNull(5, java.sql.Types.DECIMAL);
            }

            ps.setNString(6, template.getSupportedConnectors());
            ps.setBoolean(7, template.isActive());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error adding vehicle template", e);
        }
    }

    public boolean checkBrandModelExists(String brandName, String modelName) throws Exception {
        String sql = "SELECT COUNT(*) FROM VehicleTemplates WHERE BrandName = ? AND ModelName = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setNString(1, brandName);
            ps.setNString(2, modelName);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error checking brand/model existence", e);
        }
    }

    public VehicleTemplate getTemplateById(String templateId) throws Exception {
        String sql = "SELECT * FROM VehicleTemplates WHERE TemplateId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, templateId);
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
                template.setActive(rs.getBoolean("IsActive"));
                template.setCreatedAt(rs.getTimestamp("CreatedAt"));

                return template;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving template by ID", e);
        }
        return null;
    }

    public boolean updateTemplate(VehicleTemplate template) throws Exception {
        String sql = "UPDATE VehicleTemplates SET BrandName = ?, ModelName = ?, "
                + "BatteryCapacityKWH = ?, MaxChargingPowerKW_AC = ?, MaxChargingPowerKW_DC = ?, "
                + "SupportedConnectors = ? WHERE TemplateId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setNString(1, template.getBrandName());
            ps.setNString(2, template.getModelName());
            ps.setDouble(3, template.getBatteryCapacityKWH());

            if (template.getMaxChargingPowerKW_AC() != null) {
                ps.setDouble(4, template.getMaxChargingPowerKW_AC());
            } else {
                ps.setNull(4, java.sql.Types.DECIMAL);
            }

            if (template.getMaxChargingPowerKW_DC() != null) {
                ps.setDouble(5, template.getMaxChargingPowerKW_DC());
            } else {
                ps.setNull(5, java.sql.Types.DECIMAL);
            }

            ps.setNString(6, template.getSupportedConnectors());
            ps.setString(7, template.getTemplateId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error updating vehicle template", e);
        }
    }

    public boolean deleteTemplate(String templateId) throws Exception {
        String sql = "UPDATE VehicleTemplates SET IsActive = 0 WHERE TemplateId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, templateId);
            int result = ps.executeUpdate();

            if (result > 0) {
                System.out.println("✅ Template soft deleted successfully: " + templateId);
                return true;
            }
            return false;

        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error soft deleting template", e);
        }
    }

}

package dao;

import dto.Vehicle;
import utils.DBUtils;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VehicleDAO {

    private Vehicle mapResultSetToVehicle(ResultSet rs) throws SQLException {
        Vehicle vehicle = new Vehicle();
        vehicle.setVehicleId(rs.getString("VehicleId"));
        vehicle.setUserId(rs.getString("UserId"));
        vehicle.setLicensePlate(rs.getString("LicensePlate"));
        vehicle.setBrandName(rs.getNString("BrandName"));
        vehicle.setModelName(rs.getNString("ModelName"));
        vehicle.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));

        // Handle nullable Double fields properly
        Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
        vehicle.setMaxChargingPowerKW_AC(acPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_AC"));

        Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
        vehicle.setMaxChargingPowerKW_DC(dcPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_DC"));

        vehicle.setSupportedConnectors(rs.getNString("SupportedConnectors"));
        vehicle.setIsDefault(rs.getBoolean("IsDefault"));
        vehicle.setCreatedAt(rs.getTimestamp("CreatedAt"));
        return vehicle;
    }

    public boolean addVehicle(Vehicle vehicle) throws Exception {
        String sql = "INSERT INTO Vehicles (UserId, LicensePlate, BrandName, ModelName, BatteryCapacityKWH, "
                + "MaxChargingPowerKW_AC, MaxChargingPowerKW_DC, SupportedConnectors, IsDefault) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                // If this vehicle is being set as default, reset other vehicles first
                if (vehicle.isIsDefault()) {
                    try ( PreparedStatement resetPs = conn.prepareStatement(
                            "UPDATE Vehicles SET IsDefault = 0 WHERE UserId = ?")) {
                        resetPs.setString(1, vehicle.getUserId());
                        resetPs.executeUpdate();
                    }
                }

                // Insert new vehicle
                try ( PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, vehicle.getUserId());
                    ps.setString(2, vehicle.getLicensePlate());
                    ps.setNString(3, vehicle.getBrandName());
                    ps.setNString(4, vehicle.getModelName());
                    ps.setDouble(5, vehicle.getBatteryCapacityKWH());

                    if (vehicle.getMaxChargingPowerKW_AC() != null) {
                        ps.setDouble(6, vehicle.getMaxChargingPowerKW_AC());
                    } else {
                        ps.setNull(6, Types.DOUBLE);
                    }

                    if (vehicle.getMaxChargingPowerKW_DC() != null) {
                        ps.setDouble(7, vehicle.getMaxChargingPowerKW_DC());
                    } else {
                        ps.setNull(7, Types.DOUBLE);
                    }

                    ps.setNString(8, vehicle.getSupportedConnectors());
                    ps.setBoolean(9, vehicle.isIsDefault());

                    int result = ps.executeUpdate();
                    if (result > 0) {
                        ResultSet rs = ps.getGeneratedKeys();
                        if (rs.next()) {
                            vehicle.setVehicleId(rs.getString(1));
                        }
                        conn.commit();
                        System.out.println("Added vehicle: " + vehicle.getLicensePlate()
                                + " (Default: " + vehicle.isIsDefault() + ") for user: " + vehicle.getUserId());
                        return true;
                    }
                    conn.rollback();
                    return false;
                }
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            if (e.getMessage().toLowerCase().contains("duplicate")) {
                throw new Exception("Biển số xe đã được sử dụng", e);
            }
            throw new Exception("Error adding vehicle: " + e.getMessage(), e);
        }
    }

    // New method for toggling default status
    public boolean toggleVehicleDefault(String userId, String vehicleId, boolean newIsDefault) throws Exception {
        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            try {
                // If setting as default, reset other vehicles first
                if (newIsDefault) {
                    try ( PreparedStatement resetPs = conn.prepareStatement(
                            "UPDATE Vehicles SET IsDefault = 0 WHERE UserId = ? AND VehicleId != ?")) {
                        resetPs.setString(1, userId);
                        resetPs.setString(2, vehicleId);
                        resetPs.executeUpdate();
                    }
                }

                // Update the target vehicle
                try ( PreparedStatement updatePs = conn.prepareStatement(
                        "UPDATE Vehicles SET IsDefault = ? WHERE VehicleId = ? AND UserId = ?")) {
                    updatePs.setBoolean(1, newIsDefault);
                    updatePs.setString(2, vehicleId);
                    updatePs.setString(3, userId);

                    int result = updatePs.executeUpdate();
                    if (result > 0) {
                        conn.commit();
                        System.out.println("Toggled default status for vehicle: " + vehicleId + " to " + newIsDefault);
                        return true;
                    }
                    conn.rollback();
                    return false;
                }
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error toggling vehicle default status", e);
        }
    }

    public List<Vehicle> getVehiclesByUserId(String userId) throws Exception {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM Vehicles WHERE UserId = ? ORDER BY IsDefault DESC, CreatedAt DESC";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                vehicles.add(mapResultSetToVehicle(rs));
            }
            System.out.println("✅ Retrieved " + vehicles.size() + " vehicles for user: " + userId);
            return vehicles;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving vehicles by user ID", e);
        }
    }

    public Vehicle getDefaultVehicleByUserId(String userId) throws Exception {
    String sql = "SELECT VehicleId, UserId, LicensePlate, BrandName, ModelName, "
               + "BatteryCapacityKWH, MaxChargingPowerKW_AC, MaxChargingPowerKW_DC, SupportedConnectors "
               + "FROM Vehicles WHERE UserId = ? AND IsDefault = 1";

    try (Connection conn = DBUtils.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, userId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            Vehicle vehicle = new Vehicle();
            vehicle.setVehicleId(rs.getString("VehicleId"));
            vehicle.setUserId(rs.getString("UserId"));
            vehicle.setLicensePlate(rs.getString("LicensePlate"));
            vehicle.setBrandName(rs.getNString("BrandName"));
            vehicle.setModelName(rs.getNString("ModelName"));
            vehicle.setBatteryCapacityKWH(rs.getDouble("BatteryCapacityKWH"));

            Object acPowerObj = rs.getObject("MaxChargingPowerKW_AC");
            vehicle.setMaxChargingPowerKW_AC(acPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_AC"));

            Object dcPowerObj = rs.getObject("MaxChargingPowerKW_DC");
            vehicle.setMaxChargingPowerKW_DC(dcPowerObj == null ? null : rs.getDouble("MaxChargingPowerKW_DC"));

            vehicle.setSupportedConnectors(rs.getNString("SupportedConnectors"));

            System.out.println("✅ Retrieved default vehicle for user: " + userId);
            return vehicle;
        }

        System.out.println("❌ No default vehicle found for user: " + userId);
        return null;

    } catch (SQLException e) {
        e.printStackTrace();
        throw new Exception("Error retrieving default vehicle for user ID", e);
    }
}

    public Vehicle getVehicleById(String vehicleId) throws Exception {
        String sql = "SELECT * FROM Vehicles WHERE VehicleId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, vehicleId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Vehicle vehicle = mapResultSetToVehicle(rs);
                System.out.println("Retrieved vehicle: " + vehicle.getLicensePlate());
                return vehicle;
            }
            System.out.println("Vehicle not found: " + vehicleId);
            return null;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error retrieving vehicle by ID", e);
        }
    }

    public boolean updateVehicle(Vehicle vehicle) throws Exception {
        String sql = "UPDATE Vehicles SET LicensePlate = ?, BrandName = ?, ModelName = ?, "
                + "BatteryCapacityKWH = ?, MaxChargingPowerKW_AC = ?, MaxChargingPowerKW_DC = ?, "
                + "SupportedConnectors = ? WHERE VehicleId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, vehicle.getLicensePlate());
            ps.setNString(2, vehicle.getBrandName());
            ps.setNString(3, vehicle.getModelName());
            ps.setDouble(4, vehicle.getBatteryCapacityKWH());
            if (vehicle.getMaxChargingPowerKW_AC() != null) {
                ps.setDouble(5, vehicle.getMaxChargingPowerKW_AC());
            } else {
                ps.setNull(5, Types.DOUBLE);
            }
            if (vehicle.getMaxChargingPowerKW_DC() != null) {
                ps.setDouble(6, vehicle.getMaxChargingPowerKW_DC());
            } else {
                ps.setNull(6, Types.DOUBLE);
            }
            ps.setNString(7, vehicle.getSupportedConnectors());
            ps.setString(8, vehicle.getVehicleId());

            int result = ps.executeUpdate();
            if (result > 0) {
                System.out.println("✅ Updated vehicle: " + vehicle.getLicensePlate());
                return true;
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            if (e.getMessage().toLowerCase().contains("duplicate")) {
                throw new Exception("Biển số xe đã được sử dụng", e);
            }
            throw new Exception("Error updating vehicle", e);
        }
    }

    public boolean deleteVehicle(String vehicleId) throws Exception {
        String sql = "DELETE FROM Vehicles WHERE VehicleId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, vehicleId);
            int result = ps.executeUpdate();
            if (result > 0) {
                System.out.println("✅ Deleted vehicle: " + vehicleId);
                return true;
            }
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error deleting vehicle", e);
        }
    }

//    public boolean setDefaultVehicle(String userId, String vehicleId) throws Exception {
//        try ( Connection conn = DBUtils.getConnection()) {
//            conn.setAutoCommit(false);
//
//            try ( PreparedStatement resetPs = conn.prepareStatement("UPDATE Vehicles SET IsDefault = 0 WHERE UserId = ?");  PreparedStatement setPs = conn.prepareStatement("UPDATE Vehicles SET IsDefault = 1 WHERE VehicleId = ?")) {
//
//                // Reset all vehicles for this user to non-default
//                resetPs.setString(1, userId);
//                resetPs.executeUpdate();
//
//                // Set the specified vehicle as default
//                setPs.setString(1, vehicleId);
//                int result = setPs.executeUpdate();
//
//                conn.commit();
//                if (result > 0) {
//                    System.out.println("✅ Set default vehicle: " + vehicleId + " for user: " + userId);
//                    return true;
//                }
//                return false;
//            } catch (SQLException e) {
//                conn.rollback();
//                throw e;
//            }
//        } catch (SQLException e) {
//            e.printStackTrace();
//            throw new Exception("Error setting default vehicle", e);
//        }
//    }

    public boolean licensePlateExists(String licensePlate) throws Exception {
        String sql = "SELECT COUNT(*) FROM Vehicles WHERE LicensePlate = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, licensePlate);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new Exception("Error checking if license plate exists", e);
        }
        return false;
    }
    
    public double getTotalEnergyByVehicle(String vehicleId) {
    double totalEnergy = 0.0;
    String sql = "SELECT ISNULL(SUM(EnergyDeliveredKWH), 0) AS TotalKwh " +
                 "FROM ChargingSessions " +
                 "WHERE VehicleId = ? AND Status = 'Completed'";

    try (Connection conn = DBUtils.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setString(1, vehicleId);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                totalEnergy = rs.getDouble("TotalKwh");
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
        System.out.println("[DEBUG ERROR] getTotalEnergyByVehicle failed for VehicleId: " + vehicleId);
    }
    return totalEnergy;
}
}

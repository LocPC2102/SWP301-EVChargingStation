/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import static utils.DBUtils.getConnection;

/**
 *
 * @author Dep Bo
 */
public class ChargingSessionDAO {

    public double getTotalKWhByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(EnergyDeliveredKWH) AS TotalKWh FROM ChargingSessions "
                + "WHERE UserId = ? AND Status = 'Completed'";
        try ( Connection conn = getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble("TotalKWh");
            }
        }
        return 0;
    }

    public int getTotalChargingSessionsByUserId(String userId) throws SQLException, Exception {
        String sql = "SELECT COUNT(*) AS TotalChargingSessions "
                + "FROM ChargingSessions "
                + "WHERE UserId = ?";

        try ( Connection conn = getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("TotalChargingSessions");
                }
            }
        }
        return 0; // nếu user chưa có session nào
    }

    public String getTotalChargingTimeByUser(String userId) throws SQLException, Exception {
        String sql = "SELECT SUM(DATEDIFF(SECOND, StartTime, EndTime)) AS TotalSeconds\n" +
                        "FROM ChargingSessions\n" +
                        "WHERE UserId = ?\n" +
                        "AND EndTime IS NOT NULL\n" +
                        "AND Status IN ('Active', 'Completed')";

        try ( Connection conn = getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);

            try ( ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    long totalSeconds = rs.getLong("TotalSeconds");

                    long hours = totalSeconds / 3600;
                    long minutes = (totalSeconds % 3600) / 60;

                    return hours + "h " + minutes + "m";
                }
            }
        }

        return "0h 0m";
    }
}

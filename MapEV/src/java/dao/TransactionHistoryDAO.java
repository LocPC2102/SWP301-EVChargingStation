/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import dto.TransactionHistoryDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import utils.DBUtils;

/**
 *
 * @author Dep Bo
 */
public class TransactionHistoryDAO {

    public List<TransactionHistoryDTO> getTransactionsByUserId(String userId) {
        List<TransactionHistoryDTO> list = new ArrayList<>();
        String sql = "SELECT \n"
                + "t.TransactionId,\n"
                + "t.UserId,\n"
                + "t.TransactionType,\n"
                + "t.Amount,\n"
                + "t.Status,\n"
                + "t.CreatedAt,\n"
                + "t.WalletBalanceAfter,\n"
                + //                    "t.PaymentDetails,\n" +
                "cs.EnergyDeliveredKWH,\n"
                + "cs.StartTime,\n"
                + "cs.EndTime,\n"
                + "v.LicensePlate,\n"
                + "c.ChargingType,\n"
                + "cp.PoleName,\n"
                + "s.Name AS StationName,\n"
                + "s.Address AS StationAddress\n"
                + "FROM Transactions t\n"
                + "LEFT JOIN ChargingSessions cs ON t.SessionId = cs.SessionId\n"
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId\n"
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId AND cs.PoleId = c.PoleId\n"
                + "LEFT JOIN ChargingPoles cp ON cs.PoleId = cp.PoleId\n"
                + "LEFT JOIN ChargingStations s ON cp.StationId = s.StationId\n"
                + "WHERE t.UserId = ?\n"
                + "ORDER BY t.CreatedAt DESC;";
        System.out.println("[DAO DEBUG] SQL: " + sql);
        System.out.println("[DAO DEBUG] userId = " + userId);

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB!");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                TransactionHistoryDTO dto = new TransactionHistoryDTO();

                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setUserId(rs.getString("UserId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setStatus(rs.getString("Status"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));

                // Wallet balance
                double walletBalanceAfter = rs.getDouble("WalletBalanceAfter");
                if (!rs.wasNull()) {
                    dto.setWalletBalanceAfter(walletBalanceAfter);
                }

//                dto.setPaymentDetails(rs.getString("PaymentDetails"));

                // -------------------------
                // Thêm các thông tin mới
                // Energy delivered
                double energyDelivered = rs.getDouble("EnergyDeliveredKWH");
                if (!rs.wasNull()) {
                    dto.setEnergyDeliveredKWH(energyDelivered);
                } else {
                    dto.setEnergyDeliveredKWH(null);
                }

                // Vehicle
                dto.setLicensePlate(rs.getString("LicensePlate"));

                // Charging connector & pole
                dto.setChargingType(rs.getString("ChargingType"));
                dto.setPoleName(rs.getString("PoleName"));

                // Station info
                dto.setStationName(rs.getString("StationName"));
                dto.setStationAddress(rs.getString("StationAddress"));

                list.add(dto);

                System.out.println("[DAO DEBUG] Giao dịch load: "
                        + "ID=" + dto.getTransactionId()
                        + ", Type=" + dto.getTransactionType()
                        + ", Amount=" + dto.getAmount()
                        + ", Status=" + dto.getStatus()
                        + ", CreatedAt=" + dto.getCreatedAt()
                        + ", WalletAfter=" + dto.getWalletBalanceAfter()
//                        + ", PaymentDetails=" + dto.getPaymentDetails()
                        + ", Energy=" + dto.getEnergyDeliveredKWH()
                        + ", License=" + dto.getLicensePlate()
                        + ", ChargingType=" + dto.getChargingType()
                        + ", Pole=" + dto.getPoleName()
                        + ", Station=" + dto.getStationName()
                        + ", Address=" + dto.getStationAddress());
            }

            System.out.println("[DAO DEBUG] Số giao dịch load được: " + list.size());
        } catch (Exception e) {
            System.out.println("[DAO ERROR] " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }

}

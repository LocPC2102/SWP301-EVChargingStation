package dao;

import dto.ChargingSessionDTO;
import dto.TransactionDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class TransactionDAO {

    // Thêm method đếm tổng số transactions
    public int getTotalTransactionCount(String userId) {
        String sql = "SELECT COUNT(*) FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "WHERE t.UserId = ? OR ui.UserId = ?";

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userId);
            ps.setString(2, userId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            System.out.println("[DAO ERROR] getTotalTransactionCount: - TransactionDAO.java:31" + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Overload method để đếm theo transaction type
    public int getTotalTransactionCount(String userId, String transactionType) {
        StringBuilder sql = new StringBuilder(
                "SELECT COUNT(*) FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "WHERE (t.UserId = ? OR ui.UserId = ?)");

        if (transactionType != null && !transactionType.isEmpty() && !transactionType.equalsIgnoreCase("all")) {
            sql.append(" AND t.TransactionType = ?");
        }

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            ps.setString(1, userId);
            ps.setString(2, userId);

            if (transactionType != null && !transactionType.isEmpty() && !transactionType.equalsIgnoreCase("all")) {
                ps.setString(3, transactionType);
            }

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (Exception e) {
            System.out.println("[DAO ERROR] getTotalTransactionCount with type: " + e.getMessage());
            e.printStackTrace();
        }
        return 0;
    }

    // Sửa method getTransactionsByUserId để hỗ trợ pagination
    public List<TransactionDTO> getTransactionsByUserId(String userId, int page, int pageSize) {
        List<TransactionDTO> list = new ArrayList<>();

        // Tính offset
        int offset = (page - 1) * pageSize;

        String sql = "SELECT "
                + "t.TransactionId, "
                + "t.TransactionType, "
                + "t.Amount, "
                + "t.PaymentDetails, "
                + "t.WalletBalanceBefore, "
                + "t.WalletBalanceAfter, "
                + "t.Status, "
                + "t.CreatedAt, "
                + "t.UpdatedAt, "
                + "t.UserInvoiceId, "
                + "ui.InvoiceNumber, "
                + "ui.PaymentMethod, "
                + "COALESCE(ui.UserId, t.UserId) AS UserId, "
                + "u.FullName AS UserFullName, "
                + "cs.SessionId, "
                + "cs.EnergyDeliveredKWH, "
                + "cs.StartTime AS SessionStartTime, "
                + "cs.EndTime AS SessionEndTime, "
                + "v.LicensePlate, "
                + "v.BrandName AS VehicleBrand, "
                + "v.ModelName AS VehicleModel, "
                + "c.ChargingType, "
                + "cp.PoleName, "
                + "st.StationName, "
                + "st.Address AS StationAddress "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN Users u ON COALESCE(ui.UserId, t.UserId) = u.UserId "
                + "LEFT JOIN ChargingSessions cs ON ui.SessionId = cs.SessionId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "LEFT JOIN ChargingStations st ON cp.StationId = st.StationId "
                + "WHERE t.UserId = ? OR ui.UserId = ? "
                + "ORDER BY t.CreatedAt DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY"; // SQL Server pagination

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB! - TransactionDAO.java:84");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setString(2, userId);
            ps.setInt(3, offset);
            ps.setInt(4, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                // ...existing code để map ResultSet sang TransactionDTO...
                TransactionDTO dto = new TransactionDTO();
                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setPaymentDetails(rs.getString("PaymentDetails"));
                dto.setStatus(rs.getString("Status"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                double wbAfter = rs.getDouble("WalletBalanceAfter");
                dto.setWalletBalanceAfter(rs.wasNull() ? null : wbAfter);

                double wbBefore = rs.getDouble("WalletBalanceBefore");
                dto.setWalletBalanceBefore(rs.wasNull() ? null : wbBefore);

                dto.setUserInvoiceId(rs.getString("UserInvoiceId"));
                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));
                dto.setUserId(rs.getString("UserId"));
                dto.setUserFullName(rs.getString("UserFullName"));
                dto.setSessionId(rs.getString("SessionId"));
                dto.setEnergyDeliveredKWH(rs.getObject("EnergyDeliveredKWH") != null ? rs.getDouble("EnergyDeliveredKWH") : null);
                dto.setLicensePlate(rs.getString("LicensePlate"));
                dto.setVehicleBrand(rs.getString("VehicleBrand"));
                dto.setVehicleModel(rs.getString("VehicleModel"));
                dto.setChargingType(rs.getString("ChargingType"));
                dto.setPoleName(rs.getString("PoleName"));
                dto.setStationName(rs.getString("StationName"));
                dto.setStationAddress(rs.getString("StationAddress"));

                list.add(dto);
            }
            System.out.println("[DAO DEBUG] Trang - TransactionDAO.java:128" + page + " load được: " + list.size() + " giao dịch");
        } catch (Exception e) {
            System.out.println("[DAO ERROR] - TransactionDAO.java:130" + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Overload method để hỗ trợ filter theo transaction type
    public List<TransactionDTO> getTransactionsByUserId(String userId, int page, int pageSize, String transactionType) {
        List<TransactionDTO> list = new ArrayList<>();

        // Tính offset
        int offset = (page - 1) * pageSize;

        StringBuilder sql = new StringBuilder(
                "SELECT "
                + "t.TransactionId, "
                + "t.TransactionType, "
                + "t.Amount, "
                + "t.PaymentDetails, "
                + "t.WalletBalanceBefore, "
                + "t.WalletBalanceAfter, "
                + "t.Status, "
                + "t.CreatedAt, "
                + "t.UpdatedAt, "
                + "t.UserInvoiceId, "
                + "ui.InvoiceNumber, "
                + "ui.PaymentMethod, "
                + "COALESCE(ui.UserId, t.UserId) AS UserId, "
                + "u.FullName AS UserFullName, "
                + "cs.SessionId, "
                + "cs.EnergyDeliveredKWH, "
                + "cs.StartTime AS SessionStartTime, "
                + "cs.EndTime AS SessionEndTime, "
                + "v.LicensePlate, "
                + "v.BrandName AS VehicleBrand, "
                + "v.ModelName AS VehicleModel, "
                + "c.ChargingType, "
                + "cp.PoleName, "
                + "st.StationName, "
                + "st.Address AS StationAddress "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN Users u ON COALESCE(ui.UserId, t.UserId) = u.UserId "
                + "LEFT JOIN ChargingSessions cs ON ui.SessionId = cs.SessionId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "LEFT JOIN ChargingStations st ON cp.StationId = st.StationId "
                + "WHERE (t.UserId = ? OR ui.UserId = ?)");

        if (transactionType != null && !transactionType.isEmpty() && !transactionType.equalsIgnoreCase("all")) {
            sql.append(" AND t.TransactionType = ?");
        }

        sql.append(" ORDER BY t.CreatedAt DESC ")
                .append("OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB!");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql.toString());
            int paramIndex = 1;
            ps.setString(paramIndex++, userId);
            ps.setString(paramIndex++, userId);

            if (transactionType != null && !transactionType.isEmpty() && !transactionType.equalsIgnoreCase("all")) {
                ps.setString(paramIndex++, transactionType);
            }

            ps.setInt(paramIndex++, offset);
            ps.setInt(paramIndex++, pageSize);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TransactionDTO dto = new TransactionDTO();
                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setPaymentDetails(rs.getString("PaymentDetails"));
                dto.setStatus(rs.getString("Status"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));

                double wbAfter = rs.getDouble("WalletBalanceAfter");
                dto.setWalletBalanceAfter(rs.wasNull() ? null : wbAfter);

                double wbBefore = rs.getDouble("WalletBalanceBefore");
                dto.setWalletBalanceBefore(rs.wasNull() ? null : wbBefore);

                dto.setUserInvoiceId(rs.getString("UserInvoiceId"));
                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));
                dto.setUserId(rs.getString("UserId"));
                dto.setUserFullName(rs.getString("UserFullName"));
                dto.setSessionId(rs.getString("SessionId"));
                dto.setEnergyDeliveredKWH(rs.getObject("EnergyDeliveredKWH") != null ? rs.getDouble("EnergyDeliveredKWH") : null);
                dto.setLicensePlate(rs.getString("LicensePlate"));
                dto.setVehicleBrand(rs.getString("VehicleBrand"));
                dto.setVehicleModel(rs.getString("VehicleModel"));
                dto.setChargingType(rs.getString("ChargingType"));
                dto.setPoleName(rs.getString("PoleName"));
                dto.setStationName(rs.getString("StationName"));
                dto.setStationAddress(rs.getString("StationAddress"));

                list.add(dto);
            }
            System.out.println("[DAO DEBUG] Trang " + page + " load được: " + list.size() + " giao dịch (filter type: " + transactionType + ")");
        } catch (Exception e) {
            System.out.println("[DAO ERROR] " + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    // Giữ lại method cũ để tương thích ngược
    public List<TransactionDTO> getTransactionsByUserId(String userId) {
        return getTransactionsByUserId(userId, 1, 20); // Default: page 1, 20 items
    }

    public List<TransactionDTO> getTransactionsByDateRange(String userId, String fromDate, String toDate) {
        List<TransactionDTO> list = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT "
                + "t.TransactionId, t.TransactionType, t.Amount, t.PaymentDetails, "
                + "t.WalletBalanceBefore, t.WalletBalanceAfter, t.Status, t.CreatedAt, t.UpdatedAt, "
                + "t.UserInvoiceId, "
                + "ui.InvoiceNumber, "
                + "ui.PaymentMethod, "
                + "COALESCE(ui.UserId, t.UserId) AS UserId, "
                + "u.FullName AS UserFullName, "
                + "cs.SessionId, cs.EnergyDeliveredKWH, cs.StartTime AS SessionStartTime, cs.EndTime AS SessionEndTime, "
                + "v.LicensePlate, v.BrandName AS VehicleBrand, v.ModelName AS VehicleModel, "
                + "c.ChargingType, cp.PoleName, st.StationName, st.Address AS StationAddress "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN Users u ON COALESCE(ui.UserId, t.UserId) = u.UserId "
                + "LEFT JOIN ChargingSessions cs ON ui.SessionId = cs.SessionId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors c ON cs.ConnectorId = c.ConnectorId "
                + "LEFT JOIN ChargingPoles cp ON c.PoleId = cp.PoleId "
                + "LEFT JOIN ChargingStations st ON cp.StationId = st.StationId "
                + "WHERE (t.UserId = ? OR ui.UserId = ?) ");

        if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
            sql.append(" AND CAST(t.CreatedAt AS DATE) BETWEEN ? AND ? ");
        }

        sql.append(" ORDER BY t.CreatedAt DESC");

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Khong the ket noi voi db! - TransactionDAO.java:174");
                return list;
            }

            PreparedStatement ps = conn.prepareStatement(sql.toString());
            ps.setString(1, userId);
            ps.setString(2, userId);

            if (fromDate != null && !fromDate.isEmpty() && toDate != null && !toDate.isEmpty()) {
                ps.setString(3, fromDate);
                ps.setString(4, toDate);
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                TransactionDTO dto = new TransactionDTO();
                dto.setTransactionId(rs.getString("TransactionId"));
                dto.setTransactionType(rs.getString("TransactionType"));
                dto.setAmount(rs.getDouble("Amount"));
                dto.setPaymentDetails(rs.getString("PaymentDetails"));

                double wbAfter = rs.getDouble("WalletBalanceAfter");
                dto.setWalletBalanceAfter(rs.wasNull() ? null : wbAfter);

                double wbBefore = rs.getDouble("WalletBalanceBefore");
                dto.setWalletBalanceBefore(rs.wasNull() ? null : wbBefore);

                dto.setStatus(rs.getString("Status"));
                dto.setCreatedAt(rs.getTimestamp("CreatedAt"));
                dto.setUpdatedAt(rs.getTimestamp("UpdatedAt"));
                dto.setUserInvoiceId(rs.getString("UserInvoiceId"));
                dto.setInvoiceNumber(rs.getString("InvoiceNumber"));
                dto.setUserId(rs.getString("UserId"));
                dto.setUserFullName(rs.getString("UserFullName"));

                dto.setSessionId(rs.getString("SessionId"));
                dto.setEnergyDeliveredKWH(rs.getObject("EnergyDeliveredKWH") != null ? rs.getDouble("EnergyDeliveredKWH") : null);
                dto.setLicensePlate(rs.getString("LicensePlate"));
                dto.setVehicleBrand(rs.getString("VehicleBrand"));
                dto.setVehicleModel(rs.getString("VehicleModel"));
                dto.setChargingType(rs.getString("ChargingType"));
                dto.setPoleName(rs.getString("PoleName"));
                dto.setStationName(rs.getString("StationName"));
                dto.setStationAddress(rs.getString("StationAddress"));

                list.add(dto);
            }
            System.out.println("[DAO DEBUG] Tổng giao dịch (filter) load được: - TransactionDAO.java:221" + list.size());
        } catch (Exception e) {
            System.out.println("[DAO ERROR] - TransactionDAO.java:223" + e.getMessage());
            e.printStackTrace();
        }
        return list;
    }

    public List<ChargingSessionDTO> getChargingSessionsByTransactionId(String transactionId) {
        List<ChargingSessionDTO> sessions = new ArrayList<>();
        String sql = "SELECT DISTINCT "
                + "cs.SessionId, "
                + "cs.StartTime, "
                + "cs.EndTime, "
                + "cs.EnergyDeliveredKWH, "
                + "cs.TotalCost, "
                + "cs.Status, "
                + "cs.CreatedAt, "
                + "st.StationName, "
                + "v.LicensePlate, "
                + "v.BrandName AS VehicleBrand, "
                + "v.ModelName AS VehicleModel "
                + "FROM Transactions t "
                + "LEFT JOIN UserInvoices ui ON t.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN ChargingSessions cs ON cs.UserInvoiceId = ui.UserInvoiceId "
                + "LEFT JOIN Vehicles v ON cs.VehicleId = v.VehicleId "
                + "LEFT JOIN Connectors conn ON cs.ConnectorId = conn.ConnectorId "
                + "LEFT JOIN ChargingPoles cp ON conn.PoleId = cp.PoleId "
                + "LEFT JOIN ChargingStations st ON cp.StationId = st.StationId "
                + "WHERE t.TransactionId = ? "
                + "AND cs.SessionId IS NOT NULL "
                + "ORDER BY cs.StartTime DESC";

        System.out.println("[DAO DEBUG] getChargingSessionsByTransactionId SQL: - TransactionDAO.java:254" + sql);
        System.out.println("[DAO DEBUG] transactionId = - TransactionDAO.java:255" + transactionId);

        try ( Connection conn = DBUtils.getConnection()) {
            if (conn == null) {
                System.out.println("[DAO DEBUG] Không thể kết nối DB! - TransactionDAO.java:259");
                return sessions;
            }

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, transactionId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChargingSessionDTO session = new ChargingSessionDTO();

                // Core session info
                session.setSessionId(rs.getString("SessionId"));
                session.setStartTime(rs.getTimestamp("StartTime"));
                session.setEndTime(rs.getTimestamp("EndTime"));
                session.setEnergyDeliveredkWh(rs.getFloat("EnergyDeliveredKWH"));
                session.setTotalCost(rs.getFloat("TotalCost"));
                session.setStatus(rs.getString("Status"));
                session.setCreatedAt(rs.getTimestamp("CreatedAt"));

                // Station info
                session.setStationName(rs.getString("StationName"));

                // Vehicle info
                session.setLicensePlate(rs.getString("LicensePlate"));
                String vehicleBrand = rs.getString("VehicleBrand");
                String vehicleModel = rs.getString("VehicleModel");
                if (vehicleBrand != null && vehicleModel != null) {
                    session.setVehicleName(vehicleBrand + " " + vehicleModel);
                } else if (vehicleBrand != null) {
                    session.setVehicleName(vehicleBrand);
                } else if (vehicleModel != null) {
                    session.setVehicleName(vehicleModel);
                }

                sessions.add(session);

                System.out.println("[DAO DEBUG] Session loaded: ID= - TransactionDAO.java:297" + session.getSessionId()
                        + ", Station=" + session.getStationName()
                        + ", Energy=" + session.getEnergyDeliveredkWh() + "kWh"
                        + ", Cost=" + session.getTotalCost());
            }

            System.out.println("[DAO DEBUG] Total sessions loaded: - TransactionDAO.java:303" + sessions.size());

        } catch (Exception e) {
            System.out.println("[DAO ERROR] getChargingSessionsByTransactionId: - TransactionDAO.java:306" + e.getMessage());
            e.printStackTrace();
        }

        return sessions;
    }

    public boolean processChargingPayment(String userId, String sessionId, double amount, double currentWalletBalance) {
        String insertTransactionSQL = "INSERT INTO Transactions "
                + "(TransactionId, UserId, SessionId, TransactionType, Amount, "
                + "PaymentMethod, WalletBalanceBefore, WalletBalanceAfter, "
                + "Status, Description, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, 'CHARGE_PAYMENT', ?, 'WALLET', ?, ?, 'Completed', ?, GETDATE(), GETDATE())";

        String updateWalletSQL = "UPDATE Users SET WalletBalance = ?, UpdatedAt = GETDATE() WHERE UserId = ?";

        try ( Connection conn = DBUtils.getConnection()) {
            conn.setAutoCommit(false);

            String transactionId = java.util.UUID.randomUUID().toString();
            double newWalletBalance = currentWalletBalance - amount;
            String description = "Payment for charging session " + sessionId;

            // Insert transaction record
            try ( PreparedStatement ps = conn.prepareStatement(insertTransactionSQL)) {
                ps.setString(1, transactionId);
                ps.setString(2, userId);
                ps.setString(3, sessionId);
                ps.setDouble(4, amount);
                ps.setDouble(5, currentWalletBalance);
                ps.setDouble(6, newWalletBalance);
                ps.setString(7, description);

                int result = ps.executeUpdate();
                if (result <= 0) {
                    conn.rollback();
                    System.out.println("[ERROR] Failed to insert transaction record - TransactionDAO.java:342");
                    return false;
                }
                System.out.println("[DEBUG] Transaction record inserted: - TransactionDAO.java:345" + transactionId);
            }

            // Update user wallet balance
            try ( PreparedStatement ps = conn.prepareStatement(updateWalletSQL)) {
                ps.setDouble(1, newWalletBalance);
                ps.setString(2, userId);

                int result = ps.executeUpdate();
                if (result <= 0) {
                    conn.rollback();
                    System.out.println("[ERROR] Failed to update wallet balance - TransactionDAO.java:356");
                    return false;
                }

                System.out.println("[DEBUG] Wallet balance updated: - TransactionDAO.java:360" + newWalletBalance);
            }

            conn.commit();
            System.out.println("[DEBUG] Charging payment processed successfully - TransactionDAO.java:364");
            System.out.println("[DEBUG] Transaction ID: - TransactionDAO.java:365" + transactionId);
            System.out.println("[DEBUG] Amount: - TransactionDAO.java:366" + amount);
            System.out.println("[DEBUG] New wallet balance: - TransactionDAO.java:367" + newWalletBalance);

            return true;

        } catch (Exception e) {
            System.out.println("[ERROR] Error processing charging payment: - TransactionDAO.java:372" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public boolean createTransaction(TransactionDTO transaction) {
        String sql = "INSERT INTO Transactions "
                + "(TransactionId, UserId, TransactionType, Amount, PaymentDetails, Status, "
                + "WalletBalanceBefore, WalletBalanceAfter, CreatedAt, UpdatedAt) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";

        System.out.println("[DAO DEBUG] Creating transaction: Type= - TransactionDAO.java:384" + transaction.getTransactionType()
                + ", Amount=" + transaction.getAmount()
                + ", Status=" + transaction.getStatus()
                + ", UserId=" + transaction.getUserId());

        try ( Connection conn = DBUtils.getConnection();  PreparedStatement ps = conn.prepareStatement(sql)) {

            // Generate unique TransactionId
            String transactionId = java.util.UUID.randomUUID().toString();

            ps.setString(1, transactionId);
            ps.setString(2, transaction.getUserId());
            ps.setString(3, transaction.getTransactionType());
            ps.setDouble(4, transaction.getAmount());
            ps.setString(5, transaction.getPaymentDetails());
            ps.setString(6, transaction.getStatus());

            // Handle wallet balance before
            if (transaction.getWalletBalanceBefore() != null) {
                ps.setDouble(7, transaction.getWalletBalanceBefore());
            } else {
                ps.setNull(7, java.sql.Types.DECIMAL);
            }

            // Handle wallet balance after
            if (transaction.getWalletBalanceAfter() != null) {
                ps.setDouble(8, transaction.getWalletBalanceAfter());
            } else {
                ps.setNull(8, java.sql.Types.DECIMAL);
            }

            int result = ps.executeUpdate();

            if (result > 0) {
                transaction.setTransactionId(transactionId);
                System.out.println("[DAO DEBUG] Transaction created successfully with ID: - TransactionDAO.java:419" + transactionId);
                return true;
            }

            System.out.println("[DAO DEBUG] Failed to create transaction - TransactionDAO.java:423");
            return false;

        } catch (Exception e) {
            System.out.println("[DAO ERROR] createTransaction: - TransactionDAO.java:427" + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}

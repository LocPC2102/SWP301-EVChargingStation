package job;

import utils.EmailUtil;
import dao.ChargingSessionDAO;
import dao.BookingDAO;
import dto.ChargingSessionDTO;
import dto.BookingDTO;
import dto.User;
import dao.UserDAO;
import java.util.List;

public class EmailNotificationService {

    private ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
    private BookingDAO bookingDAO = new BookingDAO();
    private UserDAO userDAO = new UserDAO();

    public void notifyStationStatusChange(String stationId, String stationName, String newStatus) {
        try {
            System.out.println("[EMAIL SERVICE] ===== STATION STATUS CHANGE =====");
            System.out.println("[EMAIL SERVICE] Station: " + stationName + " → " + newStatus);

            if (!"Maintenance".equals(newStatus) && !"Inactive".equals(newStatus)) {
                System.out.println("[EMAIL SERVICE] Status is " + newStatus + " - No notification needed");
                return;
            }

            // 1. LẤY ACTIVE SESSIONS (người đang charging)
            List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByStation(stationId);

            // 2. LẤY ACTIVE BOOKINGS (người đã đặt trước)
            List<BookingDTO> activeBookings = bookingDAO.getActiveBookingsForStation(stationId);

            System.out.println("[EMAIL SERVICE] Found " + activeSessions.size() + " active sessions");
            System.out.println("[EMAIL SERVICE] Found " + activeBookings.size() + " active bookings");
            int sessionEmailsSent = 0;
            int bookingEmailsSent = 0;
            // 3. XỬ LÝ CHARGING SESSIONS - CHỈ GỬI CHO USER ĐANG CHARGING
            for (ChargingSessionDTO session : activeSessions) {
                try {
                    String sessionId = session.getSessionId();
                    String sessionStatus = session.getStatus();

                    System.out.println("[EMAIL SERVICE] Processing session: " + sessionId + ", Status: " + sessionStatus);

                    // ✅ KIỂM TRA NULL
                    if (sessionStatus == null) {
                        System.out.println("[EMAIL SERVICE] ⚠️ Skip session " + sessionId + " - Status is NULL");
                        continue;
                    }

                    // ✅ KIỂM TRA: Session đã kết thúc chưa?
                    if (session.getEndTime() != null) {
                        System.out.println("[EMAIL SERVICE] ⚠️ Skip session " + sessionId + " - Already ended");
                        continue;
                    }

                    // ✅ KIỂM TRA: Session có Status = 'Active' không?
                    if (!"Active".equals(sessionStatus)) {
                        System.out.println("[EMAIL SERVICE] ⚠️ Skip session " + sessionId + " - Status is " + sessionStatus);
                        continue;
                    }

                    User user = userDAO.getUserById(session.getUserId());

                    if (user == null || user.getEmail() == null) {
                        System.out.println("[EMAIL SERVICE] Skip session " + session.getSessionId() + " - No user/email");
                        continue;
                    }

                    boolean stopped = sessionDAO.stopChargingSession(session.getSessionId());

                    if (stopped) {
                        ChargingSessionDTO stoppedSession = sessionDAO.getSessionByIdAfterStop(session.getSessionId());
                        double energyDelivered = stoppedSession != null ? stoppedSession.getEnergyDeliveredKWH() : 0.0;

                        sendChargingStoppedEmail(
                                user.getEmail(),
                                user.getFullName(),
                                stationName,
                                newStatus,
                                energyDelivered
                        );

                        System.out.println("[EMAIL SERVICE] Sent email to: " + user.getEmail()
                                + " (Session: " + session.getSessionId() + ", Energy: " + energyDelivered + " kWh)");
                    } else {
                        System.out.println("[EMAIL SERVICE] Failed to stop session: " + session.getSessionId());
                    }

                } catch (Exception e) {
                    System.out.println("[EMAIL SERVICE ERROR] Session " + session.getSessionId() + ": " + e.getMessage());
                    e.printStackTrace();
                }
            }

            // 4. XỬ LÝ BOOKINGS - CHỈ GỬI CHO USER ĐÃ BOOKING
            for (BookingDTO booking : activeBookings) {
                try {
                    // ✅ LOAD USER INFO
                    User user = userDAO.getUserById(booking.getUserId());
                    if (booking.getEndTime() != null && booking.getEndTime().before(new java.util.Date())) {
                        System.out.println("[EMAIL SERVICE] Skip booking " + booking.getBookingId() + " - Already expired");
                        continue;
                    }
                    if (!"Active".equals(booking.getStatus())) {
                        System.out.println("[EMAIL SERVICE] Skip booking " + booking.getBookingId() + " - Status is " + booking.getStatus());
                        continue;
                    }
                    if (user == null || user.getEmail() == null) {
                        System.out.println("[EMAIL SERVICE] Skip booking " + booking.getBookingId() + " - No user/email");
                        continue;
                    }

                    // ✅ CANCEL BOOKING & REFUND
                    boolean cancelled = bookingDAO.cancelBookingWithRefund(
                            booking.getBookingId(),
                            booking.getUserId()
                    );

                    if (cancelled) {
                        // ✅ GỬI EMAIL CHỈ CHO USER NÀY
                        sendBookingCancelledEmail(
                                user.getEmail(),
                                user.getFullName(),
                                stationName,
                                newStatus,
                                booking.getBookingFee()
                        );

                        System.out.println("[EMAIL SERVICE] ✓ Sent email to: " + user.getEmail()
                                + " (Booking: " + booking.getBookingId() + ", Refund: " + booking.getBookingFee() + " VND)");
                    } else {
                        System.out.println("[EMAIL SERVICE] Failed to cancel booking: " + booking.getBookingId());
                    }

                } catch (Exception e) {
                    System.out.println("[EMAIL SERVICE ERROR] Booking " + booking.getBookingId() + ": " + e.getMessage());
                    e.printStackTrace();
                }
            }

            System.out.println("[EMAIL SERVICE] ===== COMPLETED: Sent "
                    + activeSessions.size() + " session emails + "
                    + activeBookings.size() + " booking emails =====");

        } catch (Exception e) {
            System.out.println("[EMAIL SERVICE ERROR] notifyStationStatusChange: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public void notifyPoleStatusChange(String poleId, String poleName, String stationName, String newStatus) {
        try {
            System.out.println("[EMAIL SERVICE] ===== POLE STATUS CHANGE =====");
            System.out.println("[EMAIL SERVICE] Pole: " + poleName + " → " + newStatus);

            // 1. LẤY ACTIVE SESSIONS CỦA POLE
            List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessionsByPole(poleId);

            // 2. LẤY ACTIVE BOOKINGS CỦA POLE
            List<BookingDTO> activeBookings = bookingDAO.getActiveBookingsForPole(poleId);

            // 3. XỬ LÝ CHARGING SESSIONS
            for (ChargingSessionDTO session : activeSessions) {
                try {
                    User user = userDAO.getUserById(session.getUserId());
                    if (user != null && user.getEmail() != null) {
                        boolean stopped = sessionDAO.stopChargingSession(session.getSessionId());

                        if (stopped) {
                            sendChargingStoppedEmail(
                                    user.getEmail(),
                                    user.getFullName(),
                                    stationName + " - " + poleName,
                                    newStatus,
                                    session.getEnergyDeliveredKWH()
                            );
                            System.out.println("[EMAIL SERVICE] ✓ Stopped session & sent email to: " + user.getEmail());
                        }
                    }
                } catch (Exception e) {
                    System.out.println("[EMAIL SERVICE ERROR] Failed to process session: " + e.getMessage());
                }
            }

            // 4. XỬ LÝ BOOKINGS
            for (BookingDTO booking : activeBookings) {
                try {
                    User user = userDAO.getUserById(booking.getUserId());
                    if (user != null && user.getEmail() != null) {
                        boolean cancelled = bookingDAO.cancelBookingWithRefund(booking.getBookingId(), booking.getUserId());

                        if (cancelled) {
                            sendBookingCancelledEmail(
                                    user.getEmail(),
                                    user.getFullName(),
                                    stationName + " - " + poleName,
                                    newStatus,
                                    booking.getBookingFee()
                            );
                            System.out.println("[EMAIL SERVICE] ✓ Cancelled booking & sent email to: " + user.getEmail());
                        }
                    }
                } catch (Exception e) {
                    System.out.println("[EMAIL SERVICE ERROR] Failed to process booking: " + e.getMessage());
                }
            }

            System.out.println("[EMAIL SERVICE] ===== POLE NOTIFICATION COMPLETED =====");

        } catch (Exception e) {
            System.out.println("[EMAIL SERVICE ERROR] notifyPoleStatusChange: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public void notifyConnectorStatusChange(String connectorId, String connectorType, String poleName, String stationName, String newStatus) {
        try {
            System.out.println("[EMAIL SERVICE] ===== CONNECTOR STATUS CHANGE =====");
            System.out.println("[EMAIL SERVICE] Connector: " + connectorType + " → " + newStatus);

            // 1. KIỂM TRA ACTIVE SESSION
            ChargingSessionDTO activeSession = sessionDAO.getActiveSessionByConnector(connectorId);

            if (activeSession != null) {
                User user = userDAO.getUserById(activeSession.getUserId());
                if (user != null && user.getEmail() != null) {
                    boolean stopped = sessionDAO.stopChargingSession(activeSession.getSessionId());

                    if (stopped) {
                        sendChargingStoppedEmail(
                                user.getEmail(),
                                user.getFullName(),
                                stationName + " - " + poleName + " (" + connectorType + ")",
                                newStatus,
                                activeSession.getEnergyDeliveredKWH()
                        );
                        System.out.println("[EMAIL SERVICE] ✓ Stopped session & sent email to: " + user.getEmail());
                    }
                }
            }

            // 2. KIỂM TRA ACTIVE BOOKING
            BookingDTO activeBooking = bookingDAO.getActiveBookingByConnector(connectorId);

            if (activeBooking != null) {
                User user = userDAO.getUserById(activeBooking.getUserId());
                if (user != null && user.getEmail() != null) {
                    boolean cancelled = bookingDAO.cancelBookingWithRefund(activeBooking.getBookingId(), activeBooking.getUserId());

                    if (cancelled) {
                        sendBookingCancelledEmail(
                                user.getEmail(),
                                user.getFullName(),
                                stationName + " - " + poleName + " (" + connectorType + ")",
                                newStatus,
                                activeBooking.getBookingFee()
                        );
                        System.out.println("[EMAIL SERVICE] ✓ Cancelled booking & sent email to: " + user.getEmail());
                    }
                }
            }

            System.out.println("[EMAIL SERVICE] ===== CONNECTOR NOTIFICATION COMPLETED =====");

        } catch (Exception e) {
            System.out.println("[EMAIL SERVICE ERROR] notifyConnectorStatusChange: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void sendChargingStoppedEmail(String email, String fullName, String location, String reason, double energyDelivered) {
        try {
            String subject = "EV Power - Charging Session Stopped";
            String body = buildChargingStoppedEmailBody(fullName, location, reason, energyDelivered);
            EmailUtil.sendEmail(email, subject, body);
        } catch (Exception e) {
            System.out.println("[EMAIL ERROR] Failed to send charging stopped email: " + e.getMessage());
        }
    }

    private void sendBookingCancelledEmail(String email, String fullName, String location, String reason, double refundAmount) {
        try {
            String subject = "EV Power - Booking Cancelled & Refunded";
            String body = buildBookingCancelledEmailBody(fullName, location, reason, refundAmount);
            EmailUtil.sendEmail(email, subject, body);
        } catch (Exception e) {
            System.out.println("[EMAIL ERROR] Failed to send booking cancelled email: " + e.getMessage());
        }
    }

    /**
     * ✅ Build email body: Charging stopped
     */
    private String buildChargingStoppedEmailBody(String fullName, String location, String reason, double energyDelivered) {
        return "<!DOCTYPE html>"
                + "<html>"
                + "<head><meta charset='UTF-8'></head>"
                + "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>"
                + "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>"
                + "    <div style='background: linear-gradient(135deg, #ef4444, #dc2626); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>"
                + "      <h2 style='margin: 0; font-size: 24px;'>Charging Session Stopped</h2>"
                + "    </div>"
                + "    <div style='padding: 30px 20px;'>"
                + "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>"
                + "      <p>Your charging session at <strong>" + location + "</strong> has been <strong style='color: #ef4444;'>STOPPED</strong> due to station maintenance.</p>"
                + "      <div style='background: #fef3c7; border-left: 4px solid #f59e0b; padding: 20px; margin: 25px 0; border-radius: 4px;'>"
                + "        <h3 style='margin-top: 0; color: #92400e;'>📋 Session Summary:</h3>"
                + "        <p style='margin: 5px 0; color: #92400e;'><strong>Location:</strong> " + location + "</p>"
                + "        <p style='margin: 5px 0; color: #92400e;'><strong>Energy Delivered:</strong> " + String.format("%.2f", energyDelivered) + " kWh</p>"
                + "        <p style='margin: 5px 0; color: #92400e;'><strong>Reason:</strong> " + reason + "</p>"
                + "      </div>"
                + "      <p><strong>What happened?</strong></p>"
                + "      <ul>"
                + "        <li>The station/connector was set to <strong>" + reason + "</strong> status by admin</li>"
                + "        <li>Your session was automatically stopped for safety</li>"
                + "        <li>Payment has been processed for " + String.format("%.2f", energyDelivered) + " kWh used</li>"
                + "      </ul>"
                + "      <div style='text-align: center; margin: 30px 0;'>"
                + "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>View Dashboard</a>"
                + "      </div>"
                + "      <p>We apologize for the inconvenience. Please find another available station nearby.</p>"
                + "    </div>"
                + "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>"
                + "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>"
                + "      <p style='margin: 5px 0 0 0;'>© 2025 EV Power. All rights reserved.</p>"
                + "    </div>"
                + "  </div>"
                + "</body>"
                + "</html>";
    }

    /**
     * ✅ Build email body: Booking cancelled
     */
    private String buildBookingCancelledEmailBody(String fullName, String location, String reason, double refundAmount) {
        return "<!DOCTYPE html>"
                + "<html>"
                + "<head><meta charset='UTF-8'></head>"
                + "<body style='font-family: Arial, sans-serif; line-height: 1.6; color: #333;'>"
                + "  <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 8px;'>"
                + "    <div style='background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 30px 20px; border-radius: 8px 8px 0 0; text-align: center;'>"
                + "      <h2 style='margin: 0; font-size: 24px;'>💰 Booking Cancelled & Refunded</h2>"
                + "    </div>"
                + "    <div style='padding: 30px 20px;'>"
                + "      <p style='font-size: 16px;'>Dear <strong>" + fullName + "</strong>,</p>"
                + "      <p>Your booking at <strong>" + location + "</strong> has been <strong style='color: #10b981;'>AUTOMATICALLY CANCELLED</strong> and the booking fee has been <strong>REFUNDED</strong> to your wallet.</p>"
                + "      <div style='background: #ecfdf5; border-left: 4px solid #10b981; padding: 20px; margin: 25px 0; border-radius: 4px;'>"
                + "        <h3 style='margin-top: 0; color: #047857;'>💵 Refund Details:</h3>"
                + "        <p style='margin: 5px 0; color: #047857;'><strong>Location:</strong> " + location + "</p>"
                + "        <p style='margin: 5px 0; color: #047857;'><strong>Refund Amount:</strong> " + String.format("%,d", (long) refundAmount) + " VND</p>"
                + "        <p style='margin: 5px 0; color: #047857;'><strong>Reason:</strong> Station " + reason + "</p>"
                + "      </div>"
                + "      <p><strong>What happened?</strong></p>"
                + "      <ul>"
                + "        <li>The station/connector was set to <strong>" + reason + "</strong> status by admin</li>"
                + "        <li>Your booking was automatically cancelled</li>"
                + "        <li>Full booking fee has been refunded to your wallet</li>"
                + "        <li><strong>Note:</strong> This cancellation does NOT count toward your daily booking limit</li>"
                + "      </ul>"
                + "      <div style='text-align: center; margin: 30px 0;'>"
                + "        <a href='http://localhost:8084/MapEV/index.html' style='display: inline-block; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 14px 32px; text-decoration: none; border-radius: 8px; font-weight: 600;'>Find Another Station</a>"
                + "      </div>"
                + "      <p>We apologize for the inconvenience. You can immediately book another available connector.</p>"
                + "    </div>"
                + "    <div style='background: #f9fafb; padding: 20px; border-radius: 0 0 8px 8px; text-align: center; font-size: 12px; color: #6b7280;'>"
                + "      <p style='margin: 0;'>EV Power - Electric Vehicle Charging Platform</p>"
                + "      <p style='margin: 5px 0 0 0;'>© 2025 EV Power. All rights reserved.</p>"
                + "    </div>"
                + "  </div>"
                + "</body>"
                + "</html>";
    }
}

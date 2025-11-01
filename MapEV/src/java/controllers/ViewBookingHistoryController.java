package controllers;

import dao.BookingDAO;
import dao.UserDAO;
import dto.BookingDTO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewBookingHistoryController")
public class ViewBookingHistoryController extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("index.html");
            return;
        }


        try {
            User user = (User) session.getAttribute("user");
            String userId = user.getUserId();
            UserDAO userDAO = new UserDAO();
            User updatedUser = userDAO.getUserById(userId);
            if (updatedUser != null) {
                session.setAttribute("user", updatedUser);
            }
            // Get user's booking history

//            // ✅ THÊM DEBUG LOG
//            System.out.println("[DEBUG] ===== ViewBookingHistoryController =====");
//            System.out.println("[DEBUG] User ID: " + user.getUserId());
//            System.out.println("[DEBUG] Total bookings loaded: " + bookingHistory.size());
//
//            for (int i = 0; i < bookingHistory.size(); i++) {
//                BookingDTO b = bookingHistory.get(i);
//                System.out.println("[DEBUG] Booking " + (i + 1) + ":");
//                System.out.println("  bookingId: " + b.getBookingId());
//                System.out.println("  stationName: " + b.getStationName());
//                System.out.println("  status: " + b.getStatus());
//                System.out.println("  bookingFee: " + b.getBookingFee());
//            }

            List<BookingDTO> bookingHistory = bookingDAO.getUserBookings(userId);


            // Set attributes for JSP
            request.setAttribute("bookings", bookingHistory);
            request.setAttribute("user", user);
            request.setAttribute("activePage", "bookings");

            // Forward to the booking history page
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/booking-history.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Unable to load booking history: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo.pbminfotech.com/html-demo/booking-history.jsp").forward(request, response);
        }
    }
}

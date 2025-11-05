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

            // ✅ GET FILTER PARAMETERS
            String statusFilter = request.getParameter("statusFilter");
            String searchStation = request.getParameter("searchStation");

            // ✅ NEW: Get date range parameters
            String fromDate = request.getParameter("fromDate");
            String toDate = request.getParameter("toDate");

            // Get user's booking history with filters
            List<BookingDTO> bookingHistory = bookingDAO.getUserBookingsWithFilters(
                    userId,
                    statusFilter,
                    fromDate,
                    toDate,
                    searchStation
            );

            // ✅ SET FILTER ATTRIBUTES FOR JSP
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchStation", searchStation);
            request.setAttribute("currentFromDate", fromDate);
            request.setAttribute("currentToDate", toDate);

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

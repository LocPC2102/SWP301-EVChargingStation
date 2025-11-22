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

            // ✅ PAGINATION PARAMETERS
            int currentPage = 1;
            int recordsPerPage = 10; // Số booking mỗi trang
            
            String pageParam = request.getParameter("page");
            if (pageParam != null && !pageParam.isEmpty()) {
                try {
                    currentPage = Integer.parseInt(pageParam);
                    if (currentPage < 1) currentPage = 1;
                } catch (NumberFormatException e) {
                    currentPage = 1;
                }
            }

            // Get ALL bookings with filters (for total count)
            List<BookingDTO> allBookings = bookingDAO.getUserBookingsWithFilters(
                    userId,
                    statusFilter,
                    fromDate,
                    toDate,
                    searchStation
            );
            
            int totalBookings = allBookings.size();
            int totalPages = (int) Math.ceil((double) totalBookings / recordsPerPage);
            
            // Ensure currentPage doesn't exceed totalPages
            if (currentPage > totalPages && totalPages > 0) {
                currentPage = totalPages;
            }
            
            // Calculate pagination range
            int startIndex = (currentPage - 1) * recordsPerPage;
            int endIndex = Math.min(startIndex + recordsPerPage, totalBookings);
            
            // Get bookings for current page
            List<BookingDTO> bookingHistory = allBookings.subList(startIndex, endIndex);

            // ✅ SET FILTER ATTRIBUTES FOR JSP
            request.setAttribute("currentStatusFilter", statusFilter);
            request.setAttribute("currentSearchStation", searchStation);
            request.setAttribute("currentFromDate", fromDate);
            request.setAttribute("currentToDate", toDate);
            
            // ✅ SET PAGINATION ATTRIBUTES
            request.setAttribute("currentPage", currentPage);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("totalBookings", totalBookings);
            request.setAttribute("recordsPerPage", recordsPerPage);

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

package servlet;

import dao.UserDAO;
import dto.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/facebook-link-email")
public class FacebookLinkEmailServlet extends HttpServlet {
    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        String email = request.getParameter("email");
        String facebookId = request.getParameter("facebookId");
        String name = request.getParameter("name");
        String avatarUrl = request.getParameter("avatarUrl");
        String skip = request.getParameter("skip");

        if (skip != null && skip.equals("true")) {
            email = "none";
        }

    System.out.println("[DEBUG] FacebookLinkEmailServlet received avatarUrl: " + avatarUrl);
    if (facebookId == null || facebookId.trim().isEmpty()) {
            request.setAttribute("error", "Thiếu thông tin Facebook!");
            request.getRequestDispatcher("/facebook-link-email.jsp").forward(request, response);
            return;
        }

        // Nếu email là none, chỉ cho phép đăng nhập qua FacebookId
        try {
            User user = userDAO.findOrCreateSocialUser(facebookId, "Facebook", email, name, avatarUrl);
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                System.out.println("[DEBUG] Session user avatar after linking email: " + user.getAvatarUrl());
                response.sendRedirect("dashboard.jsp");
            } else {
                request.setAttribute("error", "Liên kết Facebook thất bại!");
                request.getRequestDispatcher("/facebook-link-email.jsp").forward(request, response);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            request.setAttribute("error", "Lỗi hệ thống khi liên kết Facebook!");
            request.getRequestDispatcher("/facebook-link-email.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("facebook-link-email.jsp");
    }
}

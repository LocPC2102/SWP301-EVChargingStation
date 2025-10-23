<%@ page import="dto.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Lấy user từ session (giả sử bạn đã set user vào session khi login thành công)
    User user = (User) session.getAttribute("user");

    if (user == null) {
        // Nếu chưa login thì quay lại http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp
        response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
        return;
    }

    String role = user.getRole();

    if ("ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect("/MapEV/evgrid-demo-admin/assets/index.jsp");
    } else if ("STAFF".equalsIgnoreCase(role)) {
        response.sendRedirect("/MapEV/evgrid-demo-staff/assets/staff-dashboard.jsp");
    } else if ("USER".equalsIgnoreCase(role) || "DRIVER".equalsIgnoreCase(role)) {
        response.sendRedirect("http://localhost:8084/MapEV/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp");
    } else {
        // Nếu role không xác định thì quay lại login
        response.sendRedirect("index.html?error=InvalidRole");
    }
%>
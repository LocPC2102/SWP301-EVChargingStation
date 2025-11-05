package controllers;

import com.google.gson.Gson;
import dao.VehicleDAO;
import dto.Vehicle;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "VehicleApiServlet", urlPatterns = {"/api/vehicles"})
public class VehicleApiServlet extends HttpServlet {

    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("userId");
        response.setContentType("application/json;charset=UTF-8");

        try {
            if (userId == null || userId.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write(gson.toJson(new ApiError("Missing userId parameter")));
                return;
            }

            VehicleDAO dao = new VehicleDAO();
            List<Vehicle> vehicles = dao.getVehiclesByUserId(userId);

            String json = gson.toJson(vehicles);
            response.getWriter().write(json);
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write(gson.toJson(new ApiError(e.getMessage())));
        }
    }

    private static class ApiError {
        public final String error;
        public ApiError(String error) { this.error = error; }
    }
}

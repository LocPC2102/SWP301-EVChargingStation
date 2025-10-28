package controllers;

import dao.SubscriptionDAO;
import dto.SubscriptionPlanDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dto.User;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SubscriptionAdminController", urlPatterns = {"/SubscriptionAdminController"})
public class SubscriptionAdminController extends HttpServlet {

    private SubscriptionDAO subscriptionDAO;

    @Override
    public void init() throws ServletException {
        subscriptionDAO = new SubscriptionDAO();
        System.out.println("✅ [INIT] SubscriptionAdminController initialized successfully!");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Check admin authentication
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("❌ [SECURITY] Unauthorized access attempt - No session");
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        User loginUser = (User) session.getAttribute("user");
        if (!"ADMIN".equalsIgnoreCase(loginUser.getRole())) {
            System.out.println("❌ [SECURITY] Unauthorized access attempt by: " + loginUser.getEmail());
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");
        System.out.println("🔍 [GET] Action: " + action);

        try {
            if ("list".equalsIgnoreCase(action) || action == null) {
                // List all subscription plans (including inactive)
                List<SubscriptionPlanDTO> plans = subscriptionDAO.getAllPlansForAdmin();
                request.setAttribute("plans", plans);

                System.out.println("✅ Loaded " + plans.size() + " subscription plans");

                request.setAttribute("view", "/evgrid-demo-admin/assets/manageSubscription.jsp");
                request.setAttribute("activePage", "subscription");
                request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                        .forward(request, response);

            } else if ("edit".equalsIgnoreCase(action)) {
                // Get plan details for editing
                String planId = request.getParameter("planId");

                if (planId == null || planId.trim().isEmpty()) {
                    request.setAttribute("error", "Plan ID is required");
                    response.sendRedirect(request.getContextPath() + "/SubscriptionAdminController?action=list");
                    return;
                }

                SubscriptionPlanDTO plan = subscriptionDAO.getPlanByIdForAdmin(planId);

                if (plan == null) {
                    request.setAttribute("error", "Plan not found");
                    response.sendRedirect(request.getContextPath() + "/SubscriptionAdminController?action=list");
                    return;
                }

                request.setAttribute("editPlan", plan);
                request.setAttribute("view", "/evgrid-demo-admin/assets/manageSubscription.jsp");
                request.setAttribute("activePage", "subscription");
                request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            System.err.println("❌ [ERROR] " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error loading subscription plans: " + e.getMessage());
            request.getRequestDispatcher("/evgrid-demo-admin/assets/admin-dashboard.jsp")
                    .forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");

        // ✅ Check admin authentication
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        User loginUser = (User) session.getAttribute("user");
        if (!"ADMIN".equalsIgnoreCase(loginUser.getRole())) {
            response.sendRedirect(request.getContextPath() + "/index.html");
            return;
        }

        String action = request.getParameter("action");
        System.out.println("🔍 [POST] Action: " + action);

        try {
            if ("create".equalsIgnoreCase(action)) {
                handleCreatePlan(request, response);

            } else if ("update".equalsIgnoreCase(action)) {
                handleUpdatePlan(request, response);

            } else if ("toggleActive".equalsIgnoreCase(action)) {
                handleToggleActive(request, response);

            } else {
                response.sendRedirect(request.getContextPath() + "/SubscriptionAdminController?action=list");
            }

        } catch (Exception e) {
            System.err.println("❌ [ERROR] " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/SubscriptionAdminController?action=list&error=true");
        }
    }

    /**
     * Handle create new subscription plan
     */
    private void handleCreatePlan(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form data
            String planName = request.getParameter("planName");
            String monthlyFeeStr = request.getParameter("monthlyFee");
            String monthlyFreeKWHStr = request.getParameter("monthlyFreeKWH");
            String priceDiscountPercentStr = request.getParameter("priceDiscountPercent");
            String description = request.getParameter("description");
            String features = request.getParameter("features");

            // Validate required fields
            if (planName == null || planName.trim().isEmpty()
                    || monthlyFeeStr == null || monthlyFeeStr.trim().isEmpty()
                    || monthlyFreeKWHStr == null || monthlyFreeKWHStr.trim().isEmpty()) {

                System.out.println("❌ Missing required fields");
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=missing_fields");
                return;
            }

            // ✅ FIX: Parse to BigDecimal
            java.math.BigDecimal monthlyFee = new java.math.BigDecimal(monthlyFeeStr);
            java.math.BigDecimal monthlyFreeKWH = new java.math.BigDecimal(monthlyFreeKWHStr);
            java.math.BigDecimal priceDiscountPercent = (priceDiscountPercentStr != null && !priceDiscountPercentStr.trim().isEmpty())
                    ? new java.math.BigDecimal(priceDiscountPercentStr) : java.math.BigDecimal.ZERO;

            // Create DTO
            SubscriptionPlanDTO newPlan = new SubscriptionPlanDTO();
            newPlan.setPlanName(planName.trim());
            newPlan.setMonthlyFee(monthlyFee);
            newPlan.setMonthlyFreeKWH(monthlyFreeKWH);
            newPlan.setPriceDiscountPercent(priceDiscountPercent);
            newPlan.setDescription(description != null ? description.trim() : "");
            newPlan.setFeatures(features != null ? features.trim() : "");
            newPlan.setIsActive(true); // New plans are active by default

            // Save to database
            boolean success = subscriptionDAO.createPlan(newPlan);

            if (success) {
                System.out.println("✅ Plan created successfully: " + planName);
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&success=created");
            } else {
                System.out.println("❌ Failed to create plan");
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=create_failed");
            }

        } catch (NumberFormatException e) {
            System.err.println("❌ Invalid number format: " + e.getMessage());
            response.sendRedirect(request.getContextPath()
                    + "/SubscriptionAdminController?action=list&error=invalid_number");
        } catch (Exception e) {
            System.err.println("❌ Error creating plan: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath()
                    + "/SubscriptionAdminController?action=list&error=create_error");
        }
    }

    /**
     * Handle update existing subscription plan
     */
    private void handleUpdatePlan(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String planId = request.getParameter("planId");
            String planName = request.getParameter("planName");
            String monthlyFeeStr = request.getParameter("monthlyFee");
            String monthlyFreeKWHStr = request.getParameter("monthlyFreeKWH");
            String priceDiscountPercentStr = request.getParameter("priceDiscountPercent");
            String description = request.getParameter("description");
            String features = request.getParameter("features");

            // Validate
            if (planId == null || planId.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=missing_id");
                return;
            }

            // ✅ FIX: Parse to BigDecimal
            java.math.BigDecimal monthlyFee = new java.math.BigDecimal(monthlyFeeStr);
            java.math.BigDecimal monthlyFreeKWH = new java.math.BigDecimal(monthlyFreeKWHStr);
            java.math.BigDecimal priceDiscountPercent = (priceDiscountPercentStr != null && !priceDiscountPercentStr.trim().isEmpty())
                    ? new java.math.BigDecimal(priceDiscountPercentStr) : java.math.BigDecimal.ZERO;

            // Create DTO
            SubscriptionPlanDTO updatedPlan = new SubscriptionPlanDTO();
            updatedPlan.setPlanId(java.util.UUID.fromString(planId));
            updatedPlan.setPlanName(planName.trim());
            updatedPlan.setMonthlyFee(monthlyFee);
            updatedPlan.setMonthlyFreeKWH(monthlyFreeKWH);
            updatedPlan.setPriceDiscountPercent(priceDiscountPercent);
            updatedPlan.setDescription(description != null ? description.trim() : "");
            updatedPlan.setFeatures(features != null ? features.trim() : "");

            // Update in database
            boolean success = subscriptionDAO.updatePlan(updatedPlan);

            if (success) {
                System.out.println("✅ Plan updated successfully: " + planName);
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&success=updated");
            } else {
                System.out.println("❌ Failed to update plan");
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=update_failed");
            }

        } catch (Exception e) {
            System.err.println("❌ Error updating plan: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath()
                    + "/SubscriptionAdminController?action=list&error=update_error");
        }
    }

    /**
     * Handle toggle plan active status
     */
    private void handleToggleActive(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String planId = request.getParameter("planId");
            String isActiveStr = request.getParameter("isActive");

            if (planId == null || isActiveStr == null) {
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=missing_params");
                return;
            }

            boolean isActive = Boolean.parseBoolean(isActiveStr);
            boolean success = subscriptionDAO.togglePlanActive(planId, isActive);

            if (success) {
                String status = isActive ? "activated" : "deactivated";
                System.out.println("✅ Plan " + status + " successfully");
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&success=" + status);
            } else {
                System.out.println("❌ Failed to toggle plan status");
                response.sendRedirect(request.getContextPath()
                        + "/SubscriptionAdminController?action=list&error=toggle_failed");
            }

        } catch (Exception e) {
            System.err.println("❌ Error toggling plan status: " + e.getMessage());
            e.printStackTrace();
            response.sendRedirect(request.getContextPath()
                    + "/SubscriptionAdminController?action=list&error=toggle_error");
        }
    }
}

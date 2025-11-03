package controllers;

import utils.VNPayConfig;
import dao.UserDAO;
import dao.TransactionDAO;
import dto.TransactionDTO;
import dto.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

@WebServlet(name = "VNPayController", urlPatterns = {"/vnpay-payment", "/vnpay-return"})
public class VNPayController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String path = request.getServletPath();

        if ("/vnpay-payment".equals(path)) {
            createPayment(request, response);
        } else if ("/vnpay-return".equals(path)) {
            handleReturn(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    private void createPayment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Object userObj = session.getAttribute("user");

        if (userObj == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String amountStr = request.getParameter("amount");
        if (amountStr == null || amountStr.isEmpty()) {
            session.setAttribute("error", "Vui lòng nhập số tiền nạp");
            response.sendRedirect("ViewChargingController");
            return;
        }

        try {
            long amount = Long.parseLong(amountStr) * 100;

            if (amount < 1000000) {
                session.setAttribute("error", "Số tiền nạp tối thiểu là 10,000 VND");
                response.sendRedirect("ViewChargingController");
                return;
            }

            if (amount > 5000000000L) {
                session.setAttribute("error", "Số tiền nạp tối đa là 50,000,000 VND");
                response.sendRedirect("ViewChargingController");
                return;
            }

            String vnp_Version = "2.1.0";
            String vnp_Command = "pay";
            String orderType = "other";
            String vnp_TxnRef = String.valueOf(System.currentTimeMillis());
            String vnp_IpAddr = request.getRemoteAddr();

            // TẠO RETURN URL
            String scheme = request.getScheme();
            String serverName = request.getServerName();
            int serverPort = request.getServerPort();
            String contextPath = request.getContextPath();

            String baseUrl;
            String forwardedHost = request.getHeader("X-Forwarded-Host");
            String forwardedProto = request.getHeader("X-Forwarded-Proto");

            if (forwardedHost != null) {
                String protocol = (forwardedProto != null) ? forwardedProto : "https";
                baseUrl = protocol + "://" + forwardedHost + contextPath;
            } else {
                if (serverPort == 80 || serverPort == 443) {
                    baseUrl = scheme + "://" + serverName + contextPath;
                } else {
                    baseUrl = scheme + "://" + serverName + ":" + serverPort + contextPath;
                }
            }

            String returnUrl = baseUrl + "/vnpay-return";

            Map<String, String> vnp_Params = new HashMap<>();
            vnp_Params.put("vnp_Version", vnp_Version);
            vnp_Params.put("vnp_Command", vnp_Command);
            vnp_Params.put("vnp_TmnCode", VNPayConfig.vnp_TmnCode);
            vnp_Params.put("vnp_Amount", String.valueOf(amount));
            vnp_Params.put("vnp_CurrCode", "VND");
            vnp_Params.put("vnp_TxnRef", vnp_TxnRef);
            vnp_Params.put("vnp_OrderInfo", "Thanh toan don hang:" + vnp_TxnRef);
            vnp_Params.put("vnp_OrderType", orderType);
            vnp_Params.put("vnp_Locale", "vn");
            vnp_Params.put("vnp_ReturnUrl", returnUrl);
            vnp_Params.put("vnp_IpAddr", vnp_IpAddr);

            Calendar cld = Calendar.getInstance(TimeZone.getTimeZone("Etc/GMT+7"));
            SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMddHHmmss");
            String vnp_CreateDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_CreateDate", vnp_CreateDate);

            cld.add(Calendar.MINUTE, 15);
            String vnp_ExpireDate = formatter.format(cld.getTime());
            vnp_Params.put("vnp_ExpireDate", vnp_ExpireDate);

            // CÁCH ĐÚNG: Theo tài liệu VNPay
            List<String> fieldNames = new ArrayList<>(vnp_Params.keySet());
            Collections.sort(fieldNames);

            StringBuilder hashData = new StringBuilder();
            StringBuilder query = new StringBuilder();

            Iterator<String> itr = fieldNames.iterator();
            while (itr.hasNext()) {
                String fieldName = itr.next();
                String fieldValue = vnp_Params.get(fieldName);

                if (fieldValue != null && !fieldValue.isEmpty()) {
                    // QUAN TRỌNG: Encode cả fieldName và fieldValue khi hash
                    hashData.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                    hashData.append('=');
                    hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));

                    // Query string cũng encode
                    query.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                    query.append('=');
                    query.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));

                    if (itr.hasNext()) {
                        query.append('&');
                        hashData.append('&');
                    }
                }
            }

            String hashDataStr = hashData.toString();

            System.out.println("[DEBUG] Hash Data: " + hashDataStr);

            String vnp_SecureHash = VNPayConfig.hmacSHA512(VNPayConfig.vnp_HashSecret, hashDataStr);

            System.out.println("[DEBUG] Signature: " + vnp_SecureHash);

            String queryUrl = query.toString();
            queryUrl += "&vnp_SecureHash=" + vnp_SecureHash;
            String paymentUrl = VNPayConfig.vnp_Url + "?" + queryUrl;

            session.setAttribute("vnp_TxnRef", vnp_TxnRef);
            session.setAttribute("vnp_Amount", amount / 100);

            System.out.println("[DEBUG] Redirecting to VNPay...");

            response.sendRedirect(paymentUrl);

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            response.sendRedirect("ViewChargingController");
        }
    }

    private void handleReturn(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        System.out.println("===== [DEBUG] VNPay Return Callback START =====");

        // Debug: In ra tất cả parameters
        System.out.println("All request parameters:");
        Enumeration<String> paramNames = request.getParameterNames();
        while (paramNames.hasMoreElements()) {
            String paramName = paramNames.nextElement();
            String paramValue = request.getParameter(paramName);
            System.out.println(paramName + " = " + paramValue);
        }

        // Collect all parameters NGOẠI TRỪ vnp_SecureHash và vnp_SecureHashType
        Map<String, String> fields = new HashMap<>();
        for (Enumeration<String> params = request.getParameterNames(); params.hasMoreElements();) {
            String fieldName = params.nextElement();
            String fieldValue = request.getParameter(fieldName);

            if (fieldValue != null && !fieldValue.isEmpty()
                    && !fieldName.equals("vnp_SecureHash")
                    && !fieldName.equals("vnp_SecureHashType")) {
                fields.put(fieldName, fieldValue);
            }
        }

        String vnp_SecureHash = request.getParameter("vnp_SecureHash");
        String signValue = VNPayConfig.hashAllFields(fields);

        System.out.println("===== [DEBUG] Signature Verification =====");
        System.out.println("VNPay Signature: " + vnp_SecureHash);
        System.out.println("Calculated Signature: " + signValue);
        System.out.println("Signature Match: " + signValue.equals(vnp_SecureHash));
        System.out.println("==========================================");

        if (signValue.equals(vnp_SecureHash)) {
            String vnp_ResponseCode = request.getParameter("vnp_ResponseCode");
            System.out.println("[DEBUG] Response Code: " + vnp_ResponseCode);

            if ("00".equals(vnp_ResponseCode)) {
                String vnp_TxnRef = request.getParameter("vnp_TxnRef");
                String vnp_Amount = request.getParameter("vnp_Amount");

                if (vnp_Amount == null || vnp_Amount.isEmpty()) {
                    session.setAttribute("error", "Số tiền không hợp lệ");
                    // ✅ REDIRECT TO INTERMEDIATE PAGE
                    response.sendRedirect(request.getContextPath() + "/redirect-from-vnpay.jsp");
                    return;
                }

                long amount = Long.parseLong(vnp_Amount) / 100;

                Object userObj = session.getAttribute("user");
                if (userObj != null) {
                    try {
                        User user = (User) userObj;
                        UserDAO userDAO = new UserDAO();

                        double walletBalanceBefore = user.getWalletBalance();

                        System.out.println("[DEBUG] Processing wallet update:");
                        System.out.println("User ID: " + user.getUserId());
                        System.out.println("Balance Before: " + walletBalanceBefore);
                        System.out.println("Top-up Amount: " + amount);

                        boolean updated = userDAO.updateWalletBalance(user.getUserId(), amount, true);

                        if (updated) {
                            user = userDAO.getUserById(user.getUserId());
                            double walletBalanceAfter = user.getWalletBalance();

                            System.out.println("Balance After: " + walletBalanceAfter);

                            // Create transaction record
                            TransactionDAO transactionDAO = new TransactionDAO();
                            TransactionDTO transaction = new TransactionDTO();
                            transaction.setUserId(user.getUserId());
                            transaction.setTransactionType("WALLET_TOPUP");
                            transaction.setAmount((double) amount);
                            transaction.setStatus("Completed");
                            transaction.setWalletBalanceBefore(walletBalanceBefore);
                            transaction.setWalletBalanceAfter(walletBalanceAfter);

                            String bankCode = request.getParameter("vnp_BankCode");
                            String transactionNo = request.getParameter("vnp_TransactionNo");
                            String payDate = request.getParameter("vnp_PayDate");

                            String paymentDetails = String.format(
                                    "{\"method\":\"VNPay\",\"transactionRef\":\"%s\",\"responseCode\":\"%s\",\"bankCode\":\"%s\",\"transactionNo\":\"%s\",\"payDate\":\"%s\"}",
                                    vnp_TxnRef,
                                    vnp_ResponseCode,
                                    bankCode != null ? bankCode : "N/A",
                                    transactionNo != null ? transactionNo : "N/A",
                                    payDate != null ? payDate : "N/A"
                            );
                            transaction.setPaymentDetails(paymentDetails);

                            boolean transactionCreated = transactionDAO.createTransaction(transaction);

                            if (transactionCreated) {
                                System.out.println("[SUCCESS] Transaction record created");
                            } else {
                                System.out.println("[WARNING] Failed to create transaction record");
                            }

                            // Update user in session
                            session.setAttribute("user", user);

                            // ✅ Save success message to session
                            session.setAttribute("topupSuccess", String.format(
                                    "Top-up successful: %,d VND. Current balance: %,.0f VND",
                                    amount, walletBalanceAfter
                            ));

                            System.out.println("[SUCCESS] Wallet topup completed");

                        } else {
                            session.setAttribute("error", "Có lỗi xảy ra khi cập nhật số dư");
                            System.out.println("[ERROR] Failed to update wallet balance");
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                        session.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
                        System.out.println("[ERROR] Exception: " + e.getMessage());
                    }
                } else {
                    session.setAttribute("error", "Phiên đăng nhập đã hết hạn");
                    System.out.println("[ERROR] User session expired");
                }
            } else {
                String errorMessage = getErrorMessage(vnp_ResponseCode);
                session.setAttribute("error", "Giao dịch không thành công. " + errorMessage);
                System.out.println("[ERROR] Transaction failed: " + vnp_ResponseCode);
            }
        } else {
            session.setAttribute("error", "Chữ ký không hợp lệ. Vui lòng liên hệ hỗ trợ");
            System.out.println("[ERROR] Invalid signature!");
        }

        System.out.println("===== [DEBUG] VNPay Return Callback END =====");

        // ✅ ALWAYS REDIRECT TO INTERMEDIATE PAGE
        // The intermediate page will use location.replace() to avoid history entry
        System.out.println("[DEBUG] Redirecting to intermediate page");
        response.sendRedirect(request.getContextPath() + "/redirect-from-vnpay.jsp");
    }

    private String getErrorMessage(String responseCode) {
        switch (responseCode) {
            case "07":
                return "Trừ tiền thành công. Giao dịch bị nghi ngờ (liên quan tới lừa đảo, giao dịch bất thường).";
            case "09":
                return "Thẻ/Tài khoản của khách hàng chưa đăng ký dịch vụ InternetBanking tại ngân hàng.";
            case "10":
                return "Khách hàng xác thực thông tin thẻ/tài khoản không đúng quá 3 lần";
            case "11":
                return "Đã hết hạn chờ thanh toán. Xin quý khách vui lòng thực hiện lại giao dịch.";
            case "12":
                return "Thẻ/Tài khoản của khách hàng bị khóa.";
            case "13":
                return "Quý khách nhập sai mật khẩu xác thực giao dịch (OTP). Xin quý khách vui lòng thực hiện lại giao dịch.";
            case "24":
                return "Khách hàng hủy giao dịch";
            case "51":
                return "Tài khoản của quý khách không đủ số dư để thực hiện giao dịch.";
            case "65":
                return "Tài khoản của Quý khách đã vượt quá hạn mức giao dịch trong ngày.";
            case "75":
                return "Ngân hàng thanh toán đang bảo trì.";
            case "79":
                return "KH nhập sai mật khẩu thanh toán quá số lần quy định. Xin quý khách vui lòng thực hiện lại giao dịch";
            default:
                return "Lỗi không xác định (Mã: " + responseCode + ")";
        }
    }
}

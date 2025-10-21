    package utils;

    import java.nio.charset.StandardCharsets;
    import javax.crypto.Mac;
    import javax.crypto.spec.SecretKeySpec;
    import java.net.URLEncoder;
    import java.util.*;

    public class VNPayConfig {

        public static final String vnp_TmnCode = "KUEHFS3Q";
        public static final String vnp_HashSecret = "FTDHMO620MZOS7267122I7CO6JXI12KR";
        public static final String vnp_Url = "https://sandbox.vnpayment.vn/paymentv2/vpcpay.html";

        public static String hmacSHA512(String key, String data) {
            try {
                Mac hmac512 = Mac.getInstance("HmacSHA512");
                SecretKeySpec secretKey = new SecretKeySpec(key.getBytes(StandardCharsets.UTF_8), "HmacSHA512");
                hmac512.init(secretKey);
                byte[] result = hmac512.doFinal(data.getBytes(StandardCharsets.UTF_8));

                StringBuilder sb = new StringBuilder();
                for (byte b : result) {
                    sb.append(String.format("%02x", b));
                }
                return sb.toString();
            } catch (Exception e) {
                e.printStackTrace();
                return "";
            }
        }

        /**
         * Hash all fields theo chuẩn VNPay
         * QUAN TRỌNG: Phải encode khi hash
         */
        public static String hashAllFields(Map<String, String> fields) {
            List<String> fieldNames = new ArrayList<>(fields.keySet());
            Collections.sort(fieldNames);

            StringBuilder hashData = new StringBuilder();
            Iterator<String> itr = fieldNames.iterator();

            while (itr.hasNext()) {
                String fieldName = itr.next();
                String fieldValue = fields.get(fieldName);

                if (fieldValue != null && !fieldValue.isEmpty()) {
                    try {
                        // Encode theo US_ASCII như VNPay yêu cầu
                        hashData.append(URLEncoder.encode(fieldName, StandardCharsets.US_ASCII.toString()));
                        hashData.append('=');
                        hashData.append(URLEncoder.encode(fieldValue, StandardCharsets.US_ASCII.toString()));

                        if (itr.hasNext()) {
                            hashData.append('&');
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }

            String dataToHash = hashData.toString();
            System.out.println("[VNPayConfig] Data to hash: " + dataToHash);

            return hmacSHA512(vnp_HashSecret, dataToHash);
        }
    }
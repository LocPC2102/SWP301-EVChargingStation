package utils;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailUtil {

    public static boolean sendEmail(String toEmail, String subject, String messageText) {
        final String fromEmail = "dungacalt@gmail.com"; // Gmail của bạn
        final String password = "oznr tuoa igbr evjl"; // App password (không phải mật khẩu Gmail thường!)
        try {
            // Cấu hình SMTP của Gmail
            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true"); // TLS
            props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

            // Xác thực Gmail
            Session session = Session.getInstance(props, new jakarta.mail.Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

            // Soạn email
            Message msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(fromEmail, "EV Charger Support", "UTF-8"));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            msg.setSubject(subject);
        msg.setContent(messageText, "text/html; charset=UTF-8");

            // Gửi mail
            Transport.send(msg);
            System.out.println("✅ Email đã gửi thành công đến: " + toEmail);
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("❌ Gửi email thất bại đến: " + toEmail);
            return false;
        }
    }
}

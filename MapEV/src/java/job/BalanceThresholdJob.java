package jobs;

import dao.UserDAO;
import dto.User;
import utils.EmailUtil;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/**
 * ✅ Background job to check drivers' wallet balance and send warning emails.
 * Runs automatically every 24 hours after app startup.
 */
@WebListener
public class BalanceThresholdJob implements ServletContextListener {

    private static final double BALANCE_THRESHOLD = 10000.0; // Hạn mức cảnh báo
    private ScheduledExecutorService scheduler;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("[INFO] ===== Starting BalanceThresholdJob =====");

        // Tạo thread pool với 1 luồng (chạy tuần tự)
        scheduler = Executors.newScheduledThreadPool(1);

        // Đặt lịch chạy: sau khi app start 1 phút, chạy mỗi 24 giờ
        scheduler.scheduleAtFixedRate(() -> {
            try {
                System.out.println("[INFO] Running BalanceThresholdJob...");

                UserDAO userDAO = new UserDAO();
                List<User> drivers = userDAO.getAllDrivers();

                int count = 0;
                for (User driver : drivers) {
                    double walletBalance = driver.getWalletBalance();

                    if (walletBalance < BALANCE_THRESHOLD) {
                        String email = driver.getEmail();
                        String subject = "Low Wallet Balance Warning";
                        String message = "Dear " + driver.getFullName() + ",\n\n"
                                + "Your wallet balance is below the threshold of " + BALANCE_THRESHOLD + " VND.\n"
                                + "Please top up your wallet to continue using our services.\n\n"
                                + "Thank you,\nEV Charging Station Team";

                        boolean sent = EmailUtil.sendEmail(email, subject, message);

                        if (sent) {
                            System.out.println("[INFO] Email sent to driver: " + email);
                            count++;
                        } else {
                            System.out.println("[ERROR] Failed to send email to: " + email);
                        }
                    }
                }

                System.out.println("[INFO] BalanceThresholdJob completed. Emails sent: " + count);

            } catch (Exception e) {
                System.err.println("[ERROR] BalanceThresholdJob failed: " + e.getMessage());
                e.printStackTrace();
            }
//        }, 1, 24 * 60, TimeUnit.MINUTES); // Delay 1 phút, chạy lại mỗi 24 giờ
        }, 1, 1/2, TimeUnit.MINUTES); // Delay 1 phút, chạy lại mỗi 24 giờ

        System.out.println("[INFO] BalanceThresholdJob started - runs every 24 hours");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("[INFO] Shutting down BalanceThresholdJob...");

        if (scheduler != null && !scheduler.isShutdown()) {
            scheduler.shutdown();
            try {
                if (!scheduler.awaitTermination(60, TimeUnit.SECONDS)) {
                    scheduler.shutdownNow();
                }
            } catch (InterruptedException e) {
                scheduler.shutdownNow();
            }
        }

        System.out.println("[INFO] BalanceThresholdJob stopped.");
    }
}

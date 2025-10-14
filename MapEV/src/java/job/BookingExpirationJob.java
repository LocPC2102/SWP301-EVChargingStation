package jobs; // ✅ Changed from 'job' to 'jobs'

import dao.BookingDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/**
 * ✅ Background job to auto-expire old bookings every 5 minutes
 */
@WebListener
public class BookingExpirationJob implements ServletContextListener {

    private ScheduledExecutorService scheduler;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("[INFO] ===== Starting BookingExpirationJob =====");
        
        // Create scheduler with 1 thread
        scheduler = Executors.newScheduledThreadPool(1);
        
        // Run task every 5 minutes
        scheduler.scheduleAtFixedRate(() -> {
            try {
                System.out.println("[INFO] Running booking expiration check...");
                BookingDAO bookingDAO = new BookingDAO();
                int expiredCount = bookingDAO.expireOldBookings();
                
                if (expiredCount > 0) {
                    System.out.println("[INFO] ✓ Expired " + expiredCount + " bookings");
                } else {
                    System.out.println("[INFO] No bookings to expire");
                }
                
            } catch (Exception e) {
                System.err.println("[ERROR] Booking expiration job failed: " + e.getMessage());
                e.printStackTrace();
            }
        }, 0, 5, TimeUnit.MINUTES); // Initial delay: 0, Period: 5 minutes
        
        System.out.println("[INFO] BookingExpirationJob started - runs every 5 minutes");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("[INFO] Shutting down BookingExpirationJob...");
        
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
        
        System.out.println("[INFO] BookingExpirationJob stopped");
    }
}
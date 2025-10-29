package job;

import dao.ChargingSessionDAO;
import dto.ChargingSessionDTO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.List;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

@WebListener
public class ChargingSessionMonitorJob implements ServletContextListener {

    private ScheduledExecutorService scheduler;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("[INFO] ===== Starting ChargingSessionMonitorJob =====");
        scheduler = Executors.newScheduledThreadPool(1);

        scheduler.scheduleAtFixedRate(() -> {
            try {
                System.out.println("[INFO] Running ChargingSessionMonitorJob...");

                ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
                List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessions();

                for (ChargingSessionDTO session : activeSessions) {
                    double soc = session.getCurrentSOC();
                    if (soc >= 100.0) {
                        System.out.println("[INFO] Auto-stopping session: " + session.getSessionId());
                        sessionDAO.stopChargingSession(session.getSessionId());
                    }
                }
            } catch (Exception e) {
                System.err.println("[ERROR] ChargingSessionMonitorJob failed: " + e.getMessage());
                e.printStackTrace();
            }
        }, 0, 24 * 60, TimeUnit.MINUTES);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("[INFO] Stopping ChargingSessionMonitorJob...");
        if (scheduler != null && !scheduler.isShutdown()) {
            scheduler.shutdownNow();
        }
        System.out.println("[INFO] ChargingSessionMonitorJob stopped.");
    }
}

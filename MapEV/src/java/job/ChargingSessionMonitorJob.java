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
    System.out.println("[INFO] ===== Starting ChargingSessionAutoStopJob =====");
    scheduler = Executors.newScheduledThreadPool(1);

    // Chạy mỗi 30 giây
    scheduler.scheduleAtFixedRate(() -> {
        try {
            System.out.println("[AUTO-STOP] Running auto-stop check...");
            
            ChargingSessionDAO sessionDAO = new ChargingSessionDAO();
            
            // QUAN TRỌNG: Update energy trước khi check SOC
            sessionDAO.updateActiveSessionsEnergy();
            
            // Lấy active sessions (đã có energy mới nhất)
            List<ChargingSessionDTO> activeSessions = sessionDAO.getActiveSessions();
            
            System.out.println("[AUTO-STOP] Found " + activeSessions.size() + " active sessions");
            
            int stoppedCount = 0;
            for (ChargingSessionDTO session : activeSessions) {
                double currentSOC = session.getCurrentSOC();
                
//                System.out.println("[AUTO-STOP] Checking session " + session.getSessionId() 
//                    + " - SOC: " + String.format("%.2f", currentSOC) + "%"
//                    + " - Energy: " + session.getEnergyDeliveredKWH() + " kWh"
//                    + " - Battery: " + session.getBatteryCapacityKWH() + " kWh");
                
                // ✅ Auto-stop khi SOC >= 100%
                if (currentSOC >= 100.0) {
//                    System.out.println("[AUTO-STOP] ⚠️ Session " + session.getSessionId() 
//                        + " reached 100% SOC (" + String.format("%.2f", currentSOC) + "%). Auto-stopping...");
                    
                    boolean stopped = sessionDAO.stopChargingSession(session.getSessionId());
                    
                    if (stopped) {
                        stoppedCount++;
                        System.out.println("[AUTO-STOP]Session " + session.getSessionId() 
                            + " stopped successfully");
                        
                        // ✅ Đánh dấu session để hiển thị modal khi user quay lại
                        sessionDAO.markSessionForSummaryDisplay(session.getSessionId());
                    } else {
                        System.out.println("[AUTO-STOP]Failed to stop session " 
                            + session.getSessionId());
                    }
                }
            }
            
            if (stoppedCount > 0) {
                System.out.println("[AUTO-STOP] Auto-stopped " + stoppedCount + " sessions");
            } else {
//                System.out.println("[AUTO-STOP] No sessions needed to be stopped");
            }
            
        } catch (Exception e) {
            System.err.println("[AUTO-STOP ERROR] " + e.getMessage());
            e.printStackTrace();
        }
    }, 0, 5, TimeUnit.SECONDS);
}

   @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("[INFO] Stopping ChargingSessionAutoStopJob...");
        if (scheduler != null && !scheduler.isShutdown()) {
            scheduler.shutdownNow();
        }
        System.out.println("[INFO] ChargingSessionAutoStopJob stopped.");
    }
}

package dao;

import dto.StationDTO;
import dto.ConnectorDTO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtils;

public class StationDAO {
    private ConnectorDAO connectorDao = new ConnectorDAO();

    public List<StationDTO> getAllStations() throws Exception {
        List<StationDTO> stations = new ArrayList<>();
        String sql = "SELECT StationId, Name, Address, Latitude, Longitude, Status FROM ChargingStations";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                String stationId = rs.getString("StationId");
                String name = rs.getString("Name");
                String address = rs.getString("Address");
                double latitude = rs.getDouble("Latitude");
                double longitude = rs.getDouble("Longitude");
                String status = rs.getString("Status");

                List<ConnectorDTO> connectors = connectorDao.getConnectorsByStation(stationId);

                long chargingCount = connectors.stream()
                        .filter(c -> "Charging".equalsIgnoreCase(c.getStatus()))
                        .count();

                String summary = chargingCount + "/" + connectors.size();

                StationDTO station = new StationDTO(
                        stationId, name, address, latitude, longitude, connectors
                );
                station.setStatus(status);
                station.setConnectorSummary(summary);

                stations.add(station);
            }
        }
        return stations;
    }
}


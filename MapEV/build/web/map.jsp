<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>EV Charging Map</title>
        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <style>
            body { margin: 0; padding: 0; font-family: Arial; }
            #map { height: 100vh; width: 100%; }
            
            .info-panel {
                position: fixed;
                top: 0;
                left: -350px;
                width: 350px;
                height: 100vh;
                background: white;
                box-shadow: 3px 0 10px rgba(0,0,0,0.3);
                z-index: 1000;
                transition: left 0.3s ease;
                overflow-y: auto;
            }
            
            .info-panel.show { left: 0; }
            
            .panel-header {
                background: #27ae60;
                color: white;
                padding: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            
            .panel-content { padding: 20px; }
            
            .close-btn {
                background: none;
                border: none;
                color: white;
                font-size: 24px;
                cursor: pointer;
            }
            
            .locate-btn {
                position: fixed;
                top: 15px;
                right: 15px;
                background: #27ae60;
                color: white;
                border: none;
                padding: 12px 16px;
                border-radius: 6px;
                cursor: pointer;
                z-index: 1000;
            }
            
            .station-info h3 {
                color: #2c3e50;
                margin: 0 0 15px 0;
                border-bottom: 2px solid #27ae60;
                padding-bottom: 8px;
            }
            
            .info-row {
                margin: 10px 0;
                padding: 8px 0;
                border-bottom: 1px solid #eee;
            }
            
            .info-label {
                font-weight: bold;
                color: #666;
            }
            
            .directions-btn {
                background: #27ae60;
                color: white;
                border: none;
                padding: 12px 20px;
                border-radius: 5px;
                width: 100%;
                margin-top: 15px;
                cursor: pointer;
                font-size: 14px;
            }
            
            .directions-btn:hover {
                background: #219a52;
            }
            
            .connector-list {
                margin-top: 5px;
            }
            
            .connector-item {
                background: #f8f9fa;
                padding: 8px;
                margin: 4px 0;
                border-radius: 4px;
                border-left: 3px solid #27ae60;
            }
            
            .connector-type {
                font-weight: bold;
                color: #27ae60;
            }
            
            .connector-count {
                background: #e8f5e8;
                color: #27ae60;
                padding: 4px 8px;
                border-radius: 12px;
                font-size: 14px;
                font-weight: bold;
                display: inline-block;
            }
            
            .charging-status {
                background: #3498db;
                color: white;
                padding: 4px 8px;
                border-radius: 12px;
                font-size: 12px;
                font-weight: bold;
                display: inline-block;
                margin-left: 10px;
            }
        </style>
    </head>
    <body>
        <div id="map"></div>
        
        <div id="infoPanel" class="info-panel">
            <div class="panel-header">
                <h3 style="margin: 0;">Station Info</h3>
                <button id="closeBtn" class="close-btn">&times;</button>
            </div>
            <div id="panelContent" class="panel-content">
                <p>Click on a station marker to view information</p>
            </div>
        </div>
        
        <button id="locateBtn" class="locate-btn">📍 My Location</button>

        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script>
            let map;
            let markers = [];
            let selectedMarker = null;

            function initMap() {
                map = L.map('map').setView([10.8231, 106.6297], 11);
                L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);
                loadStations();
            }

            function loadStations() {
                fetch('StationController')
                    .then(response => response.json())
                    .then(data => {
                        data.forEach((station, index) => {
                            const lat = station.latitude || station.Latitude;
                            const lng = station.longitude || station.Longitude;
                            
                            if (lat && lng && !isNaN(lat) && !isNaN(lng)) {
                                addMarker(station, index);
                            }
                        });
                    })
                    .catch(error => {
                        console.error('Error loading stations:', error);
                    });
            }

            function addMarker(station, index) {
                const stationData = {
                    name: station.name || station.Name || 'Station ' + (index + 1),
                    address: station.address || station.Address || 'Address not available',
                    status: station.status || station.Status || 'Status unknown',
                    latitude: station.latitude || station.Latitude,
                    longitude: station.longitude || station.Longitude,
                    connectorSummary: station.connectorSummary || '0/0',
                    connectors: station.connectors || []
                };
                
                let marker;
                
                try {
                    let customIcon = L.icon({
                        iconUrl: 'images/iconevmap.png',
                        iconSize: [32, 32],
                        iconAnchor: [16, 32]
                    });
                    marker = L.marker([stationData.latitude, stationData.longitude], {icon: customIcon});
                } catch (e) {
                    marker = L.marker([stationData.latitude, stationData.longitude]);
                }
                
                marker.stationData = stationData;
                
                marker.on('click', function() {
                    showStationInfo(this.stationData);
                    highlightMarker(this);
                });
                
                marker.addTo(map);
                markers.push(marker);
            }

            function showStationInfo(station) {
                let connectorsHtml = '';
                
                if (station.connectors && station.connectors.length > 0) {
                    connectorsHtml = '<div class="connector-list">';
                    station.connectors.forEach(function(connector) {
                        // Hiển thị status của connector
                        let statusBadge = '';
                        if (connector.status) {
                            let statusClass = connector.status.toLowerCase() === 'charging' ? 'charging-status' : 'connector-count';
                            statusBadge = '<span class="' + statusClass + '">' + connector.status + '</span>';
                        }
                        
                        connectorsHtml += '<div class="connector-item">' +
                            '<div class="connector-type">' + (connector.typeName || 'Unknown Type') + statusBadge + '</div>' +
                            '<div>' + (connector.typeDescription || 'No description') + '</div>' +
                            '<div style="font-size: 12px; color: #666;">Capabilities: ' + (connector.chargingCapabilities || 'N/A') + '</div>' +
                        '</div>';
                    });
                    connectorsHtml += '</div>';
                } else {
                    connectorsHtml = '<div>No connector information available</div>';
                }
                
                // Parse connectorSummary để lấy total connectors
                const summaryParts = station.connectorSummary.split('/');
                const chargingCount = summaryParts[0] || '0';
                const totalCount = summaryParts[1] || '0';
                
                const content = '<div class="station-info">' +
                    '<h3>⚡ ' + station.name + '</h3>' +
                    
                    '<div class="info-row">' +
                        '<div class="info-label">📍 Address:</div>' +
                        '<div>' + station.address + '</div>' +
                    '</div>' +
                    
                    '<div class="info-row">' +
                        '<div class="info-label">📊 Status:</div>' +
                        '<div style="color: #27ae60; font-weight: bold;">' + station.status + '</div>' +
                    '</div>' +
                    
                    '<div class="info-row">' +
                        '<div class="info-label">🔢 Number of Connectors:</div>' +
                        '<div><span class="connector-count">' + totalCount + ' Connectors</span></div>' +
                    '</div>' +
                    
                    '<div class="info-row">' +
                        '<div class="info-label">⚡ Charging Status:</div>' +
                        '<div><span class="charging-status">' + chargingCount + '/' + totalCount + ' Currently Charging</span></div>' +
                    '</div>' +
                    
                    '<div class="info-row">' +
                        '<div class="info-label">🔌 Available Connectors:</div>' +
                        connectorsHtml +
                    '</div>' +
                    
                    '<a class="directions-btn" href="https://www.google.com/maps/dir/?api=1&destination=' + station.latitude + ',' + station.longitude + '" target="_blank" rel="noopener noreferrer">' +
                        '🗺️ Get Directions' +
                    '</a>' +
                '</div>';
                
                document.getElementById('panelContent').innerHTML = content;
                // Protect the directions link from ancestor/global handlers that may call preventDefault()
                // by stopping propagation on the link's click event so ancestor listeners won't receive it.
                (function attachDirectionsGuard(){
                    var dir = document.querySelector('#panelContent .directions-btn');
                    if (!dir) return;
                    // Remove any previously-attached guard to avoid duplicate handlers
                    if (dir._pbmitGuardAttached) return;
                    dir.addEventListener('click', function (ev) {
                        // Prevent ancestor handlers from intercepting this click
                        ev.stopPropagation();
                        // Do not call preventDefault() here so the link's default navigation still occurs
                    }, false);
                    dir._pbmitGuardAttached = true;
                })();

                document.getElementById('infoPanel').classList.add('show');
            }

            function highlightMarker(marker) {
                markers.forEach(function(m) {
                    if (m._icon) {
                        m._icon.style.filter = '';
                    }
                });
                
                if (marker._icon) {
                    marker._icon.style.filter = 'brightness(1.3) saturate(1.2)';
                }
                selectedMarker = marker;
            }

            function closePanel() {
                document.getElementById('infoPanel').classList.remove('show');
                if (selectedMarker && selectedMarker._icon) {
                    selectedMarker._icon.style.filter = '';
                }
            }

            function getDirections(lat, lng) {
                const url = 'https://www.google.com/maps/dir/?api=1&destination=' + lat + ',' + lng;
                window.open(url, '_blank');
            }

            function locateUser() {
                if (navigator.geolocation) {
                    navigator.geolocation.getCurrentPosition(function(position) {
                        const lat = position.coords.latitude;
                        const lng = position.coords.longitude;
                        
                        L.circleMarker([lat, lng], {
                            radius: 8,
                            fillColor: '#27ae60',
                            color: 'white',
                            weight: 2,
                            fillOpacity: 1
                        }).addTo(map).bindPopup('📍 You are here');
                        
                        map.setView([lat, lng], 15);
                        
                    }, function(error) {
                        alert('Cannot get your location: ' + error.message);
                    });
                } else {
                    alert('Geolocation not supported');
                }
            }

            document.addEventListener('DOMContentLoaded', function() {
                initMap();
                
                document.getElementById('closeBtn').addEventListener('click', closePanel);
                document.getElementById('locateBtn').addEventListener('click', locateUser);
                
                map.on('click', function(e) {
                    if (!e.originalEvent.target.closest('.leaflet-marker-icon')) {
                        closePanel();
                    }
                });
            });
        </script>
    </body>
</html>
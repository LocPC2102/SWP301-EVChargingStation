<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>EV Charging Map</title>
        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <style>
            body {
                margin: 0;
                padding: 0;
                font-family: Arial;
                overflow: hidden;
            }
            #map {
                position: fixed;
                top: 0;
                left: 350px;
                right: 0;
                bottom: 0;
                z-index: 1;
            }

            .search-panel {
                position: fixed;
                top: 0;
                left: 0;
                background: white;
                box-shadow: 2px 0 10px rgba(0,0,0,0.2);
                z-index: 1000;
                width: 350px;
                height: 100vh;
                overflow-y: auto;
                border: none;
                border-radius: 0;
                transition: width 0.3s ease;
            }

            .search-header {
                background: #27ae60;
                color: white;
                padding: 12px 15px;
                border-radius: 8px 8px 0 0;
                font-weight: bold;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .search-content {
                padding: 15px;
            }

            .search-row {
                margin-bottom: 12px;
            }

            .search-row label {
                display: block;
                font-weight: bold;
                margin-bottom: 4px;
                color: #333;
                font-size: 13px;
            }

            .search-row input, .search-row select {
                width: 100%;
                padding: 8px;
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 14px;
                box-sizing: border-box;
            }

            .price-range {
                display: flex;
                gap: 8px;
            }

            .price-range input {
                width: 48%;
            }

            .search-buttons {
                display: flex;
                gap: 8px;
                margin-top: 15px;
            }

            .btn {
                padding: 10px 15px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-weight: bold;
                flex: 1;
            }

            .btn-search {
                background: #27ae60;
                color: white;
            }

            .btn-clear {
                background: #95a5a6;
                color: white;
            }



            .info-panel {
                position: fixed;
                top: 0;
                right: -350px;
                width: 350px;
                height: 100vh;
                background: white;
                box-shadow: -3px 0 10px rgba(0,0,0,0.3);
                z-index: 1000;
                transition: right 0.3s ease;
                overflow-y: auto;
            }

            .info-panel.show {
                right: 0;
            }

            .panel-header {
                background: #27ae60;
                color: white;
                padding: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .panel-content {
                padding: 20px;
            }

            .close-btn {
                background: none;
                border: none;
                color: white;
                font-size: 24px;
                cursor: pointer;
            }

            .locate-btn {
                position: fixed;
                top: 100px;
                left: 364px;
                background: #27ae60;
                color: white;
                border: none;
                padding: 8px;
                border-radius: 4px;
                cursor: pointer;
                z-index: 1001;
                font-size: 18px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.3);
                transition: all 0.3s ease;
                width: 34px;
                height: 34px;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            
            .locate-btn:hover {
                background: #219a52;
                transform: translateY(-1px);
                box-shadow: 0 4px 15px rgba(0,0,0,0.4);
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
            
            .leaflet-control-zoom {
                margin-left: 15px !important;
                margin-top: 15px !important;
                z-index: 1002 !important;
            }
            
            /* Responsive */
            @media (max-width: 768px) {
                #map {
                    left: 0;
                    top: 50%;
                }
                
                .search-panel {
                    width: 100%;
                    height: 50%;
                    top: 0;
                    left: 0;
                }
                
                .locate-btn {
                    top: 55%;
                    left: 20px;
                }
            }

        </style>
    </head>
    <body>
        <div id="searchPanel" class="search-panel">
            <div class="search-header">
                Search & Filter Stations
            </div>
            <div class="search-content">
                <div class="search-row">
                    <label>Station Name/Address:</label>
                    <input type="text" id="searchText" placeholder="Search stations...">
                </div>
                
                <div class="search-row">
                    <label>Connector Type:</label>
                    <select id="connectorType">
                        <option value="all">All Types</option>
                        <option value="CCS2">CCS2</option>
                        <option value="CCS1">CCS1</option>
                        <option value="CHAdeMO">CHAdeMO</option>
                        <option value="Type2">AC</option>
                    </select>
                </div>
                
                <div class="search-row">
                    <label>Availability Status:</label>
                    <select id="statusFilter">
                        <option value="all">All Status</option>
                        <option value="available">Available</option>
                        <option value="charging">Currently Charging</option>
                        <option value="outoforder">Out of Order</option>
                    </select>
                </div>
                
                <div class="search-row">
                    <label>Charging Speed:</label>
                    <select id="chargingSpeed">
                        <option value="all">All Speeds</option>
                        <option value="slow">Slow (≤11kW)</option>
                        <option value="medium">Medium (12-49kW)</option>
                        <option value="fast">Fast (50-99kW)</option>
                        <option value="ultrafast">Ultra Fast (≥100kW)</option>
                    </select>
                </div>
                
                <div class="search-row">
                    <label>Price Range (VND/kWh):</label>
                    <div class="price-range">
                        <input type="number" id="minPrice" placeholder="Min" min="0" step="100">
                        <input type="number" id="maxPrice" placeholder="Max" min="0" step="100">
                    </div>
                </div>
                
                <div class="search-buttons">
                    <button class="btn btn-search" onclick="searchStations()">Search</button>
                    <button class="btn btn-clear" onclick="clearFilters()">Clear</button>
                </div>
            </div>
            </div>
        </div>

        <!-- Map container -->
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

        <button id="locateBtn" class="locate-btn">☉</button>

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

            function loadStations(searchParams = '') {
                clearMarkers();
                
                fetch('StationController' + searchParams)
                        .then(response => response.json())
                        .then(data => {
                            console.log('Loaded stations:', data.length);
                            data.forEach((station, index) => {
                                const lat = station.latitude || station.Latitude;
                                const lng = station.longitude || station.Longitude;

                                if (lat && lng && !isNaN(lat) && !isNaN(lng)) {
                                    addMarker(station, index);
                                }
                            });
                            
                            if (data.length === 0) {
                                alert('No stations found matching your criteria');
                            }
                        })
                        .catch(error => {
                            console.error('Error loading stations:', error);
                        });
            }

            function clearMarkers() {
                markers.forEach(marker => {
                    map.removeLayer(marker);
                });
                markers = [];
            }

            function searchStations() {
                const searchText = document.getElementById('searchText').value;
                const connectorType = document.getElementById('connectorType').value;
                const status = document.getElementById('statusFilter').value;
                const chargingSpeed = document.getElementById('chargingSpeed').value;
                const minPrice = document.getElementById('minPrice').value;
                const maxPrice = document.getElementById('maxPrice').value;

                let params = [];
                if (searchText) params.push('search=' + encodeURIComponent(searchText));
                if (connectorType !== 'all') params.push('connectorType=' + encodeURIComponent(connectorType));
                if (status !== 'all') params.push('status=' + encodeURIComponent(status));
                if (chargingSpeed !== 'all') params.push('chargingSpeed=' + encodeURIComponent(chargingSpeed));
                if (minPrice) params.push('minPrice=' + encodeURIComponent(minPrice));
                if (maxPrice) params.push('maxPrice=' + encodeURIComponent(maxPrice));

                const queryString = params.length > 0 ? '?' + params.join('&') : '';
                loadStations(queryString);
            }

            function clearFilters() {
                document.getElementById('searchText').value = '';
                document.getElementById('connectorType').value = 'all';
                document.getElementById('statusFilter').value = 'all';
                document.getElementById('chargingSpeed').value = 'all';
                document.getElementById('minPrice').value = '';
                document.getElementById('maxPrice').value = '';
                loadStations();
            }



            function addMarker(station, index) {
                const stationData = {
                    name: station.name || station.Name || 'Station ' + (index + 1),
                    address: station.address || station.Address || 'Address not available',
                    status: station.status || station.Status || 'Status unknown',
                    serviceHours: station.serviceHours || '24/7',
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

                marker.on('click', function () {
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
                    station.connectors.forEach(function (connector) {
                        let statusBadge = '';
                        if (connector.status) {
                            let statusClass = connector.status.toLowerCase() === 'charging' ? 'charging-status' : 'connector-count';
                            statusBadge = '<span class="' + statusClass + '">' + connector.status + '</span>';
                        }

                        let powerInfo = '';
                        try {
                            const caps = JSON.parse(connector.chargingCapabilities || '{}');
                            powerInfo = caps.maxPowerKW ? ` (${caps.maxPowerKW}kW)` : '';
                        } catch (e) {
                            powerInfo = '';
                        }

                        connectorsHtml += '<div class="connector-item">' +
                                '<div class="connector-type">' + (connector.chargingType || connector.typeName || 'Unknown Type') + powerInfo + statusBadge + '</div>' +
                                '<div>' + (connector.typeDescription || 'No description') + '</div>' +
                                '<div style="font-size: 12px; color: #666;">Price: ' + (connector.basePricePerKWH || 'N/A') + ' VND/kWh</div>' +
                                '</div>';
                    });
                    connectorsHtml += '</div>';
                } else {
                    connectorsHtml = '<div>No connector information available</div>';
                }

                const summaryParts = station.connectorSummary.split('/');
                const chargingCount = summaryParts[0] || '0';
                const totalCount = summaryParts[1] || '0';

                const content = '<div class="station-info">' +
                        '<h3>⚡ ' + station.name + '</h3>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Address:</div>' +
                        '<div>' + station.address + '</div>' +
                        '</div>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Service Hours:</div>' +
                        '<div style="color: #27ae60; font-weight: bold;">' + station.serviceHours + '</div>' +
                        '</div>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Status:</div>' +
                        '<div style="color: #27ae60; font-weight: bold;">' + station.status + '</div>' +
                        '</div>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Number of Connectors:</div>' +
                        '<div><span class="connector-count">' + totalCount + ' Connectors</span></div>' +
                        '</div>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Charging Status:</div>' +
                        '<div><span class="charging-status">' + chargingCount + '/' + totalCount + ' Currently Charging</span></div>' +
                        '</div>' +
                        '<div class="info-row">' +
                        '<div class="info-label">Available Connectors:</div>' +
                        connectorsHtml +
                        '</div>' +
                        '<button class="directions-btn" onclick="getDirections(' + station.latitude + ', ' + station.longitude + ')">' +
                        'Get Directions' +
                        '</button>' +
                        '</div>';

                document.getElementById('panelContent').innerHTML = content;
                document.getElementById('infoPanel').classList.add('show');
            }

            function highlightMarker(marker) {
                markers.forEach(function (m) {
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
                    navigator.geolocation.getCurrentPosition(function (position) {
                        const lat = position.coords.latitude;
                        const lng = position.coords.longitude;

                        L.circleMarker([lat, lng], {
                            radius: 8,
                            fillColor: '#27ae60',
                            color: 'white',
                            weight: 2,
                            fillOpacity: 1
                        }).addTo(map).bindPopup('You are here');

                        map.setView([lat, lng], 15);

                    }, function (error) {
                        alert('Cannot get your location: ' + error.message);
                    });
                } else {
                    alert('Geolocation not supported');
                }
            }

            document.addEventListener('DOMContentLoaded', function () {
                initMap();

                document.getElementById('closeBtn').addEventListener('click', closePanel);
                document.getElementById('locateBtn').addEventListener('click', locateUser);

                document.getElementById('searchText').addEventListener('keypress', function(e) {
                    if (e.key === 'Enter') {
                        searchStations();
                    }
                });

                locateUser();

                map.on('click', function (e) {
                    if (!e.originalEvent.target.closest('.leaflet-marker-icon')) {
                        closePanel();
                    }
                });
            });
        </script>
    </body>
</html>
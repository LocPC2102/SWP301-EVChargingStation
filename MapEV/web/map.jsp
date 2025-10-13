<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>EV Charging Map - Dropdown Under Search</title>
        <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
        <style>
            :root {
                --bs-green: #198754; /* primary color requested */
                --panel-width: 360px; /* dropdown width (can change) */
                --panel-height: 66vh; /* dropdown height (2/3 viewport height) */
                --shadow: 0 6px 24px rgba(0,0,0,0.18);
                --info-width: 420px; /* width of right info panel */
            }

            * {
                margin:0;
                padding:0;
                box-sizing:border-box;
            }
            html,body {
                height:100%;
            }
            body {
                font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                background:#f6f7fb;
                overflow:hidden;
                transition: padding-right 0.2s ease;
            }

            /* Map */
            #map {
                position:fixed;
                inset:0;
                z-index:1;
            }

            /* Menu Button */
            .menu-btn {
                position:fixed;
                top:18px;
                left:65px;
                width:40px;
                height:40px;
                border-radius:8px;
                border:none;
                color: #fff;
                background:#000;
                box-shadow:var(--shadow);
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:20px;
                cursor:pointer;
                z-index:1005;
            }

            /* Back Button - Square with rounded corners, left of menu */
            .back-btn {
                position: fixed;
                top: 18px; /* Same as menu button */
                left: 15px; /* 30px (menu left) + 40px (menu width) + 8px (gap) */
                width: 40px;
                height: 40px;
                border-radius: 8px; /* Bo góc nhẹ */
                background: #fff;
                display: flex;
                align-items: center;
                justify-content: center;
                z-index: 1005; /* Same as menu button to avoid being under search */
                box-shadow: var(--shadow);
                border: none;
                cursor: pointer;
                font-size: 18px;
                color: #333;
                transition: all 0.2s ease;
            }
            .back-btn:hover {
                background: #f8f9fa;
                transform: scale(1.05);
            }
            .back-btn:active {
                transform: scale(0.95);
            }


            /* Top Search Bar */
            .top-search-bar {
                position:fixed;
                top:16px;
                left:116px;
                right:140px;
                z-index:1004;
                background:#fff;
                border-radius:10px;
                box-shadow:var(--shadow);
                display:flex;
                align-items:center;
                gap:8px;
                padding:10px 12px;
                max-width:400px;
            }
            .top-search-bar .search-icon {
                font-size:18px;
                color:#666;
            }
            .top-search-bar input {
                border:none;
                outline:none;
                font-size:15px;
                flex:1;
            }
            .top-search-bar .clear-icon {
                display:none;
                cursor:pointer;
                font-size:18px;
                color:#888;
            }

            /* Dropdown panel: anchored under search bar */
            .dropdown-panel {
                position:fixed;
                z-index:1003;
                left:18px; /* will be repositioned by JS to sit under search */
                width:var(--panel-width);
                height:var(--panel-height);
                background:#fff;
                border-radius:12px;
                box-shadow:var(--shadow);
                overflow:auto;
                transform-origin:top;
                transition:transform 0.33s cubic-bezier(.2,.9,.2,1), opacity 0.25s;
                opacity:0;
                pointer-events:none;
                transform:translateY(-6px) scaleY(0.98);
            }
            .dropdown-panel.show {
                opacity:1;
                pointer-events:auto;
                transform:translateY(0) scaleY(1);
            }

            .dropdown-header {
                display:flex;
                align-items:center;
                justify-content:space-between;
                padding:12px 14px;
                border-bottom:1px solid #f1f1f1;
            }
            .dropdown-title {
                font-weight:700;
                font-size:16px;
                display:flex;
                gap:8px;
                align-items:center;
            }
            .dropdown-close {
                border:none;
                background:none;
                font-size:20px;
                cursor:pointer;
                color:#333;
            }

            .dropdown-content {
                padding:12px 14px 20px;
            }
            .menu-item {
                padding:10px 0;
                border-bottom:1px solid #fafafa;
                display:flex;
                gap:12px;
                align-items:center;
            }
            .menu-item .menu-item-icon {
                font-size:18px;
            }

            .filter-row {
                margin:12px 0;
            }
            .filter-row label {
                display:block;
                font-weight:600;
                margin-bottom:6px;
                font-size:13px;
            }
            .filter-row input, .filter-row select {
                width:100%;
                padding:9px 10px;
                border:1px solid #e6e6e6;
                border-radius:8px;
                font-size:14px;
            }
            .price-inputs {
                display:flex;
                gap:10px;
            }
            .price-inputs input {
                width:50%;
            }

            .filter-buttons {
                display:flex;
                gap:10px;
                margin-top:8px;
            }
            .btn {
                padding:10px 12px;
                border-radius:8px;
                border:none;
                cursor:pointer;
                font-weight:700;
            }
            .btn-primary {
                background:var(--bs-green);
                color:#fff;
            }
            .btn-secondary {
                background:#f1f1f1;
                color:#333;
            }

            /* Info panel (right) with image at top */
            .info-panel {
                position:fixed;
                top:0;
                right:calc(-1 * var(--info-width));
                width:var(--info-width);
                height:100vh;
                background:#fff;
                box-shadow:-8px 0 30px rgba(0,0,0,0.14);
                z-index:1003;
                transition:right 0.33s;
                overflow:auto;
            }
            .info-panel.show {
                right:0;
            }
            .info-image {
                width:100%;
                height:210px;
                object-fit:cover;
                display:block;
            }
            .info-header {
                padding:14px 16px;
                border-bottom:1px solid #f5f5f5;
                display:flex;
                justify-content:space-between;
                align-items:center;
            }
            .info-content {
                padding:14px 16px;
            }
            .info-label {
                font-size:12px;
                color:#888;
                margin-bottom:6px;
                font-weight:700;
            }
            .info-value {
                font-size:14px;
                color:#222;
            }
            .directions-btn {
                width:100%;
                padding:12px;
                border-radius:10px;
                border:none;
                background:var(--bs-green);
                color:#fff;
                font-weight:800;
                margin-top:12px;
                cursor:pointer;
            }

            /* Leaflet zoom control placement: fixed bottom-right; when info panel open shift left to sit next to panel */
            .leaflet-control-zoom {
                position:fixed !important;
                bottom:20px !important;
                right:20px !important;
                left:auto !important;
                z-index:1006 !important;
                box-shadow:var(--shadow);
            }
            body.info-open .leaflet-control-zoom {
                right: calc(var(--info-width) + 28px) !important;
            }

            /* locate */
            .locate-btn {
                position:fixed;
                bottom:92px;
                right:20px;
                width:44px;
                height:44px;
                border-radius:50%;
                background:#fff;
                display:flex;
                align-items:center;
                justify-content:center;
                z-index:1004;
                box-shadow:var(--shadow);
                border:none;
                cursor:pointer;
            }
            body.info-open .locate-btn {
                right: calc(var(--info-width) + 28px);
            }

            /* Responsive */
            @media (max-width:900px) {
                .top-search-bar {
                    right:110px;
                    left:72px;
                }
                .dropdown-panel {
                    width:320px;
                }
                .info-panel {
                    width:360px;
                    --info-width:360px;
                }
            }
            @media (max-width:600px) {
                .top-search-bar {
                    left:64px;
                    right:90px;
                    padding:8px 10px;
                }
                .dropdown-panel {
                    left:10px;
                    right:10px;
                    width:auto;
                    border-radius:10px;
                }
                .info-panel {
                    width:100%;
                    right:-100%;
                    --info-width:100%;
                }
                .leaflet-control-zoom {
                    right:20px !important;
                }
                .locate-btn {
                    right:20px !important;
                }
            }

            @media (max-width: 768px) {
                .menu-btn {
                    width: 40px;
                    height: 40px;
                    top: 15px;
                    left: 15px;
                }

                .back-btn {
                    width: 40px;
                    height: 40px;
                    top: 15px;
                    left: 63px; /* 15px + 40px + 8px */
                    font-size: 16px;
                }
            }

            @media (max-width: 480px) {
                .menu-btn {
                    width: 36px;
                    height: 36px;
                    top: 12px;
                    left: 12px;
                }

                .back-btn {
                    width: 36px;
                    height: 36px;
                    top: 12px;
                    left: 56px; /* 12px + 36px + 8px */
                    font-size: 14px;
                }
            }
        </style>
    </head>
    <body>
        <!-- Back Button -->
        <button id="backBtn" class="back-btn" title="Go Back">←</button>

        <!-- Menu button -->
        <button id="menuBtn" class="menu-btn" aria-expanded="false" aria-controls="dropdownPanel">☰</button>

        <!-- Top Search Bar -->
        <div class="top-search-bar" id="topSearchBar">
            <span class="search-icon">🔍</span>
            <input id="topSearch" type="text" placeholder="Search for a location">
            <span id="clearSearch" class="clear-icon">✕</span>
        </div>

        <!-- Dropdown panel (anchored under search) -->
        <div id="dropdownPanel" class="dropdown-panel" role="dialog" aria-hidden="true">
            <div class="dropdown-header">
                <div class="dropdown-title">🗺️ Map & Filters</div>
                <button id="dropdownClose" class="dropdown-close" aria-label="Close">✕</button>
            </div>
            <div class="dropdown-content">
                <div class="menu-item">
                    <div style="flex:1;">
                        <div style="font-weight:800;">Filters</div>
                        <div style="color:#666; font-size:13px;">Refine stations on the map</div>
                    </div>
                </div>

                <div class="filter-row">
                    <label>Station Name / Address</label>
                    <input id="searchText" type="text" placeholder="Search stations...">
                </div>

                <div class="filter-row">
                    <label>Connector Type</label>
                    <select id="connectorType">
                        <option value="all">All Types</option>
                        <option value="CCS2">CCS2</option>
                        <option value="CCS1">CCS1</option>
                        <option value="CHAdeMO">CHAdeMO</option>
                        <option value="Type2">AC Type 2</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Availability Status</label>
                    <select id="statusFilter">
                        <option value="all">All Status</option>
                        <option value="available">Available</option>
                        <option value="charging">Currently Charging</option>
                        <option value="outoforder">Out of Order</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Charging Speed</label>
                    <select id="chargingSpeed">
                        <option value="all">All Speeds</option>
                        <option value="slow">Slow (≤11kW)</option>
                        <option value="medium">Medium (12-49kW)</option>
                        <option value="fast">Fast (50-99kW)</option>
                        <option value="ultrafast">Ultra Fast (≥100kW)</option>
                    </select>
                </div>

                <div class="filter-row">
                    <label>Price Range (VND/kWh)</label>
                    <div class="price-inputs">
                        <input id="minPrice" type="number" placeholder="Min" min="0">
                        <input id="maxPrice" type="number" placeholder="Max" min="0">
                    </div>
                </div>

                <div class="filter-buttons">
                    <button id="applyFiltersBtn" class="btn btn-primary">Apply</button>
                    <button id="clearFiltersBtn" class="btn btn-secondary">Clear</button>
                </div>
            </div>
        </div>

        <!-- Map container -->
        <div id="map"></div>

        <!-- Info panel: image on top + details below -->
        <div id="infoPanel" class="info-panel" aria-hidden="true">
            <img id="stationImage" class="info-image" src="https://parse2.chargehub.com/parse/files/wN79nzHSfAnEsjgSooUeYpN3zEVAplLnq7I0yjmz/91028ea586a1004a3e901f54fb1f1724_Image.jpg" alt="Station image" />
            <div class="info-header">
                <div style="font-weight:800;">Station Info</div>
                <button id="closeInfo" class="dropdown-close">×</button>
            </div>
            <div id="infoContent" class="info-content">
                <p style="color:#999;text-align:center;padding:28px 10px;">Click on a station marker to view details</p>
            </div>
        </div>

        <!-- Locate -->
        <button id="locateBtn" class="locate-btn">⊙</button>

        <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
        <script>
            let map, markers = [], userMarker = null;

            function initMap() {
                // disable default zoomControl and add at bottomright so we can style/move it
                map = L.map('map', {zoomControl: false}).setView([10.8231, 106.6297], 11);
                L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {attribution: '© OpenStreetMap contributors'}).addTo(map);
                L.control.zoom({position: 'bottomright'}).addTo(map);

                loadStations();

                // clicking on map closes info panel
                map.on('click', function (e) {
                    if (!e.originalEvent.target.closest('.leaflet-marker-icon')) {
                        hideInfoPanel();
                    }
                });
            }

            function loadStations(searchParams = '') {
                clearMarkers();
                fetch('StationController' + searchParams)
                        .then(r => r.json())
                        .then(data => {
                            data.forEach((s, i) => {
                                const lat = s.latitude || s.Latitude;
                                const lng = s.longitude || s.Longitude;
                                if (lat && lng && !isNaN(lat) && !isNaN(lng))
                                    addMarker(s, i);
                            });
                        }).catch(err => console.error(err));
            }

            function clearMarkers() {
                markers.forEach(m => map.removeLayer(m));
                markers = [];
            }

            function addMarker(station, index) {
                const stationData = {
                    stationId: station.stationId || station.StationId || '',
                    name: station.name || station.Name || ('Station ' + (index + 1)), 
                    address: station.address || station.Address || 'N/A', 
                    status: station.status || 'Unknown', 
                    serviceHours: station.serviceHours || '24/7', 
                    latitude: station.latitude || station.Latitude, 
                    longitude: station.longitude || station.Longitude, 
                    connectorSummary: station.connectorSummary || '0/0', 
                    connectors: station.connectors || [], 
                    image: station.imageUrl || station.image || ''
                };
                let marker;
                try {
                    const customIcon = L.icon({iconUrl: 'images/iconevmap.png', iconSize: [32, 32], iconAnchor: [16, 32]});
                    marker = L.marker([stationData.latitude, stationData.longitude], {icon: customIcon});
                } catch (e) {
                    marker = L.marker([stationData.latitude, stationData.longitude]);
                }
                marker.stationData = stationData;
                marker.on('click', function () {
                    showStationInfo(this.stationData);
                });
                marker.addTo(map);
                markers.push(marker);
            }

            function showStationInfo(station) {
                // set image (if available) - otherwise keep placeholder
                const img = document.getElementById('stationImage');
                if (station.image)
                    img.src = station.image;
                else
                    img.src = 'https://parse2.chargehub.com/parse/files/wN79nzHSfAnEsjgSooUeYpN3zEVAplLnq7I0yjmz/91028ea586a1004a3e901f54fb1f1724_Image.jpg';

                const summaryParts = (station.connectorSummary || '0/0').split('/');
                const chargingCount = summaryParts[0] || '0';
                const totalCount = summaryParts[1] || '0';

                let connectorsHtml = '';
                if (station.connectors && station.connectors.length > 0) {
                    station.connectors.forEach(conn => {
                        console.log('Station status:', station.status);
                        const power = conn.maxPowerKW ? (' (' + conn.maxPowerKW + 'kW)') : '';
                        const price = conn.basePricePerKWH ? (conn.basePricePerKWH + ' VND/kWh') : 'N/A';
                        const level = conn.chargingLevel ? (' - ' + conn.chargingLevel) : '';
                        
//                        const isAvailable = conn.status && conn.status.toLowerCase() === 'available';
//
//                        const selectBtn = isAvailable
//                            ? `<button 
//                                class="select-btn" 
//                                style="margin-top:8px;padding:6px 10px;border:none;background:#007bff;color:white;border-radius:6px;cursor:pointer;"
//                                onclick="selectStation('${station.stationId}','${conn.poleId}','${conn.connectorId}')">
//                                Chọn trạm
//                              </button>`
//                            : '';
                        
                        connectorsHtml += '<div style="padding:10px;background:#fbfbfb;border-radius:8px;margin-bottom:8px;">' +
                            '<div style="display:flex;justify-content:space-between;align-items:center;font-weight:700;">' + 
                            (conn.chargingType || 'Unknown') + level + power + 
                            '<span style="font-size:12px;padding:4px 8px;border-radius:9px;background:#eef6f4;color:var(--bs-green);">' + 
                            (conn.status || 'Available') + '</span></div>' +
                            '<div style="color:#666;margin-top:6px;">' + (conn.typeDescription || 'No description') + '</div>' +
                            '<div style="color:#666;margin-top:6px;">Price: ' + price + '</div>' +
                            (conn.position ? '<div style="color:#888;font-size:12px;margin-top:4px;">Position: ' + conn.position + '</div>' : '') +
                           // selectBtn +
                            '</div>';
                    });
                } else
                    connectorsHtml = '<div style="color:#999;padding:18px;text-align:center;">No connector info</div>';

                const html = '<div style="font-size:18px;font-weight:800;margin-bottom:8px;">⚡ ' + station.name + '</div>' +
                        '<div class="info-item"><div class="info-label">Address</div><div class="info-value">' + station.address + '</div></div>' +
                        '<div class="info-item" style="margin-top:10px;"><div class="info-label">Service Hours</div><div class="info-value">' + station.serviceHours + '</div></div>' +
                        '<div class="info-item" style="margin-top:10px;"><div class="info-label">Status</div><div class="info-value">' + station.status + '</div></div>' +
                        '<div class="info-item" style="margin-top:10px;"><div class="info-label">Charging Status</div><div class="info-value">' + chargingCount + '/' + totalCount + ' Currently Charging</div></div>' +
                        '<div style="margin-top:12px;"><div class="info-label">Available Connectors</div>' + connectorsHtml + '</div>' +
                        '<button class="directions-btn" onclick="getDirections(' + station.latitude + ',' + station.longitude + ')">Get Directions</button>';

                document.getElementById('infoContent').innerHTML = html;
                document.getElementById('infoPanel').classList.add('show');
                document.getElementById('infoPanel').setAttribute('aria-hidden', 'false');
                document.body.classList.add('info-open');
            }
            
//            function selectStation(stationId, poleId, connectorId) {
//
//                const selectedStation = { stationId, poleId, connectorId };
//                localStorage.setItem('selectedStation', JSON.stringify(selectedStation));
//                alert('Đã chọn trạm thành công!');
//                console.log('Selected Station:', selectedStation);
//            }
//            
            function hideInfoPanel() {
                document.getElementById('infoPanel').classList.remove('show');
                document.getElementById('infoPanel').setAttribute('aria-hidden', 'true');
                document.body.classList.remove('info-open');
            }

            function getDirections(lat, lng) {
                window.open('https://www.google.com/maps/dir/?api=1&destination=' + lat + ',' + lng, '_blank');
            }

            function locateUser() {
                if (navigator.geolocation) {
                    navigator.geolocation.getCurrentPosition(function (pos) {
                        const lat = pos.coords.latitude, lng = pos.coords.longitude;
                        if (userMarker)
                            map.removeLayer(userMarker);
                        userMarker = L.circleMarker([lat, lng], {radius: 9, fillColor: varColor('--bs-green'), color: '#fff', weight: 3, fillOpacity: 1}).addTo(map).bindPopup('You are here');
                        map.setView([lat, lng], 15);
                    }, function (err) {
                        console.warn(err);
                    });
                }
            }

            // helper because CSS variable not directly usable in JS easily
            function varColor(name) {
                return getComputedStyle(document.documentElement).getPropertyValue(name) || '#198754';
            }

            // dropdown position logic: place panel right under search bar and align left with menu button + small offset
            function positionDropdown() {
                const bar = document.getElementById('topSearchBar');
                const panel = document.getElementById('dropdownPanel');
                if (!bar || !panel)
                    return;
                const rect = bar.getBoundingClientRect();
                // we want dropdown to sit under search, aligned to the left edge of menuBtn + small offset
                const desiredLeft = rect.left - 60; // shift so panel sits roughly under menu button area on left
                const left = Math.max(10, desiredLeft);
                panel.style.left = left + 'px';
                // set top to just below the search bar
                panel.style.top = (rect.bottom + 8) + 'px';
                // set width to var panel width but ensure not off-screen
                const vw = window.innerWidth;
                const computedWidth = Math.min(parseInt(getComputedStyle(document.documentElement).getPropertyValue('--panel-width')) || 360, vw - left - 20);
                panel.style.width = computedWidth + 'px';
            }

            function toggleDropdown(show) {
                const panel = document.getElementById('dropdownPanel');
                const btn = document.getElementById('menuBtn');
                if (typeof show === 'undefined')
                    show = !panel.classList.contains('show');
                if (show) {
                    positionDropdown();
                    panel.classList.add('show');
                    panel.setAttribute('aria-hidden', 'false');
                    btn.textContent = '✕';
                    btn.setAttribute('aria-expanded', 'true');
                } else {
                    panel.classList.remove('show');
                    panel.setAttribute('aria-hidden', 'true');
                    btn.textContent = '☰';
                    btn.setAttribute('aria-expanded', 'false');
                }
            }

            document.addEventListener('DOMContentLoaded', function () {
                initMap();
                positionDropdown();
                window.addEventListener('resize', positionDropdown);

                document.getElementById('menuBtn').addEventListener('click', function () {
                    toggleDropdown();
                });
                document.getElementById('dropdownClose').addEventListener('click', function () {
                    toggleDropdown(false);
                });

                document.getElementById('applyFiltersBtn').addEventListener('click', function () {
                    applyFiltersAndClose();
                });
                document.getElementById('clearFiltersBtn').addEventListener('click', function () {
                    clearFilters();
                });

                document.getElementById('topSearch').addEventListener('input', function () {
                    document.getElementById('clearSearch').style.display = this.value ? 'block' : 'none';
                    document.getElementById('searchText').value = this.value;
                });
                document.getElementById('topSearch').addEventListener('keypress', function (e) {
                    if (e.key === 'Enter')
                        applyFiltersAndClose();
                });
                document.getElementById('clearSearch').addEventListener('click', function () {
                    document.getElementById('topSearch').value = '';
                    document.getElementById('searchText').value = '';
                    this.style.display = 'none';
                    clearFilters();
                });

                document.getElementById('closeInfo').addEventListener('click', function () {
                    hideInfoPanel();
                });
                document.getElementById('locateBtn').addEventListener('click', locateUser);

                // Back Button Event Listener - ADD THIS
                document.getElementById('backBtn').addEventListener('click', function () {
                    goBack();
                });

                // close dropdown on escape
                document.addEventListener('keydown', function (e) {
                    if (e.key === 'Escape')
                        toggleDropdown(false);
                });

                // initial locate (non-blocking)
                try {
                    locateUser();
                } catch (e) {
                }
            });

            // Back Button Function
            function goBack() {
                console.log('Back button clicked'); // Debug log
                // Check if there's history to go back to
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // Fallback if no history (e.g., direct access to map)
                    window.location.href = '${pageContext.request.contextPath}/evgrid-demo.pbminfotech.com/html-demo/index-2.jsp';
                }
            }

            function applyFiltersAndClose() {
                const searchText = document.getElementById('searchText').value;
                const connectorType = document.getElementById('connectorType').value;
                const status = document.getElementById('statusFilter').value;
                const chargingSpeed = document.getElementById('chargingSpeed').value;
                const minPrice = document.getElementById('minPrice').value;
                const maxPrice = document.getElementById('maxPrice').value;
                let params = [];
                if (searchText)
                    params.push('search=' + encodeURIComponent(searchText));
                if (connectorType !== 'all')
                    params.push('connectorType=' + encodeURIComponent(connectorType));
                if (status !== 'all')
                    params.push('status=' + encodeURIComponent(status));
                if (chargingSpeed !== 'all')
                    params.push('chargingSpeed=' + encodeURIComponent(chargingSpeed));
                if (minPrice)
                    params.push('minPrice=' + encodeURIComponent(minPrice));
                if (maxPrice)
                    params.push('maxPrice=' + encodeURIComponent(maxPrice));
                const qs = params.length > 0 ? '?' + params.join('&') : '';
                loadStations(qs);
                toggleDropdown(false);
            }

            function clearFilters() {
                document.getElementById('searchText').value = '';
                document.getElementById('topSearch').value = '';
                document.getElementById('connectorType').value = 'all';
                document.getElementById('statusFilter').value = 'all';
                document.getElementById('chargingSpeed').value = 'all';
                document.getElementById('minPrice').value = '';
                document.getElementById('maxPrice').value = '';
                loadStations();
            }

        </script>
    </body>
</html>
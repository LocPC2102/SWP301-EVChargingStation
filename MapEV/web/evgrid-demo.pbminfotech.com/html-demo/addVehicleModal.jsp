<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    /* Add Vehicle Modal Specific Styles */
    #addVehicleModal .modal {
        display: none;
        position: fixed;
        z-index: 2000;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        overflow: auto;
        background-color: rgba(0, 0, 0, 0.5);
        backdrop-filter: blur(4px);
    }

    #addVehicleModal .modal-content {
        background-color: white;
        margin: 5% auto;
        padding: 32px;
        border-radius: 16px;
        max-width: 700px;
        width: 90%;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    }

    #addVehicleModal .close-btn {
        color: #9ca3af;
        float: right;
        font-size: 28px;
        font-weight: bold;
        cursor: pointer;
        transition: color 0.3s ease;
        line-height: 1;
    }

    #addVehicleModal .close-btn:hover {
        color: #1f2937;
    }

    #addVehicleModal .modal-content h3 {
        font-size: 22px;
        font-weight: 700;
        color: #1f2937;
        margin-bottom: 24px;
    }

    /* Two column grid for Add Vehicle form */
    #addVehicleForm {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
        column-gap: 20px;
    }

    /* Full width items */
    #addVehicleForm > div.full-width {
        grid-column: span 2;
        display: flex !important;
        flex-direction: row !important;
        align-items: center;
        justify-content: flex-start;
        gap: 8px;
    }

    #addVehicleForm > div.full-width label {
        margin: 0;
        white-space: nowrap;
    }

    /* Form groups */
    #addVehicleForm > div {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    /* Form inputs */
    #addVehicleForm input,
    #addVehicleForm select {
        padding: 10px 14px;
        border: 1px solid #d1d5db;
        border-radius: 8px;
        font-size: 14px;
        color: #1f2937;
        transition: all 0.3s ease;
    }

    #addVehicleForm input:focus,
    #addVehicleForm select:focus {
        outline: none;
        border-color: #10b981;
        box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
    }

    #addVehicleForm label {
        font-size: 14px;
        font-weight: 500;
        color: #374151;
        margin-bottom: 6px;
    }

    /* Checkbox styling */
    #addVehicleForm input[type="checkbox"] {
        width: 18px;
        height: 18px;
        accent-color: #10b981;
        cursor: pointer;
    }

    /* Small text */
    #addVehicleForm small {
        color: #6b7280;
        font-size: 12px;
    }

    /* Submit button */
    #addVehicleForm .modal-submit-btn {
        width: 100%;
        padding: 12px;
        background: linear-gradient(135deg, #10b981, #059669);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 8px;
    }

    #addVehicleForm .modal-submit-btn:hover {
        background: linear-gradient(135deg, #059669, #047857);
        box-shadow: 0 4px 16px rgba(16, 185, 129, 0.35);
        transform: translateY(-2px);
    }

    #addVehicleForm .full-width-button {
        grid-column: 1 / -1;
        margin-top: 8px;
    }

    /* Responsive */
    @media (max-width: 768px) {
        #addVehicleModal .modal-content {
            max-width: 90%;
            width: 90%;
            padding: 24px;
        }

        #addVehicleForm {
            grid-template-columns: 1fr;
        }

        #addVehicleForm > div.full-width,
        #addVehicleForm > button {
            grid-column: span 1;
        }
    }
</style>
<!-- Add Vehicle Modal -->
<div id="addVehicleModal" class="modal">
    <div class="modal-content">
        <span class="close-btn" onclick="closeModal('addVehicleModal')">&times;</span>
        <h3>Add New Vehicle</h3>
        <form id="addVehicleForm" action="${pageContext.request.contextPath}/MainController" method="post">
            <input type="hidden" name="action" value="addVehicle">
            <input type="hidden" name="userId" value="${sessionScope.user.userId}">
            <input type="hidden" id="returnUrl" name="returnUrl" value="">

            <!-- License Plate -->
            <div>
                <label>License Plate:</label>
                <input type="text" name="licensePlate" required
                       pattern="(^[0-9]{2}[A-Z]-[0-9]{5}$)|(^[0-9]{2}[A-Z][0-9]-[0-9]{4,5}$)"
                       title="Enter correct format: car (51A-12345) or motorcycle (60G1-57356)">
            </div>

            <!-- Brand Dropdown -->
            <div>
                <label for="brandSelect">Brand:</label>
                <select name="brandName" id="brandSelect" required>
                    <option value="">-- Select Brand --</option>
                    <c:forEach var="brand" items="${brandList}">
                        <option value="${brand}">${brand}</option>
                    </c:forEach>
                </select>
            </div>

            <!-- Model Dropdown -->
            <div>
                <label for="modelSelect">Model:</label>
                <select name="modelName" id="modelSelect" required>
                    <option value="">-- Select Model --</option>
                    <c:forEach var="models" items="${brandModelMap}">
                        <c:forEach var="model" items="${models.value}">
                            <option value="${model}">${model}</option>
                        </c:forEach>
                    </c:forEach>
                </select>
            </div>

            <!-- Battery Capacity -->
            <div>
                <label for="batteryCapacity">Battery Capacity (kWh):</label>
                <input type="number" step="0.01" name="batteryCapacity" id="batteryCapacity" readonly>
            </div>

            <!-- Max AC Power -->
            <div>
                <label for="maxACPower">Max AC Power (kW):</label>
                <input type="number" step="0.01" name="maxACPower" id="maxACPower" readonly>
            </div>

            <!-- Max DC Power -->
            <div>
                <label for="maxDCPower">Max DC Power (kW):</label>
                <input type="number" step="0.01" name="maxDCPower" id="maxDCPower" readonly>
            </div>

            <!-- Supported Connectors -->
            <div>
                <label for="supportedConnectors">Supported Connectors:</label>
                <input type="text" name="supportedConnectors" id="supportedConnectors" readonly>
            </div>

            <!-- Vehicle Status (Full width) -->
            <div class="full-width">
                <label for="isDefaultCheckbox">Set as Default Vehicle:</label>
                <input type="checkbox" id="isDefaultCheckbox" name="isDefault" value="1">
            </div>
            <small style="color:#6b7280; display:block; margin-top:6px;">
                Only one vehicle can be default. Checking this will set this vehicle as default.
            </small>
            <button type="submit" class="modal-submit-btn full-width-button">Add Vehicle</button>
        </form>
    </div>
</div>

<script>
    // Set returnUrl when modal opens or when page loads
    document.addEventListener('DOMContentLoaded', function() {
        const returnUrlInput = document.getElementById("returnUrl");
        if (returnUrlInput) {
            returnUrlInput.value = window.location.pathname;
        }
    });
    
    // Brand/Model handling
    const brandModelMap = ${brandModelJson};
    
    const brandSelect = document.getElementById('brandSelect');
    const modelSelect = document.getElementById('modelSelect');
    const batteryCapacityInput = document.getElementById('batteryCapacity');
    const maxACPowerInput = document.getElementById('maxACPower');
    const maxDCPowerInput = document.getElementById('maxDCPower');
    const supportedConnectorsInput = document.getElementById('supportedConnectors');

    function resetVehicleFields() {
        if (batteryCapacityInput) batteryCapacityInput.value = '';
        if (maxACPowerInput) maxACPowerInput.value = '';
        if (maxDCPowerInput) maxDCPowerInput.value = '';
        if (supportedConnectorsInput) supportedConnectorsInput.value = '';
    }

    if (brandSelect && modelSelect) {
        // Handle Brand change
        brandSelect.addEventListener('change', function() {
            const selectedBrand = this.value;
            
            // Clear old model options
            modelSelect.innerHTML = '<option value="">-- Select Model --</option>';

            if (selectedBrand && brandModelMap[selectedBrand]) {
                // Add models for selected brand
                brandModelMap[selectedBrand].forEach(model => {
                    const option = document.createElement('option');
                    option.value = model;
                    option.textContent = model;
                    modelSelect.appendChild(option);
                });
            } else {
                // If no brand selected, show all models
                Object.keys(brandModelMap).forEach(brand => {
                    brandModelMap[brand].forEach(model => {
                        const option = document.createElement('option');
                        option.value = model;
                        option.textContent = model;
                        modelSelect.appendChild(option);
                    });
                });
            }
            resetVehicleFields();
        });

        // Handle Model change
        modelSelect.addEventListener('change', function() {
            const selectedModel = this.value;

            if (!selectedModel) {
                resetVehicleFields();
                return;
            }

            let correspondingBrand = null;
            // Find brand for selected model
            Object.keys(brandModelMap).forEach(brand => {
                if (brandModelMap[brand].includes(selectedModel)) {
                    correspondingBrand = brand;
                }
            });

            if (correspondingBrand) {
                brandSelect.value = correspondingBrand;
                brandSelect.dispatchEvent(new Event('change'));
                modelSelect.value = selectedModel;
            }

            // Fetch vehicle template data
            fetch("ViewProfileController?action=getVehicleTemplate"
                    + "&brandName=" + encodeURIComponent(correspondingBrand)
                    + "&modelName=" + encodeURIComponent(selectedModel))
                    .then(response => {
                        if (!response.ok) throw new Error("Template not found");
                        return response.json();
                    })
                    .then(data => {
                        if (batteryCapacityInput) batteryCapacityInput.value = data.batteryCapacityKWH || '';
                        if (maxACPowerInput) maxACPowerInput.value = data.maxChargingPowerKW_AC || '';
                        if (maxDCPowerInput) maxDCPowerInput.value = data.maxChargingPowerKW_DC || '';
                        if (supportedConnectorsInput) supportedConnectorsInput.value = data.supportedConnectors || '';
                    })
                    .catch(err => {
                        console.error("Error fetching VehicleTemplate:", err);
                        resetVehicleFields();
                    });
        });

        // Initialize on load
        brandSelect.dispatchEvent(new Event('change'));
    }
</script>

<%-- 
    Document   : transaction-history
    Created on : Oct 6, 2025, 6:52:34 PM
    Author     : Dep Bo
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>EV Power-Transaction History</title>
    </head>
    <body>
        <h2>Transactions</h2>

        <table border="1" cellpadding="5">
            <tr>
                <th>Thời gian</th>
                <th>Trạm sạc</th>
                <th>KWh</th>
                <th>Tổng tiền</th>
                <th>Trạng thái</th>
                <th>Phương thức thanh toán</th>
                <th>Action</th>
            </tr>

            <c:forEach var="t" items="${sessionScope.transactions}">
                <tr>
                    <!--Time--> 
                    <td><fmt:formatDate value="${t.createdAt}" pattern="dd/MM/yyyy HH:mm" /></td>

                    <!--Station Name-->
                    <td>
                        <c:if test="${not empty t.stationName}">
                            <c:out value="${t.stationName}" />
                        </c:if>
                    </td>

                    <!--KWH Consumed-->
                    <td>
                        <c:if test="${not empty t.energyDeliveredKWH}">
                            <fmt:formatNumber value="${t.energyDeliveredKWH}" type="number" minFractionDigits="2" maxFractionDigits="2"/>
                        </c:if>
                    </td>


                    <!--Total Amount-->
                    <td>
                        <fmt:formatNumber value="${t.amount}" type="currency" currencySymbol="₫"/>
                    </td>

                    <!--Status-->
                    <td>${t.status}</td>

                    <!--Transaction Type-->
                    <td>
                        <c:choose>
                            <c:when test="${t.transactionType == 'CHARGE_PAYMENT'}">Charge payment</c:when>
                            <c:when test="${t.transactionType == 'WALLET_TOPUP'}">Wallet topup</c:when>
                            <c:when test="${t.transactionType == 'REFUND'}">Refund</c:when>
                            <c:otherwise>-</c:otherwise>
                        </c:choose>
                    </td>

                    <!-- Action -->
                    <td>
                        <form action="TransactionDetailsServlet" method="get">
                            <input type="hidden" name="transactionId" value="${t.transactionId}" />
                            <button type="button"
                                    data-id="${t.transactionId}"
                                    data-createdAt="<fmt:formatDate value='${t.createdAt}' pattern='dd/MM/yyyy HH:mm'/>"
                                    data-stationName="${t.stationName}"
                                    data-poleChargingType="${t.poleName} / ${t.chargingType}"
                                    data-licensePlate="${t.licensePlate}"
                                    data-energyDeliveredKWH="${t.energyDeliveredKWH}"
                                    data-amount="${t.amount}"
                                    data-status="${t.status}"
                                    data-transactionType="<c:choose>
                                        <c:when test='${t.transactionType == "CHARGE_PAYMENT"}'>Charge payment</c:when>
                                        <c:when test='${t.transactionType == "WALLET_TOPUP"}'>Wallet topup</c:when>
                                        <c:when test='${t.transactionType == "REFUND"}'>Refund</c:when>
                                        <c:otherwise>-</c:otherwise>
                                    </c:choose>"
                                    onclick="openModal(this)">
                                Details & Bill
                            </button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <!-- Modal popup -->
        <div id="transactionModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%;
             background-color:rgba(0,0,0,0.5); z-index:1000;">

            <div style="background-color:white; width:600px; margin:50px auto; padding:20px; border-radius:8px; position:relative;">
                <!-- Close button -->
                <span style="position:absolute; top:10px; right:15px; cursor:pointer;" onclick="closeModal()">X</span>

                <!-- Switch button -->
                <button id="switchViewBtn" onclick="switchView()">Show Bill</button>

                <!-- Details section -->
                <div id="detailsView">
                    <h3>Transaction Details</h3>
                    <p><b>Mã giao dịch:</b> <span id="modalTransactionId"></span></p>
                    <p><b>Thời gian:</b> <span id="modalCreatedAt"></span></p>

                    <p id="modalStationP"><b>Trạm sạc:</b> <span id="modalStationName"></span></p>
                    <p id="modalPoleP"><b>Cổng/Loại sạc:</b> <span id="modalPoleChargingType"></span></p>
                    <p id="modalLicenseP"><b>Biển số xe:</b> <span id="modalLicensePlate"></span></p>
                    <p id="modalKwhP"><b>KWh:</b> <span id="modalEnergyDeliveredKWH"></span></p>

                    <p><b>Tổng tiền:</b> <span id="modalAmount"></span></p>
                    <p><b>Trạng thái:</b> <span id="modalStatus"></span></p>
                    <p><b>Phương thức thanh toán:</b> <span id="modalTransactionType"></span></p>
                </div>


                <!-- Bill section -->
                <div id="billView" style="display:none;">
                    <h3>Bill</h3>
                    <p><b>Mã giao dịch:</b> <span id="billTransactionId"></span></p>
                    <p><b>Thời gian:</b> <span id="billCreatedAt"></span></p>
                    <p><b>Tổng tiền:</b> <span id="billAmount"></span></p>
                    <p><b>Trạng thái:</b> <span id="billStatus"></span></p>
                    <p><b>Phương thức thanh toán:</b> <span id="billTransactionType"></span></p>
                </div>
            </div>
        </div>

        <script>
            let showingDetails = true;

            function switchView() {
                showingDetails = !showingDetails;
                document.getElementById("detailsView").style.display = showingDetails ? "block" : "none";
                document.getElementById("billView").style.display = showingDetails ? "none" : "block";
                document.getElementById("switchViewBtn").innerText = showingDetails ? "Show Bill" : "Show Details";
            }

            function openModal(button) {
                document.getElementById("transactionModal").style.display = "block";

                // Mã giao dịch, ngày giờ, tổng tiền, trạng thái, phương thức thanh toán
                document.getElementById("modalTransactionId").innerText = button.dataset.id;
                document.getElementById("modalCreatedAt").innerText = button.dataset.createdat;
                document.getElementById("modalAmount").innerText = button.dataset.amount || '';
                document.getElementById("modalStatus").innerText = button.dataset.status || '';
                document.getElementById("modalTransactionType").innerText = button.dataset.transactiontype || '';

                // Bill
                document.getElementById("billTransactionId").innerText = button.dataset.id;
                document.getElementById("billCreatedAt").innerText = button.dataset.createdat;
                document.getElementById("billAmount").innerText = button.dataset.amount || '';
                document.getElementById("billStatus").innerText = button.dataset.status || '';
                document.getElementById("billTransactionType").innerText = button.dataset.transactiontype || '';

                // Trạm sạc
                let stationP = document.getElementById("modalStationName").parentElement;
                if (button.dataset.stationname) {
                    document.getElementById("modalStationName").innerText = button.dataset.stationname;
                    stationP.style.display = "block";
                } else {
                    stationP.style.display = "none";
                }

                // Cổng/Loại sạc
                let poleP = document.getElementById("modalPoleChargingType").parentElement;
                if (button.dataset.polechargingtype && button.dataset.polechargingtype !== " / ") {
                    document.getElementById("modalPoleChargingType").innerText = button.dataset.polechargingtype;
                    poleP.style.display = "block";
                } else {
                    poleP.style.display = "none";
                }

                // Biển số xe
                let licenseP = document.getElementById("modalLicensePlate").parentElement;
                if (button.dataset.licenseplate) {
                    document.getElementById("modalLicensePlate").innerText = button.dataset.licenseplate;
                    licenseP.style.display = "block";
                } else {
                    licenseP.style.display = "none";
                }

                // KWh
                let kwhP = document.getElementById("modalEnergyDeliveredKWH").parentElement;
                if (button.dataset.energydeliveredkwh) {
                    document.getElementById("modalEnergyDeliveredKWH").innerText = button.dataset.energydeliveredkwh;
                    kwhP.style.display = "block";
                } else {
                    kwhP.style.display = "none";
                }
            }


            function closeModal() {
                document.getElementById("transactionModal").style.display = "none";
            }


        </script>
    </body>
</html>

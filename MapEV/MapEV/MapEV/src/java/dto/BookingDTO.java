package dto;

import java.util.Date;

public class BookingDTO {

    private String bookingId;
    private String userId;
    private String connectorId;
    private Date startTime;
    private Date endTime;
    private String status;
    private Date createdAt;

    // Additional fields for display
    private String stationName;
    private String stationAddress;
    private String poleName;
    private String connectorType;
    private double maxPowerKW;
    private double basePricePerKWH;
    private double bookingFee;
    private String userFullName;
    private String userCCCD;
    private String userPhone;
    private String customerName;
    private String customerEmail;
    
    private String position;

    public BookingDTO() {
    }

    public BookingDTO(String bookingId, String userId, String connectorId, Date startTime, Date endTime, String status) {
        this.bookingId = bookingId;
        this.userId = userId;
        this.connectorId = connectorId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.status = status;
    }

    // Constructor for staff management with customer details
    public BookingDTO(String bookingId, String userId, String connectorId, Date startTime, Date endTime,
            String status, String customerName, String customerEmail, String stationName,
            String stationAddress, String connectorType, double maxPowerKW, double basePricePerKWH) {
        this.bookingId = bookingId;
        this.userId = userId;
        this.connectorId = connectorId;
        this.startTime = startTime;
        this.endTime = endTime;
        this.status = status;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.stationName = stationName;
        this.stationAddress = stationAddress;
        this.connectorType = connectorType;
        this.maxPowerKW = maxPowerKW;
        this.basePricePerKWH = basePricePerKWH;
    }

    // Getters and Setters
    public String getBookingId() {
        return bookingId;
    }

    public void setBookingId(String bookingId) {
        this.bookingId = bookingId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(String connectorId) {
        this.connectorId = connectorId;
    }

    public Date getStartTime() {
        return startTime;
    }

    public void setStartTime(Date startTime) {
        this.startTime = startTime;
    }

    public Date getEndTime() {
        return endTime;
    }

    public void setEndTime(Date endTime) {
        this.endTime = endTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public String getStationName() {
        return stationName;
    }

    public void setStationName(String stationName) {
        this.stationName = stationName;
    }

    public String getStationAddress() {
        return stationAddress;
    }

    public void setStationAddress(String stationAddress) {
        this.stationAddress = stationAddress;
    }

    public String getPoleName() {
        return poleName;
    }

    public void setPoleName(String poleName) {
        this.poleName = poleName;
    }

    public String getConnectorType() {
        return connectorType;
    }

    public void setConnectorType(String connectorType) {
        this.connectorType = connectorType;
    }

    public double getMaxPowerKW() {
        return maxPowerKW;
    }

    public void setMaxPowerKW(double maxPowerKW) {
        this.maxPowerKW = maxPowerKW;
    }

    public double getBasePricePerKWH() {
        return basePricePerKWH;
    }

    public void setBasePricePerKWH(double basePricePerKWH) {
        this.basePricePerKWH = basePricePerKWH;
    }

    public double getBookingFee() {
        return bookingFee;
    }

    public void setBookingFee(double bookingFee) {
        this.bookingFee = bookingFee;
    }

    public String getUserFullName() {
        return userFullName;
    }

    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }

    public String getUserCCCD() {
        return userCCCD;
    }

    public void setUserCCCD(String userCCCD) {
        this.userCCCD = userCCCD;
    }

    public String getUserPhone() {
        return userPhone;
    }

    public void setUserPhone(String userPhone) {
        this.userPhone = userPhone;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }
    
    
}

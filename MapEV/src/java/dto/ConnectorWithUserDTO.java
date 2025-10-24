package dto;

import java.sql.Timestamp;

public class ConnectorWithUserDTO {

    // Connector info
    private String connectorId;
    private String type;
    private String level;
    private double power;
    private String position;
    private String status;
    private double price;

    // Current user charging/booking info
    private String userName;
    private String userPhone;
    private String vehicle;
    private String licensePlate;
    private double energy;
    private Timestamp startTime;
    private Timestamp endTime;
    private String bookingId; // NEW

    public ConnectorWithUserDTO() {
    }

    // Getters and Setters
    public String getConnectorId() {
        return connectorId;
    }

    public void setConnectorId(String connectorId) {
        this.connectorId = connectorId;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getLevel() {
        return level;
    }

    public void setLevel(String level) {
        this.level = level;
    }

    public double getPower() {
        return power;
    }

    public void setPower(double power) {
        this.power = power;
    }

    public String getPosition() {
        return position;
    }

    public void setPosition(String position) {
        this.position = position;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getUserPhone() {
        return userPhone;
    }

    public void setUserPhone(String userPhone) {
        this.userPhone = userPhone;
    }

    public String getVehicle() {
        return vehicle;
    }

    public void setVehicle(String vehicle) {
        this.vehicle = vehicle;
    }

    public String getLicensePlate() {
        return licensePlate;
    }

    public void setLicensePlate(String licensePlate) {
        this.licensePlate = licensePlate;
    }

    public double getEnergy() {
        return energy;
    }

    public void setEnergy(double energy) {
        this.energy = energy;
    }

    public Timestamp getStartTime() {
        return startTime;
    }

    public void setStartTime(Timestamp startTime) {
        this.startTime = startTime;
    }

    public String getBookingId() {
        return bookingId;
    }

    public void setBookingId(String bookingId) {
        this.bookingId = bookingId;
    }

    public boolean hasUser() {
        return userName != null && !userName.isEmpty() && !"N/A".equals(userName);
    }

    public boolean isBooking() {
        return "Booking".equals(status) && hasUser();
    }

    public boolean isCharging() {
        return "Charging".equals(status) && hasUser();
    }

    public Timestamp getEndTime() {
        return endTime;
    }           

    public void setEndTime(Timestamp endTime) {
        this.endTime = endTime;
    } 
}

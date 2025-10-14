package dto;

public class StaffDTO {
    private String staffId;
    private String userId;
    private String stationId;

    private String fullName;
    private Double salary;
    private Double cashHandledToday;
    private String status;

    public StaffDTO() {}

    public String getStaffId() { return staffId; }
    public void setStaffId(String staffId) { this.staffId = staffId; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getStationId() { return stationId; }
    public void setStationId(String stationId) { this.stationId = stationId; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public Double getSalary() { return salary; }
    public void setSalary(Double salary) { this.salary = salary; }

    public Double getCashHandledToday() { return cashHandledToday; }
    public void setCashHandledToday(Double cashHandledToday) { this.cashHandledToday = cashHandledToday; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
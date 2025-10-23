package dto;

public class StaffDTO {
    private String staffId;
    private String userId;
    private String stationId;
    private String stationName;
    private String fullName;
    private Double cashHandledToday;
    private String status;
    private String notes;
    private String email;
    public StaffDTO() {}

    
    public String getStationName() {
        return stationName;
    }

    public void setStationName(String stationName) {
        this.stationName = stationName;
    }
    public String getStaffId() { return staffId; }
    public void setStaffId(String staffId) { this.staffId = staffId; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getStationId() { return stationId; }
    public void setStationId(String stationId) { this.stationId = stationId; }

    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }

    public Double getCashHandledToday() { return cashHandledToday; }
    public void setCashHandledToday(Double cashHandledToday) { this.cashHandledToday = cashHandledToday; }

    public String getNotes() {
        return notes;
    }
    public void setNotes(String notes) {
        this.notes = notes;
    }
    public String getEmail() { 
        return email;
    }

    public void setEmail(String email) { 
        this.email = email;
    }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
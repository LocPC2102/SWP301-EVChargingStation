DROP DATABASE EVPower_9;
GO

use master

CREATE DATABASE EVPower_9;
GO

USE EVPower_9;
GO

-- 1. 
CREATE TABLE Companies (
    CompanyId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    CompanyName NVARCHAR(255) NOT NULL,
    TaxCode VARCHAR(20) UNIQUE NULL,
    Address NVARCHAR(500) NULL,
    ContactEmail VARCHAR(255) NULL,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active',
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2.
CREATE TABLE Users (
    UserId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    FullName NVARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    PhoneNumber VARCHAR(20)  NULL,
    PasswordHash VARCHAR(255) NULL,
    Role VARCHAR(50) NOT NULL DEFAULT 'DRIVER', -- ADMIN, DRIVER, STAFF
    Status VARCHAR(50) NOT NULL DEFAULT 'Pending', -- Active, Pending 

	-- Thuoc company
	CompanyId UNIQUEIDENTIFIER NULL,

    -- Driver Profile fields
    TotalKWhConsumed DECIMAL(12,3) NOT NULL DEFAULT 0, -- Tổng KWH đã tiêu thụ
    LifetimeSpending DECIMAL(15,2) NOT NULL DEFAULT 0, -- Số tiền đã tiêu
    
    -- Wallet Balance
    WalletBalance DECIMAL(15,2) NOT NULL DEFAULT 0, -- Số dư ví

    -- Social Account
    GoogleId VARCHAR(255) NULL,
    AvatarUrl NVARCHAR(500) NULL,

	CCCD VARCHAR(20) NULL,
    CccdFrontImage NVARCHAR(500) NULL, 
    CccdBackImage NVARCHAR(500) NULL,

    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId)
);

-- 3.
CREATE TABLE Subscriptions (
    SubscriptionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NULL,        -- Cho B2C subscription
    CompanyId UNIQUEIDENTIFIER NULL,     -- Cho B2B subscription
    
    -- Subscription Plan Info
    PlanName NVARCHAR(100) NOT NULL,    -- Personal Basic, Personal Premium, Business Standard, etc.
    PlanType VARCHAR(20) NOT NULL,      -- B2C, B2B
    MonthlyFee DECIMAL(15,2) NOT NULL,  -- Gia goi cuoc
 
    -- Benefits
    MonthlyFreeKWH DECIMAL(12,3) NOT NULL DEFAULT 0, -- Moi thang se cho bao nhieu kwh free
    PriceDiscountPercent DECIMAL(5,2) NOT NULL DEFAULT 0, -- 30.00 = 30% discount, Giam gia sac co ban
    
    -- Subscription Status
    StartDate DATE NOT NULL, -- Ngay user/compnay dang ky subscription
    EndDate DATE NULL, -- Ngay subscription hết hạn
    Status VARCHAR(20) NOT NULL DEFAULT 'Active', -- Active, Cancelled, Expired
    
    -- Monthly tracking
    UsedFreeKWH DECIMAL(12,3) NOT NULL DEFAULT 0, -- User/Company đã dùng được bao nhiêu kwh free
    FreeKWhResetDate DATE NOT NULL,      -- Ngày reset KWH free (thường là đầu tháng)
    
    Description NVARCHAR(500) NULL,
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, -- Ngày gói cước được tạo
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT CHK_Subscription_Owner CHECK (UserId IS NOT NULL OR CompanyId IS NOT NULL),
    CONSTRAINT CHK_Subscription_Type CHECK (
        (PlanType = 'B2C' AND UserId IS NOT NULL AND CompanyId IS NULL) OR
        (PlanType = 'B2B' AND CompanyId IS NOT NULL AND UserId IS NULL)
    ),
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE,
    FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId) ON DELETE CASCADE
);

-- 4. 
CREATE TABLE ChargingStations (
    StationId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(), 
    StationName NVARCHAR(255) NOT NULL,
    Address NVARCHAR(MAX) NOT NULL,
    Latitude DECIMAL(10,8) NOT NULL,
    Longitude DECIMAL(11,8) NOT NULL,
    ServiceHours VARCHAR(100) NULL, -- thời gian hoạt động của trạm (7h-21h, 24/7, 24/24)
    Status VARCHAR(50) NOT NULL DEFAULT 'Active',
    
    -- Staff assignments as JSON array: [{"StaffUserId": "xxx", "Role": "Manager"}]
    StaffAssignments NVARCHAR(MAX) NULL, -- staff nào được phân công làm việc tại trạm
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 5.
CREATE TABLE ChargingPoles (
    PoleId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    StationId UNIQUEIDENTIFIER NOT NULL,
    PoleName NVARCHAR(100) NOT NULL,         -- "Pole 1", "Pole 2"
    PoleModel NVARCHAR(100) NULL,            -- Model thiết bị (ABB Terra, Delta, ...)
    Status VARCHAR(50) NOT NULL DEFAULT 'Active',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (StationId) REFERENCES ChargingStations(StationId) ON DELETE CASCADE
);

-- 6.
CREATE TABLE Connectors (
	ConnectorId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    PoleId  UNIQUEIDENTIFIER NOT NULL,
    
    -- Connector Type info
    ChargingType VARCHAR(50) NOT NULL, -- CCS, CHAdeMO, Type2, etc.
	ChargingLevel VARCHAR(20) NOT NULL,          -- 'AC' hoặc 'DC'
	MaxPowerKW DECIMAL(10,2) NOT NULL,           -- ví dụ: 22, 50, 150
    BasePricePerKWH DECIMAL(10,2) NOT NULL, -- Giá cơ sở (VND/kWh)
    TypeDescription NVARCHAR(255) NULL,
       
    Position VARCHAR(50) NULL, -- vị trí trên trụ sạc (trái phải trên dưới,...)
    Status VARCHAR(50) NOT NULL DEFAULT 'Available', -- Available, InUse, Unavailable, Maintenance, Booking
	
    FOREIGN KEY (PoleId) REFERENCES ChargingPoles(PoleId) ON DELETE CASCADE
);

-- 7.  
CREATE TABLE Bookings (
    BookingId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NOT NULL,
    CompanyId UNIQUEIDENTIFIER NULL,
	ConnectorId UNIQUEIDENTIFIER NOT NULL,
    StartTime DATETIME NOT NULL,
    EndTime DATETIME NOT NULL,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active', -- Booked, Cancelled, Expired, Completed
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId),
	FOREIGN KEY (ConnectorId) REFERENCES Connectors(ConnectorId),
);

-- 8.
CREATE TABLE Staff (
    StaffId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    -- Mỗi staff tương ứng với 1 user có Role = 'STAFF'
    UserId UNIQUEIDENTIFIER NOT NULL,
    StationId UNIQUEIDENTIFIER NULL, -- Làm việc tại trạm nào

    -- Thông tin nhân sự cơ bản
    Salary DECIMAL(15,2) NULL,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active', -- Active, OnLeave, Resigned, Suspended

    -- Kỹ năng & năng lực
    Notes NVARCHAR(MAX) NULL,   -- Ghi chú thêm

    -- Theo dõi hoạt động
    CashHandledToday DECIMAL(15,2) NULL DEFAULT 0, -- Tổng tiền mặt đã xử lý trong ngày
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Ràng buộc khóa ngoại
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE,
    FOREIGN KEY (StationId) REFERENCES ChargingStations(StationId) ON DELETE SET NULL
);

-- 9.
CREATE TABLE Vehicles (
    VehicleId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NULL,
    CompanyId UNIQUEIDENTIFIER NULL,
    LicensePlate VARCHAR(20) NOT NULL UNIQUE,
    
    -- Vehicle Model info
    BrandName NVARCHAR(100) NOT NULL, -- tên hãng
    ModelName NVARCHAR(100) NOT NULL, -- tên model 
    --ReleaseYear INT NULL,
    BatteryCapacityKWH DECIMAL(6,2) NOT NULL, -- dung lượng pin của xe
    MaxChargingPowerKW_AC DECIMAL(6,2) NULL, -- Công suất sạc tối đa khi sạc AC
    MaxChargingPowerKW_DC DECIMAL(6,2) NULL, -- Công suất sạc tối đa khi sạc DC
    
    -- Supported connectors as JSON array: ["CCS", "Type2"]
    SupportedConnectors NVARCHAR(MAX) NOT NULL, --Danh sách chuẩn đầu sạc mà xe hỗ trợ

    IsDefault BIT NOT NULL DEFAULT 0, -- có phải xe mặc định của user hay không
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, --Thời điểm xe được thêm vào hệ thống.
    
    CONSTRAINT CHK_Vehicle_Ownership CHECK (UserId IS NOT NULL OR CompanyId IS NOT NULL),
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId)
);
-- 12. 
CREATE TABLE UserInvoices (
    UserInvoiceId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    InvoiceNumber VARCHAR(50) UNIQUE NOT NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,

    Amount DECIMAL(15,2) NOT NULL,                            -- Tổng tiền hóa đơn
	Status VARCHAR(50) NOT NULL DEFAULT 'Pending',			  -- Paid, Pending, Failed, Cancelled

	BillingPeriodStartDate DATE NOT NULL,					  -- Ngày bắt đầu kỳ tính hóa đơn
    BillingPeriodEndDate DATE NOT NULL,						  -- Ngày kết thúc kỳ tính hóa đơn

    IssueDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,	  -- Ngày phát hành hóa đơn
	DueDate DATETIME NULL,									  -- Hạn thanh toán

    PaidAt DATETIME NULL,								      -- Thời điểm thanh toán
	PaymentMethod VARCHAR(50) NULL,							  -- Hình thức thanh toán (Wallet, Bank, Momo,...)
	Content NVARCHAR(500) NULL,							      -- Nội dung chuyển khoản
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);

-- 12. 
CREATE TABLE CompanyInvoices (
    CompanyInvoiceId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    InvoiceNumber VARCHAR(50) UNIQUE NOT NULL,
    CompanyId UNIQUEIDENTIFIER NOT NULL,

    Amount DECIMAL(15,2) NOT NULL,								-- Tổng tiền hóa đơn
	Status VARCHAR(50) NOT NULL DEFAULT 'Pending',			    -- Paid, Pending, Failed, Cancelled

    BillingPeriodStartDate DATE NOT NULL,
    BillingPeriodEndDate DATE NOT NULL,
    
    IssueDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	DueDate DATETIME NULL,

    PaidAt DATETIME NULL,
	PaymentMethod VARCHAR(50) NULL, 
    Content NVARCHAR(500) NULL,								   -- Nội dung chuyển khoản

    FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId)
);

-- 10.
CREATE TABLE ChargingSessions (
    SessionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NOT NULL,
    CompanyId UNIQUEIDENTIFIER NULL,
    VehicleId UNIQUEIDENTIFIER NULL,
    ConnectorId UNIQUEIDENTIFIER NOT NULL,
	BookingId UNIQUEIDENTIFIER NULL --mới thêm vô 
    
    BasePricePerKWH DECIMAL(10,2) NOT NULL,      -- Giá gốc
    AppliedPricePerKWH DECIMAL(10,2) NOT NULL,   -- Giá sau khi áp discount/subscription
    SubscriptionId UNIQUEIDENTIFIER NULL,        -- Gói cước áp dụng
    
    StartTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    EndTime DATETIME NULL,
    EnergyDeliveredKWH DECIMAL(8,3) NOT NULL DEFAULT 0,
    TotalCost DECIMAL(10,2) NOT NULL DEFAULT 0,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active', -- Active, Completed
    
	UserInvoiceId UNIQUEIDENTIFIER NULL,  -- liên kết tới bill tháng
    CompanyInvoiceId UNIQUEIDENTIFIER NULL, -- liên kết tới bill tháng

    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (CompanyId) REFERENCES Companies(CompanyId),
    FOREIGN KEY (VehicleId) REFERENCES Vehicles(VehicleId),
    FOREIGN KEY (SubscriptionId) REFERENCES Subscriptions(SubscriptionId),
    FOREIGN KEY (ConnectorId) REFERENCES Connectors(ConnectorId),
    FOREIGN KEY (UserInvoiceId) REFERENCES UserInvoices(UserInvoiceId),
    FOREIGN KEY (CompanyInvoiceId) REFERENCES CompanyInvoices(CompanyInvoiceId)
);

-- 11. 
CREATE TABLE Transactions (
    TransactionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    -- Liên kết hóa đơn
    UserInvoiceId UNIQUEIDENTIFIER NULL,
    CompanyInvoiceId UNIQUEIDENTIFIER NULL,
    
    TransactionType VARCHAR(50) NOT NULL, -- Charge Payment, Wallet Popup, Refund
    Amount DECIMAL(15,2) NOT NULL,
    
    -- Payment info as JSON: {"method": "wallet", "provider": "momo", "providerTransactionId": "xxx"}
    PaymentDetails NVARCHAR(MAX) NOT NULL,
    
    -- Wallet balance after transaction (for wallet transactions)
    WalletBalanceAfter DECIMAL(15,2) NULL,
    
    Status VARCHAR(50) NOT NULL DEFAULT 'Pending', -- Completed, Pending, Failed, Cancelled
    ProcessedByStaffId UNIQUEIDENTIFIER NULL, -- Nhân viên xác nhận refund
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserInvoiceId) REFERENCES UserInvoices(UserInvoiceId),
    FOREIGN KEY (CompanyInvoiceId) REFERENCES CompanyInvoices(CompanyInvoiceId),
    FOREIGN KEY (ProcessedByStaffId) REFERENCES Users(UserId),
    
    CONSTRAINT CHK_Transaction_Invoice CHECK (
        (TransactionType = 'CHARGE_PAYMENT' AND (UserInvoiceId IS NOT NULL OR CompanyInvoiceId IS NOT NULL))
        OR (TransactionType IN ('WALLET_TOPUP','REFUND') AND UserInvoiceId IS NULL AND CompanyInvoiceId IS NULL)
    )
);
-- 14. 
CREATE TABLE Incidents (
    IncidentId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    ConnectorId UNIQUEIDENTIFIER NOT NULL,
    PoleId UNIQUEIDENTIFIER NOT NULL,
    
    IncidentType VARCHAR(50) NOT NULL DEFAULT 'MALFUNCTION', -- MALFUNCTION, STATUS_CHANGE, MAINTENANCE
    Description NVARCHAR(MAX) NOT NULL,
    Severity VARCHAR(20) NOT NULL DEFAULT 'Medium', -- Mức độ nghiêm trọng
    Status VARCHAR(20) NOT NULL DEFAULT 'New', -- In Progress, Resolved
    
    -- Maintenance ticket info
    AssignedToUserId UNIQUEIDENTIFIER NULL, --id của staff sửa chữa
     
	-- Status history as JSON: [{"status": "Available", "startTime": "2024-01-01T08:00:00", "endTime": "2024-01-01T10:00:00"}]
    StatusHistory NVARCHAR(MAX) NULL,

    ReportedByStaffId UNIQUEIDENTIFIER NOT NULL, -- staff nào báo cáo
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (ConnectorId) REFERENCES Connectors(ConnectorId),
	FOREIGN KEY (PoleId) REFERENCES ChargingPoles(PoleId),
    FOREIGN KEY (ReportedByStaffId) REFERENCES Users(UserId),
    FOREIGN KEY (AssignedToUserId) REFERENCES Users(UserId)
);

/* 15. REPORTS - Hợp nhất tất cả bảng báo cáo, Invoices, DriverTierHistory
CREATE TABLE Reports (
    ReportId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    ReportType VARCHAR(50) NOT NULL, -- USER_MONTHLY_COST, USER_CHARGING_HABITS, REVENUE_BY_STATION, REVENUE_BY_TIME, STATION_USAGE_PATTERN, AI_DEMAND_FORECAST  
    ReportDate DATE NOT NULL,
    EntityId UNIQUEIDENTIFIER NOT NULL, -- StationId, CompanyId, UserId
    
    -- Report data as JSON based on type:
    -- Daily Station: {"totalSessions": 50, "totalKWH": 500.5, "totalRevenue": 1750000}
    -- User Invoice: {"invoiceNumber": "INV-001", "sessionId": "xxx", "amount": 50000}
    -- Tier History: {"oldTierId": 1, "newTierId": 2, "reason": "Spending threshold reached"}
    ReportData NVARCHAR(MAX) NOT NULL,
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
);*/
select * from ChargingStations
select * from ChargingPoles
select * from Connectors

-- 2. Insert charging stations in Ho Chi Minh City
INSERT INTO ChargingStations (StationId, StationName, Address, Latitude, Longitude, ServiceHours, Status) VALUES
(NEWID(), N'Trạm sạc VinFast Landmark 81', N'Vinhomes Central Park, 208 Nguyễn Hữu Cảnh, Bình Thạnh, TP.HCM', 10.7954, 106.7218, '24/7', 'Active'),
(NEWID(), N'Trạm sạc Diamond Plaza', N'34 Lê Duẩn, Bến Nghé, Quận 1, TP.HCM', 10.7787, 106.6984, '6:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Crescent Mall', N'101 Tôn Dật Tiên, Tân Phú, Quận 7, TP.HCM', 10.7359, 106.7196, '8:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Saigon Centre', N'65 Lê Lợi, Bến Nghé, Quận 1, TP.HCM', 10.7739, 106.7009, '24/7', 'Active'),
(NEWID(), N'Trạm sạc AEON Mall Tân Phú', N'30 Bờ Bao Tân Thắng, Sơn Kỳ, Tân Phú, TP.HCM', 10.7894, 106.6197, '9:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Bitexco Financial Tower', N'2 Hải Triều, Bến Nghé, Quận 1, TP.HCM', 10.7717, 106.7041, '6:00-23:00', 'Active'),
(NEWID(), N'Trạm sạc Vincom Đồng Khởi', N'72 Lê Thánh Tôn & 45A Lý Tự Trọng, Bến Nghé, Quận 1, TP.HCM', 10.7766, 106.7013, '10:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc SC VivoCity', N'1058 Nguyễn Văn Linh, Tân Phong, Quận 7, TP.HCM', 10.7285, 106.7138, '10:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Lotte Mart Gò Vấp', N'242 Nguyễn Văn Lượng, Phường 10, Gò Vấp, TP.HCM', 10.8207, 106.6829, '8:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc AEON Mall Bình Tân', N'1 Đường số 17A, Bình Trị Đông B, Bình Tân, TP.HCM', 10.7445, 106.6050, '9:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Nowzone Fashion Mall', N'235 Nguyễn Văn Cừ, Phường 4, Quận 5, TP.HCM', 10.7602, 106.6837, '10:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Parkson Hùng Vương Plaza', N'126 Hùng Vương, Phường 12, Quận 5, TP.HCM', 10.7545, 106.6751, '10:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Vincom Center Thủ Đức', N'216 Võ Văn Ngân, Bình Thọ, Thủ Đức, TP.HCM', 10.8506, 106.7711, '9:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Gigamall Thủ Đức', N'240-242 Phạm Văn Đồng, Hiệp Bình Chánh, Thủ Đức, TP.HCM', 10.8451, 106.7697, '9:00-22:00', 'Active'),
(NEWID(), N'Trạm sạc Estella Place', N'88 Song Hành, An Phú, Quận 2, TP.HCM', 10.7804, 106.7429, '10:00-22:00', 'Active');

-- B1: Khai báo các biến để lưu StationId của 15 trạm sạc đã có
DECLARE @Landmark81 UNIQUEIDENTIFIER,
        @DiamondPlaza UNIQUEIDENTIFIER,
        @CrescentMall UNIQUEIDENTIFIER,
        @SaigonCentre UNIQUEIDENTIFIER,
        @AeonTanPhu UNIQUEIDENTIFIER,
        @Bitexco UNIQUEIDENTIFIER,
        @VincomDongKhoi UNIQUEIDENTIFIER,
        @SCVivoCity UNIQUEIDENTIFIER,
        @LotteGoVap UNIQUEIDENTIFIER,
        @AeonBinhTan UNIQUEIDENTIFIER,
        @Nowzone UNIQUEIDENTIFIER,
        @ParksonHungVuong UNIQUEIDENTIFIER,
        @VincomThuDuc UNIQUEIDENTIFIER,
        @Gigamall UNIQUEIDENTIFIER,
        @EstellaPlace UNIQUEIDENTIFIER;

-- B2: Lấy StationId từ bảng ChargingStations dựa vào tên và gán vào các biến tương ứng
SELECT @Landmark81 = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81';
SELECT @DiamondPlaza = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza';
SELECT @CrescentMall = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall';
SELECT @SaigonCentre = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre';
SELECT @AeonTanPhu = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú';
SELECT @Bitexco = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower';
SELECT @VincomDongKhoi = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi';
SELECT @SCVivoCity = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity';
SELECT @LotteGoVap = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp';
SELECT @AeonBinhTan = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân';
SELECT @Nowzone = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall';
SELECT @ParksonHungVuong = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza';
SELECT @VincomThuDuc = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức';
SELECT @Gigamall = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức';
SELECT @EstellaPlace = StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place';

-- ===== Trạm 1: Landmark 81 (6 trụ) =====
DECLARE @LM81_P1 UNIQUEIDENTIFIER = NEWID(), @LM81_P2 UNIQUEIDENTIFIER = NEWID(), @LM81_P3 UNIQUEIDENTIFIER = NEWID(), @LM81_P4 UNIQUEIDENTIFIER = NEWID(), @LM81_P5 UNIQUEIDENTIFIER = NEWID(), @LM81_P6 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@LM81_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'DC-01', N'ABB Terra HP 175kW', 'Active'),
(@LM81_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'DC-02', N'ABB Terra HP 175kW', 'Active'),
(@LM81_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-01', N'Delta AC Max 22kW', 'Active'),
(@LM81_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-02', N'Delta AC Max 22kW', 'Active'),
(@LM81_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-03', N'Delta AC Max 22kW', 'Maintenance'),
(@LM81_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-04', N'Delta AC Max 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@LM81_P1, 'CCS2', 'DC', 150, 3850, 'Available'), (@LM81_P1, 'CCS2', 'DC', 150, 3850, 'Chagring'),
(@LM81_P2, 'CCS2', 'DC', 150, 3850, 'Available'), (@LM81_P2, 'CCS2', 'DC', 150, 3850, 'Available'),
(@LM81_P3, 'Type2', 'AC', 22, 3210, 'Chagring'), (@LM81_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@LM81_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@LM81_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@LM81_P5, 'Type2', 'AC', 22, 3210, 'Maintenance'), (@LM81_P5, 'Type2', 'AC', 22, 3210, 'Maintenance'),
(@LM81_P6, 'Type2', 'AC', 22, 3210, 'Chagring'), (@LM81_P6, 'Type2', 'AC', 22, 3210, 'Chagring');
GO

-- ===== Trạm 2: Diamond Plaza (5 trụ) =====
DECLARE @DP_P1 UNIQUEIDENTIFIER = NEWID(), @DP_P2 UNIQUEIDENTIFIER = NEWID(), @DP_P3 UNIQUEIDENTIFIER = NEWID(), @DP_P4 UNIQUEIDENTIFIER = NEWID(), @DP_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@DP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'DC-01', N'StarCharge Titan 60kW', 'Active'),
(@DP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'DC-02', N'StarCharge Titan 60kW', 'Active'),
(@DP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-01', N'EVBox Elvi 22kW', 'Active'),
(@DP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-02', N'EVBox Elvi 22kW', 'Active'),
(@DP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-03', N'EVBox Elvi 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@DP_P1, 'CCS2', 'DC', 60, 3450, 'Available'), (@DP_P1, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@DP_P2, 'CCS2', 'DC', 60, 3450, 'Chagring'), (@DP_P2, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@DP_P3, 'Type2', 'AC', 22, 3210, 'Available'), (@DP_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@DP_P4, 'Type2', 'AC', 22, 3210, 'Chagring'), (@DP_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@DP_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@DP_P5, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 3: Crescent Mall (7 trụ) =====
DECLARE @CM_P1 UNIQUEIDENTIFIER = NEWID(), @CM_P2 UNIQUEIDENTIFIER = NEWID(), @CM_P3 UNIQUEIDENTIFIER = NEWID(), @CM_P4 UNIQUEIDENTIFIER = NEWID(), @CM_P5 UNIQUEIDENTIFIER = NEWID(), @CM_P6 UNIQUEIDENTIFIER = NEWID(), @CM_P7 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@CM_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-01', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-02', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-03', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-04', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-05', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-06', N'Siemens VersiCharge 11kW', 'Active'),
(@CM_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-07', N'Siemens VersiCharge 11kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@CM_P1, 'Type2', 'AC', 11, 3000, 'Available'), (@CM_P1, 'Type2', 'AC', 11, 3000, 'Available'),
(@CM_P2, 'Type2', 'AC', 11, 3000, 'Chagring'), (@CM_P2, 'Type2', 'AC', 11, 3000, 'Available'),
(@CM_P3, 'Type2', 'AC', 11, 3000, 'Available'), (@CM_P3, 'Type2', 'AC', 11, 3000, 'Available'),
(@CM_P4, 'Type2', 'AC', 11, 3000, 'Available'), (@CM_P4, 'Type2', 'AC', 11, 3000, 'Available'),
(@CM_P5, 'Type2', 'AC', 11, 3000, 'Chagring'), (@CM_P5, 'Type2', 'AC', 11, 3000, 'Chagring'),
(@CM_P6, 'Type2', 'AC', 11, 3000, 'Available'), (@CM_P6, 'Type2', 'AC', 11, 3000, 'Available'),
(@CM_P7, 'Type2', 'AC', 11, 3000, 'Available'), (@CM_P7, 'Type2', 'AC', 11, 3000, 'Available');
GO

-- ===== Trạm 4: Saigon Centre (6 trụ) =====
DECLARE @SC_P1 UNIQUEIDENTIFIER = NEWID(), @SC_P2 UNIQUEIDENTIFIER = NEWID(), @SC_P3 UNIQUEIDENTIFIER = NEWID(), @SC_P4 UNIQUEIDENTIFIER = NEWID(), @SC_P5 UNIQUEIDENTIFIER = NEWID(), @SC_P6 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@SC_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'DC-01', N'Delta UFC 100kW', 'Active'),
(@SC_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'DC-02', N'Delta UFC 100kW', 'Active'),
(@SC_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-01', N'Schneider EVlink 22kW', 'Active'),
(@SC_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-02', N'Schneider EVlink 22kW', 'Active'),
(@SC_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-03', N'Schneider EVlink 22kW', 'Active'),
(@SC_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-04', N'Schneider EVlink 22kW', 'Maintenance');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@SC_P1, 'CCS2', 'DC', 100, 3850, 'Chagring'), (@SC_P1, 'CCS2', 'DC', 100, 3850, 'Available'),
(@SC_P2, 'CCS2', 'DC', 100, 3850, 'Available'), (@SC_P2, 'CCS2', 'DC', 100, 3850, 'Available'),
(@SC_P3, 'Type2', 'AC', 22, 3210, 'Available'), (@SC_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@SC_P4, 'Type2', 'AC', 22, 3210, 'Chagring'), (@SC_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@SC_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@SC_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@SC_P6, 'Type2', 'AC', 22, 3210, 'Maintenance'), (@SC_P6, 'Type2', 'AC', 22, 3210, 'Maintenance');
GO

-- ===== Trạm 5: AEON Mall Tân Phú (7 trụ) =====
DECLARE @AETP_P1 UNIQUEIDENTIFIER = NEWID(), @AETP_P2 UNIQUEIDENTIFIER = NEWID(), @AETP_P3 UNIQUEIDENTIFIER = NEWID(), @AETP_P4 UNIQUEIDENTIFIER = NEWID(), @AETP_P5 UNIQUEIDENTIFIER = NEWID(), @AETP_P6 UNIQUEIDENTIFIER = NEWID(), @AETP_P7 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@AETP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'DC-01', N'StarCharge Titan 60kW', 'Active'),
(@AETP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'DC-02', N'StarCharge Titan 60kW', 'Active'),
(@AETP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-01', N'Delta AC Max 22kW', 'Active'),
(@AETP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-02', N'Delta AC Max 22kW', 'Active'),
(@AETP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-03', N'Delta AC Max 22kW', 'Active'),
(@AETP_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-04', N'Delta AC Max 22kW', 'Active'),
(@AETP_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-05', N'Delta AC Max 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@AETP_P1, 'CCS2', 'DC', 60, 3450, 'Available'), (@AETP_P1, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@AETP_P2, 'CCS2', 'DC', 60, 3450, 'Available'), (@AETP_P2, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@AETP_P3, 'Type2', 'AC', 22, 3210, 'Chagring'), (@AETP_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@AETP_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@AETP_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@AETP_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@AETP_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@AETP_P6, 'Type2', 'AC', 22, 3210, 'Chagring'), (@AETP_P6, 'Type2', 'AC', 22, 3210, 'Available'),
(@AETP_P7, 'Type2', 'AC', 22, 3210, 'Available'), (@AETP_P7, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 6: Bitexco Financial Tower (5 trụ) =====
DECLARE @BTX_P1 UNIQUEIDENTIFIER = NEWID(), @BTX_P2 UNIQUEIDENTIFIER = NEWID(), @BTX_P3 UNIQUEIDENTIFIER = NEWID(), @BTX_P4 UNIQUEIDENTIFIER = NEWID(), @BTX_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@BTX_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'DC-01', N'Delta UFC 100kW', 'Active'),
(@BTX_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'DC-02', N'Delta UFC 100kW', 'Active'),
(@BTX_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-01', N'Schneider EVlink 22kW', 'Active'),
(@BTX_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-02', N'Schneider EVlink 22kW', 'Active'),
(@BTX_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-03', N'Schneider EVlink 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@BTX_P1, 'CCS2', 'DC', 100, 3900, 'Available'), (@BTX_P1, 'CCS2', 'DC', 100, 3900, 'Available'),
(@BTX_P2, 'CCS2', 'DC', 100, 3900, 'Chagring'), (@BTX_P2, 'CCS2', 'DC', 100, 3900, 'Available'),
(@BTX_P3, 'Type2', 'AC', 22, 3300, 'Available'), (@BTX_P3, 'Type2', 'AC', 22, 3300, 'Available'),
(@BTX_P4, 'Type2', 'AC', 22, 3300, 'Available'), (@BTX_P4, 'Type2', 'AC', 22, 3300, 'Available'),
(@BTX_P5, 'Type2', 'AC', 22, 3300, 'Chagring'), (@BTX_P5, 'Type2', 'AC', 22, 3300, 'Available');
GO

-- ===== Trạm 7: Vincom Đồng Khởi (6 trụ) =====
DECLARE @VCDK_P1 UNIQUEIDENTIFIER = NEWID(), @VCDK_P2 UNIQUEIDENTIFIER = NEWID(), @VCDK_P3 UNIQUEIDENTIFIER = NEWID(), @VCDK_P4 UNIQUEIDENTIFIER = NEWID(), @VCDK_P5 UNIQUEIDENTIFIER = NEWID(), @VCDK_P6 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@VCDK_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'DC-01', N'ABB Terra 54 50kW', 'Active'),
(@VCDK_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-01', N'Schneider EVlink 22kW', 'Active'),
(@VCDK_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-02', N'Schneider EVlink 22kW', 'Active'),
(@VCDK_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-03', N'Schneider EVlink 22kW', 'Active'),
(@VCDK_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-04', N'Schneider EVlink 22kW', 'Active'),
(@VCDK_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-05', N'Schneider EVlink 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@VCDK_P1, 'CCS2', 'DC', 50, 3400, 'Available'), (@VCDK_P1, 'CHAdeMO', 'DC', 50, 3400, 'Available'),
(@VCDK_P2, 'Type2', 'AC', 22, 3300, 'Chagring'), (@VCDK_P2, 'Type2', 'AC', 22, 3300, 'Available'),
(@VCDK_P3, 'Type2', 'AC', 22, 3300, 'Available'), (@VCDK_P3, 'Type2', 'AC', 22, 3300, 'Available'),
(@VCDK_P4, 'Type2', 'AC', 22, 3300, 'Available'), (@VCDK_P4, 'Type2', 'AC', 22, 3300, 'Available'),
(@VCDK_P5, 'Type2', 'AC', 22, 3300, 'Available'), (@VCDK_P5, 'Type2', 'AC', 22, 3300, 'Available'),
(@VCDK_P6, 'Type2', 'AC', 22, 3300, 'Chagring'), (@VCDK_P6, 'Type2', 'AC', 22, 3300, 'Chagring');
GO

-- ===== Trạm 8: SC VivoCity (7 trụ) =====
DECLARE @SCVC_P1 UNIQUEIDENTIFIER = NEWID(), @SCVC_P2 UNIQUEIDENTIFIER = NEWID(), @SCVC_P3 UNIQUEIDENTIFIER = NEWID(), @SCVC_P4 UNIQUEIDENTIFIER = NEWID(), @SCVC_P5 UNIQUEIDENTIFIER = NEWID(), @SCVC_P6 UNIQUEIDENTIFIER = NEWID(), @SCVC_P7 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@SCVC_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'DC-01', N'StarCharge Titan 60kW', 'Active'),
(@SCVC_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'DC-02', N'StarCharge Titan 60kW', 'Active'),
(@SCVC_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-01', N'EVBox Elvi 22kW', 'Active'),
(@SCVC_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-02', N'EVBox Elvi 22kW', 'Active'),
(@SCVC_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-03', N'EVBox Elvi 22kW', 'Active'),
(@SCVC_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-04', N'EVBox Elvi 22kW', 'Active'),
(@SCVC_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-05', N'EVBox Elvi 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@SCVC_P1, 'CCS2', 'DC', 60, 3450, 'Available'), (@SCVC_P1, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@SCVC_P2, 'CCS2', 'DC', 60, 3450, 'Available'), (@SCVC_P2, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@SCVC_P3, 'Type2', 'AC', 22, 3210, 'Chagring'), (@SCVC_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@SCVC_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@SCVC_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@SCVC_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@SCVC_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@SCVC_P6, 'Type2', 'AC', 22, 3210, 'Available'), (@SCVC_P6, 'Type2', 'AC', 22, 3210, 'Available'),
(@SCVC_P7, 'Type2', 'AC', 22, 3210, 'Chagring'), (@SCVC_P7, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 9: Lotte Mart Gò Vấp (5 trụ) =====
DECLARE @LMGV_P1 UNIQUEIDENTIFIER = NEWID(), @LMGV_P2 UNIQUEIDENTIFIER = NEWID(), @LMGV_P3 UNIQUEIDENTIFIER = NEWID(), @LMGV_P4 UNIQUEIDENTIFIER = NEWID(), @LMGV_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@LMGV_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'DC-01', N'ABB Terra 54 50kW', 'Active'),
(@LMGV_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-01', N'Delta AC Max 11kW', 'Active'),
(@LMGV_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-02', N'Delta AC Max 11kW', 'Active'),
(@LMGV_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-03', N'Delta AC Max 11kW', 'Active'),
(@LMGV_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-04', N'Delta AC Max 11kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@LMGV_P1, 'CCS2', 'DC', 50, 3400, 'Available'), (@LMGV_P1, 'CHAdeMO', 'DC', 50, 3400, 'Available'),
(@LMGV_P2, 'Type2', 'AC', 11, 2950, 'Chagring'), (@LMGV_P2, 'Type2', 'AC', 11, 2950, 'Available'),
(@LMGV_P3, 'Type2', 'AC', 11, 2950, 'Available'), (@LMGV_P3, 'Type2', 'AC', 11, 2950, 'Available'),
(@LMGV_P4, 'Type2', 'AC', 11, 2950, 'Available'), (@LMGV_P4, 'Type2', 'AC', 11, 2950, 'Available'),
(@LMGV_P5, 'Type2', 'AC', 11, 2950, 'Available'), (@LMGV_P5, 'Type2', 'AC', 11, 2950, 'Available');
GO

-- ===== Trạm 10: AEON Mall Bình Tân (7 trụ) =====
DECLARE @AEBT_P1 UNIQUEIDENTIFIER = NEWID(), @AEBT_P2 UNIQUEIDENTIFIER = NEWID(), @AEBT_P3 UNIQUEIDENTIFIER = NEWID(), @AEBT_P4 UNIQUEIDENTIFIER = NEWID(), @AEBT_P5 UNIQUEIDENTIFIER = NEWID(), @AEBT_P6 UNIQUEIDENTIFIER = NEWID(), @AEBT_P7 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@AEBT_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'DC-01', N'ABB Terra 54 50kW', 'Active'),
(@AEBT_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'DC-02', N'ABB Terra 54 50kW', 'Active'),
(@AEBT_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-01', N'Delta AC Max 22kW', 'Active'),
(@AEBT_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-02', N'Delta AC Max 22kW', 'Active'),
(@AEBT_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-03', N'Delta AC Max 22kW', 'Active'),
(@AEBT_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-04', N'Delta AC Max 22kW', 'Active'),
(@AEBT_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-05', N'Delta AC Max 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@AEBT_P1, 'CCS2', 'DC', 50, 3400, 'Available'), (@AEBT_P1, 'CHAdeMO', 'DC', 50, 3400, 'Available'),
(@AEBT_P2, 'CCS2', 'DC', 50, 3400, 'Chagring'), (@AEBT_P2, 'CHAdeMO', 'DC', 50, 3400, 'Available'),
(@AEBT_P3, 'Type2', 'AC', 22, 3210, 'Available'), (@AEBT_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@AEBT_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@AEBT_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@AEBT_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@AEBT_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@AEBT_P6, 'Type2', 'AC', 22, 3210, 'Available'), (@AEBT_P6, 'Type2', 'AC', 22, 3210, 'Available'),
(@AEBT_P7, 'Type2', 'AC', 22, 3210, 'Chagring'), (@AEBT_P7, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 11: Nowzone Fashion Mall (5 trụ) =====
DECLARE @NWZ_P1 UNIQUEIDENTIFIER = NEWID(), @NWZ_P2 UNIQUEIDENTIFIER = NEWID(), @NWZ_P3 UNIQUEIDENTIFIER = NEWID(), @NWZ_P4 UNIQUEIDENTIFIER = NEWID(), @NWZ_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@NWZ_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-01', N'Schneider EVlink 7kW', 'Active'),
(@NWZ_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-02', N'Schneider EVlink 7kW', 'Active'),
(@NWZ_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-03', N'Schneider EVlink 7kW', 'Active'),
(@NWZ_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-04', N'Schneider EVlink 7kW', 'Active'),
(@NWZ_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-05', N'Schneider EVlink 7kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@NWZ_P1, 'Type2', 'AC', 7.4, 2800, 'Available'), (@NWZ_P1, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@NWZ_P2, 'Type2', 'AC', 7.4, 2800, 'Available'), (@NWZ_P2, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@NWZ_P3, 'Type2', 'AC', 7.4, 2800, 'Chagring'), (@NWZ_P3, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@NWZ_P4, 'Type2', 'AC', 7.4, 2800, 'Available'), (@NWZ_P4, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@NWZ_P5, 'Type2', 'AC', 7.4, 2800, 'Available'), (@NWZ_P5, 'Type2', 'AC', 7.4, 2800, 'Available');
GO

-- ===== Trạm 12: Parkson Hùng Vương Plaza (5 trụ) =====
DECLARE @PSHV_P1 UNIQUEIDENTIFIER = NEWID(), @PSHV_P2 UNIQUEIDENTIFIER = NEWID(), @PSHV_P3 UNIQUEIDENTIFIER = NEWID(), @PSHV_P4 UNIQUEIDENTIFIER = NEWID(), @PSHV_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@PSHV_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-01', N'Schneider EVlink 7kW', 'Active'),
(@PSHV_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-02', N'Schneider EVlink 7kW', 'Active'),
(@PSHV_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-03', N'Schneider EVlink 7kW', 'Active'),
(@PSHV_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-04', N'Schneider EVlink 7kW', 'Active'),
(@PSHV_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-05', N'Schneider EVlink 7kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@PSHV_P1, 'Type2', 'AC', 7.4, 2800, 'Chagring'), (@PSHV_P1, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@PSHV_P2, 'Type2', 'AC', 7.4, 2800, 'Available'), (@PSHV_P2, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@PSHV_P3, 'Type2', 'AC', 7.4, 2800, 'Available'), (@PSHV_P3, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@PSHV_P4, 'Type2', 'AC', 7.4, 2800, 'Available'), (@PSHV_P4, 'Type2', 'AC', 7.4, 2800, 'Available'),
(@PSHV_P5, 'Type2', 'AC', 7.4, 2800, 'Chagring'), (@PSHV_P5, 'Type2', 'AC', 7.4, 2800, 'Chagring');
GO

-- ===== Trạm 13: Vincom Center Thủ Đức (6 trụ) =====
DECLARE @VCTD_P1 UNIQUEIDENTIFIER = NEWID(), @VCTD_P2 UNIQUEIDENTIFIER = NEWID(), @VCTD_P3 UNIQUEIDENTIFIER = NEWID(), @VCTD_P4 UNIQUEIDENTIFIER = NEWID(), @VCTD_P5 UNIQUEIDENTIFIER = NEWID(), @VCTD_P6 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@VCTD_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'DC-01', N'StarCharge Titan 60kW', 'Active'),
(@VCTD_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'DC-02', N'StarCharge Titan 60kW', 'Maintenance'),
(@VCTD_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-01', N'Delta AC Max 22kW', 'Active'),
(@VCTD_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-02', N'Delta AC Max 22kW', 'Active'),
(@VCTD_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-03', N'Delta AC Max 22kW', 'Active'),
(@VCTD_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-04', N'Delta AC Max 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@VCTD_P1, 'CCS2', 'DC', 60, 3450, 'Available'), (@VCTD_P1, 'CHAdeMO', 'DC', 50, 3450, 'Available'),
(@VCTD_P2, 'CCS2', 'DC', 60, 3450, 'Maintenance'), (@VCTD_P2, 'CHAdeMO', 'DC', 50, 3450, 'Maintenance'),
(@VCTD_P3, 'Type2', 'AC', 22, 3210, 'Available'), (@VCTD_P3, 'Type2', 'AC', 22, 3210, 'Available'),
(@VCTD_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@VCTD_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@VCTD_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@VCTD_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@VCTD_P6, 'Type2', 'AC', 22, 3210, 'Chagring'), (@VCTD_P6, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 14: Gigamall Thủ Đức (7 trụ) =====
DECLARE @GMTD_P1 UNIQUEIDENTIFIER = NEWID(), @GMTD_P2 UNIQUEIDENTIFIER = NEWID(), @GMTD_P3 UNIQUEIDENTIFIER = NEWID(), @GMTD_P4 UNIQUEIDENTIFIER = NEWID(), @GMTD_P5 UNIQUEIDENTIFIER = NEWID(), @GMTD_P6 UNIQUEIDENTIFIER = NEWID(), @GMTD_P7 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@GMTD_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-01', N'Delta UFC 150kW', 'Active'),
(@GMTD_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-02', N'Delta UFC 150kW', 'Active'),
(@GMTD_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-03', N'ABB Terra 54 50kW', 'Active'),
(@GMTD_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-01', N'Delta AC Max 22kW', 'Active'),
(@GMTD_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-02', N'Delta AC Max 22kW', 'Active'),
(@GMTD_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-03', N'Delta AC Max 22kW', 'Active'),
(@GMTD_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-04', N'Delta AC Max 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@GMTD_P1, 'CCS2', 'DC', 150, 3850, 'Available'), (@GMTD_P1, 'CCS2', 'DC', 150, 3850, 'Available'),
(@GMTD_P2, 'CCS2', 'DC', 150, 3850, 'Chagring'), (@GMTD_P2, 'CCS2', 'DC', 150, 3850, 'Available'),
(@GMTD_P3, 'CCS2', 'DC', 50, 3400, 'Available'), (@GMTD_P3, 'CHAdeMO', 'DC', 50, 3400, 'Available'),
(@GMTD_P4, 'Type2', 'AC', 22, 3210, 'Available'), (@GMTD_P4, 'Type2', 'AC', 22, 3210, 'Available'),
(@GMTD_P5, 'Type2', 'AC', 22, 3210, 'Available'), (@GMTD_P5, 'Type2', 'AC', 22, 3210, 'Available'),
(@GMTD_P6, 'Type2', 'AC', 22, 3210, 'Available'), (@GMTD_P6, 'Type2', 'AC', 22, 3210, 'Available'),
(@GMTD_P7, 'Type2', 'AC', 22, 3210, 'Chagring'), (@GMTD_P7, 'Type2', 'AC', 22, 3210, 'Available');
GO

-- ===== Trạm 15: Estella Place (6 trụ) =====
DECLARE @EP_P1 UNIQUEIDENTIFIER = NEWID(), @EP_P2 UNIQUEIDENTIFIER = NEWID(), @EP_P3 UNIQUEIDENTIFIER = NEWID(), @EP_P4 UNIQUEIDENTIFIER = NEWID(), @EP_P5 UNIQUEIDENTIFIER = NEWID(), @EP_P6 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, PoleModel, Status) VALUES
(@EP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-01', N'EVBox Elvi 22kW', 'Active'),
(@EP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-02', N'EVBox Elvi 22kW', 'Active'),
(@EP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-03', N'EVBox Elvi 22kW', 'Active'),
(@EP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-04', N'EVBox Elvi 22kW', 'Active'),
(@EP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-05', N'EVBox Elvi 22kW', 'Active'),
(@EP_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-06', N'EVBox Elvi 22kW', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Status) VALUES
(@EP_P1, 'Type2', 'AC', 22, 3300, 'Available'), (@EP_P1, 'Type2', 'AC', 22, 3300, 'Available'),
(@EP_P2, 'Type2', 'AC', 22, 3300, 'Chagring'), (@EP_P2, 'Type2', 'AC', 22, 3300, 'Available'),
(@EP_P3, 'Type2', 'AC', 22, 3300, 'Available'), (@EP_P3, 'Type2', 'AC', 22, 3300, 'Available'),
(@EP_P4, 'Type2', 'AC', 22, 3300, 'Available'), (@EP_P4, 'Type2', 'AC', 22, 3300, 'Available'),
(@EP_P5, 'Type2', 'AC', 22, 3300, 'Chagring'), (@EP_P5, 'Type2', 'AC', 22, 3300, 'Chagring'),
(@EP_P6, 'Type2', 'AC', 22, 3300, 'Available'), (@EP_P6, 'Type2', 'AC', 22, 3300, 'Available');
GO

-- ============================================
-- INDEXES FOR EV CHARGING SYSTEM DATABASE
-- ============================================

-- ============================================
-- 1. USERS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Users_Email ON Users(Email);
CREATE INDEX IX_Users_CompanyId ON Users(CompanyId) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_Users_Role ON Users(Role);
CREATE INDEX IX_Users_Status ON Users(Status);
CREATE INDEX IX_Users_GoogleId ON Users(GoogleId) WHERE GoogleId IS NOT NULL;
CREATE INDEX IX_Users_CCCD ON Users(CCCD) WHERE CCCD IS NOT NULL;

-- ============================================
-- 2. COMPANIES TABLE INDEXES
-- ============================================
CREATE INDEX IX_Companies_TaxCode ON Companies(TaxCode) WHERE TaxCode IS NOT NULL;
CREATE INDEX IX_Companies_Status ON Companies(Status);

-- ============================================
-- 3. SUBSCRIPTIONS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Subscriptions_UserId ON Subscriptions(UserId) WHERE UserId IS NOT NULL;
CREATE INDEX IX_Subscriptions_CompanyId ON Subscriptions(CompanyId) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_Subscriptions_Status ON Subscriptions(Status);
CREATE INDEX IX_Subscriptions_PlanType ON Subscriptions(PlanType);
CREATE INDEX IX_Subscriptions_EndDate ON Subscriptions(EndDate) WHERE EndDate IS NOT NULL;
CREATE INDEX IX_Subscriptions_FreeKWhResetDate ON Subscriptions(FreeKWhResetDate);

-- Composite index cho query active subscriptions của user/company
CREATE INDEX IX_Subscriptions_UserId_Status ON Subscriptions(UserId, Status) WHERE UserId IS NOT NULL;
CREATE INDEX IX_Subscriptions_CompanyId_Status ON Subscriptions(CompanyId, Status) WHERE CompanyId IS NOT NULL;

-- ============================================
-- 4. CHARGING STATIONS TABLE INDEXES
-- ============================================
CREATE INDEX IX_ChargingStations_Status ON ChargingStations(Status);
-- Index cho tìm kiếm theo vị trí địa lý
CREATE INDEX IX_ChargingStations_Location ON ChargingStations(Latitude, Longitude);

-- ============================================
-- 5. CHARGING POLES TABLE INDEXES
-- ============================================
CREATE INDEX IX_ChargingPoles_StationId ON ChargingPoles(StationId);
CREATE INDEX IX_ChargingPoles_Status ON ChargingPoles(Status);
CREATE INDEX IX_ChargingPoles_StationId_Status ON ChargingPoles(StationId, Status);

-- ============================================
-- 6. CONNECTORS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Connectors_PoleId ON Connectors(PoleId);
CREATE INDEX IX_Connectors_Status ON Connectors(Status);
CREATE INDEX IX_Connectors_ChargingType ON Connectors(ChargingType);
CREATE INDEX IX_Connectors_ChargingLevel ON Connectors(ChargingLevel);

-- Composite indexes cho query phổ biến
CREATE INDEX IX_Connectors_PoleId_Status ON Connectors(PoleId, Status);
CREATE INDEX IX_Connectors_Status_ChargingType ON Connectors(Status, ChargingType);

-- ============================================
-- 7. BOOKINGS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Bookings_UserId ON Bookings(UserId);
CREATE INDEX IX_Bookings_CompanyId ON Bookings(CompanyId) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_Bookings_ConnectorId ON Bookings(ConnectorId);
CREATE INDEX IX_Bookings_Status ON Bookings(Status);
CREATE INDEX IX_Bookings_StartTime ON Bookings(StartTime);
CREATE INDEX IX_Bookings_EndTime ON Bookings(EndTime);

-- Composite indexes cho check conflict và query bookings
CREATE INDEX IX_Bookings_ConnectorId_StartTime_EndTime ON Bookings(ConnectorId, StartTime, EndTime);
CREATE INDEX IX_Bookings_UserId_Status_StartTime ON Bookings(UserId, Status, StartTime);

-- ============================================
-- 8. STAFF TABLE INDEXES
-- ============================================
CREATE INDEX IX_Staff_UserId ON Staff(UserId);
CREATE INDEX IX_Staff_StationId ON Staff(StationId) WHERE StationId IS NOT NULL;
CREATE INDEX IX_Staff_Status ON Staff(Status);
CREATE INDEX IX_Staff_StationId_Status ON Staff(StationId, Status) WHERE StationId IS NOT NULL;

-- ============================================
-- 9. VEHICLES TABLE INDEXES
-- ============================================
CREATE INDEX IX_Vehicles_UserId ON Vehicles(UserId) WHERE UserId IS NOT NULL;
CREATE INDEX IX_Vehicles_CompanyId ON Vehicles(CompanyId) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_Vehicles_LicensePlate ON Vehicles(LicensePlate);
CREATE INDEX IX_Vehicles_IsDefault ON Vehicles(IsDefault) WHERE IsDefault = 1;

-- Composite indexes
CREATE INDEX IX_Vehicles_UserId_IsDefault ON Vehicles(UserId, IsDefault) WHERE UserId IS NOT NULL;

-- ============================================
-- 10. CHARGING SESSIONS TABLE INDEXES
-- ============================================
CREATE INDEX IX_ChargingSessions_UserId ON ChargingSessions(UserId);
CREATE INDEX IX_ChargingSessions_CompanyId ON ChargingSessions(CompanyId) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_ChargingSessions_VehicleId ON ChargingSessions(VehicleId) WHERE VehicleId IS NOT NULL;
CREATE INDEX IX_ChargingSessions_ConnectorId ON ChargingSessions(ConnectorId);
CREATE INDEX IX_ChargingSessions_SubscriptionId ON ChargingSessions(SubscriptionId) WHERE SubscriptionId IS NOT NULL;
CREATE INDEX IX_ChargingSessions_Status ON ChargingSessions(Status);
CREATE INDEX IX_ChargingSessions_StartTime ON ChargingSessions(StartTime);
CREATE INDEX IX_ChargingSessions_UserInvoiceId ON ChargingSessions(UserInvoiceId) WHERE UserInvoiceId IS NOT NULL;
CREATE INDEX IX_ChargingSessions_CompanyInvoiceId ON ChargingSessions(CompanyInvoiceId) WHERE CompanyInvoiceId IS NOT NULL;

-- Composite indexes cho report và analytics
CREATE INDEX IX_ChargingSessions_UserId_StartTime ON ChargingSessions(UserId, StartTime);
CREATE INDEX IX_ChargingSessions_CompanyId_StartTime ON ChargingSessions(CompanyId, StartTime) WHERE CompanyId IS NOT NULL;
CREATE INDEX IX_ChargingSessions_Status_StartTime ON ChargingSessions(Status, StartTime);
CREATE INDEX IX_ChargingSessions_ConnectorId_Status ON ChargingSessions(ConnectorId, Status);

-- ============================================
-- 11. USER INVOICES TABLE INDEXES
-- ============================================
CREATE INDEX IX_UserInvoices_UserId ON UserInvoices(UserId);
CREATE INDEX IX_UserInvoices_InvoiceNumber ON UserInvoices(InvoiceNumber);
CREATE INDEX IX_UserInvoices_Status ON UserInvoices(Status);
CREATE INDEX IX_UserInvoices_IssueDate ON UserInvoices(IssueDate);
CREATE INDEX IX_UserInvoices_DueDate ON UserInvoices(DueDate) WHERE DueDate IS NOT NULL;
CREATE INDEX IX_UserInvoices_BillingPeriod ON UserInvoices(BillingPeriodStartDate, BillingPeriodEndDate);

-- Composite indexes
CREATE INDEX IX_UserInvoices_UserId_Status ON UserInvoices(UserId, Status);
CREATE INDEX IX_UserInvoices_UserId_IssueDate ON UserInvoices(UserId, IssueDate);

-- ============================================
-- 12. COMPANY INVOICES TABLE INDEXES
-- ============================================
CREATE INDEX IX_CompanyInvoices_CompanyId ON CompanyInvoices(CompanyId);
CREATE INDEX IX_CompanyInvoices_InvoiceNumber ON CompanyInvoices(InvoiceNumber);
CREATE INDEX IX_CompanyInvoices_Status ON CompanyInvoices(Status);
CREATE INDEX IX_CompanyInvoices_IssueDate ON CompanyInvoices(IssueDate);
CREATE INDEX IX_CompanyInvoices_DueDate ON CompanyInvoices(DueDate) WHERE DueDate IS NOT NULL;
CREATE INDEX IX_CompanyInvoices_BillingPeriod ON CompanyInvoices(BillingPeriodStartDate, BillingPeriodEndDate);

-- Composite indexes
CREATE INDEX IX_CompanyInvoices_CompanyId_Status ON CompanyInvoices(CompanyId, Status);
CREATE INDEX IX_CompanyInvoices_CompanyId_IssueDate ON CompanyInvoices(CompanyId, IssueDate);

-- ============================================
-- 13. TRANSACTIONS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Transactions_UserId ON Transactions(UserId);
CREATE INDEX IX_Transactions_SessionId ON Transactions(SessionId) WHERE SessionId IS NOT NULL;
CREATE INDEX IX_Transactions_CompanyInvoiceId ON Transactions(CompanyInvoiceId) WHERE CompanyInvoiceId IS NOT NULL;
CREATE INDEX IX_Transactions_TransactionType ON Transactions(TransactionType);
CREATE INDEX IX_Transactions_Status ON Transactions(Status);
CREATE INDEX IX_Transactions_CreatedAt ON Transactions(CreatedAt);
CREATE INDEX IX_Transactions_ProcessedByStaffId ON Transactions(ProcessedByStaffId) WHERE ProcessedByStaffId IS NOT NULL;

-- Composite indexes
CREATE INDEX IX_Transactions_UserId_CreatedAt ON Transactions(UserId, CreatedAt);
CREATE INDEX IX_Transactions_UserId_TransactionType ON Transactions(UserId, TransactionType);
CREATE INDEX IX_Transactions_Status_CreatedAt ON Transactions(Status, CreatedAt);

-- ============================================
-- 14. INCIDENTS TABLE INDEXES
-- ============================================
CREATE INDEX IX_Incidents_ConnectorId ON Incidents(ConnectorId);
CREATE INDEX IX_Incidents_PoleId ON Incidents(PoleId);
CREATE INDEX IX_Incidents_IncidentType ON Incidents(IncidentType);
CREATE INDEX IX_Incidents_Status ON Incidents(Status);
CREATE INDEX IX_Incidents_Severity ON Incidents(Severity);
CREATE INDEX IX_Incidents_AssignedToUserId ON Incidents(AssignedToUserId) WHERE AssignedToUserId IS NOT NULL;
CREATE INDEX IX_Incidents_ReportedByStaffId ON Incidents(ReportedByStaffId);
CREATE INDEX IX_Incidents_CreatedAt ON Incidents(CreatedAt);

-- Composite indexes
CREATE INDEX IX_Incidents_Status_Severity ON Incidents(Status, Severity);
CREATE INDEX IX_Incidents_ConnectorId_Status ON Incidents(ConnectorId, Status);
CREATE INDEX IX_Incidents_AssignedToUserId_Status ON Incidents(AssignedToUserId, Status) WHERE AssignedToUserId IS NOT NULL;


ALTER TABLE ChargingSessions
ADD CONSTRAINT FK_ChargingSessions_Bookings
FOREIGN KEY (BookingId) REFERENCES Bookings(BookingId)
ON DELETE SET NULL;

-- 3. Create index for performance
	CREATE INDEX IX_ChargingSessions_BookingId 
	ON ChargingSessions(BookingId);
-- ============================================
-- NOTES
-- ============================================
-- 1. Filtered indexes (WHERE clause) được sử dụng để tối ưu cho nullable columns
-- 2. Composite indexes được tạo dựa trên các query patterns phổ biến
-- 3. Indexes cho location search có thể cần spatial index nếu sử dụng GEOGRAPHY type
-- 4. Cân nhắc thêm columnstore index cho bảng ChargingSessions nếu có nhiều analytics queries
-- 5. Monitor index usage và điều chỉnh theo actual query patterns trong production


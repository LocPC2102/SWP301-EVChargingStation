CREATE DATABASE EVPower_19;
GO

USE EVPower_19;
GO

-- 1.
CREATE TABLE Users (
    UserId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    FullName NVARCHAR(255) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    PhoneNumber VARCHAR(20)  NULL,
    PasswordHash VARCHAR(255) NULL,
    Role VARCHAR(50) NOT NULL DEFAULT 'DRIVER', -- ADMIN, DRIVER, STAFF
    Status VARCHAR(50) NOT NULL DEFAULT 'Pending', -- Active, Pending, InActive, Rejected

    -- Driver Profile fields
    TotalKWhConsumed DECIMAL(12,3) NOT NULL DEFAULT 0, -- Tổng KWH đã tiêu thụ
    LifetimeSpending DECIMAL(15,2) NOT NULL DEFAULT 0, -- Số tiền đã tiêu
    
    -- Wallet Balance
    WalletBalance DECIMAL(15,2) NOT NULL DEFAULT 0, -- Số dư ví

    -- Social Account
    GoogleId VARCHAR(255) NULL,
    AvatarUrl NVARCHAR(500) NULL,

	CCCD VARCHAR(20) NULL,
    CccdFront VARBINARY(MAX) NULL,
    CccdBack VARBINARY(MAX) NULL,

    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
);

-- 2. (MỚI) Bảng định nghĩa các gói cước
CREATE TABLE SubscriptionPlans (
    PlanId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    PlanName NVARCHAR(100) NOT NULL,    -- 'Standard', 'Premium', 'Business Plus'
    MonthlyFee DECIMAL(15,2) NOT NULL,  -- 27, 67, 137 (Giả sử $ = VND cho ví dụ này)
    MonthlyFreeKWH DECIMAL(12,3) NOT NULL DEFAULT 0, -- 100, 300, 800
    PriceDiscountPercent DECIMAL(5,2) NOT NULL DEFAULT 0, -- % giảm giá (nếu có)
    
    -- Các lợi ích khác từ file HTML
    Features NVARCHAR(MAX) NULL, -- 'Access to AC stations', 'Access to AC + DC', 'Full access'
    Description NVARCHAR(500) NULL,   
    IsActive BIT NOT NULL DEFAULT 1, -- Cho phép bạn "ẩn" các gói cước cũ
	CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- 3. (MỚI) Bảng lưu các gói cước mà User đã đăng ký
CREATE TABLE UserSubscriptions (
    UserSubscriptionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NOT NULL,        -- Người dùng nào đăng ký
    PlanId UNIQUEIDENTIFIER NOT NULL,        -- Gói cước nào họ đăng ký
    
    -- Trạng thái đăng ký
    StartDate DATE NOT NULL,
    EndDate DATE NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active', -- Active, Cancelled, Expired
    
    -- Theo dõi sử dụng của riêng user này
    UsedFreeKWH DECIMAL(12,3) NOT NULL DEFAULT 0,
    FreeKWhResetDate DATE NOT NULL,
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE,
    FOREIGN KEY (PlanId) REFERENCES SubscriptionPlans(PlanId)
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
        
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
);

-- 5.
CREATE TABLE Staff (
    StaffId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    -- Mỗi staff tương ứng với 1 user có Role = 'STAFF'
    UserId UNIQUEIDENTIFIER NOT NULL,
    StationId UNIQUEIDENTIFIER NULL, -- Làm việc tại trạm nào

    -- Thông tin nhân sự cơ bản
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

-- 6.
CREATE TABLE ChargingPoles (
    PoleId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    StationId UNIQUEIDENTIFIER NOT NULL,
    PoleName NVARCHAR(100) NOT NULL,         -- "Pole 1", "Pole 2"
    Status VARCHAR(50) NOT NULL DEFAULT 'Active',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (StationId) REFERENCES ChargingStations(StationId) ON DELETE CASCADE
);

-- 7.
CREATE TABLE Connectors (
	ConnectorId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    PoleId  UNIQUEIDENTIFIER NOT NULL,
    
    -- Connector Type info
    ChargingType VARCHAR(50) NOT NULL, -- CCS1, CCS2, CHAdeMO, Type1, Type2.
	ChargingLevel VARCHAR(20) NOT NULL,          -- 'AC' hoặc 'DC'
	MaxPowerKW DECIMAL(10,2) NOT NULL,           -- ví dụ: 22, 50, 150
    BasePricePerKWH DECIMAL(10,2) NOT NULL, -- Giá cơ sở (VND/kWh)
    TypeDescription NVARCHAR(255) NULL,
       
    Position VARCHAR(50) NULL, -- vị trí trên trụ sạc (trái phải trên dưới,...)
    Status VARCHAR(50) NOT NULL DEFAULT 'Available', -- Available, Charging, Unavailable, Maintenance, Booking
	
    FOREIGN KEY (PoleId) REFERENCES ChargingPoles(PoleId) ON DELETE CASCADE
);

-- 8.  
CREATE TABLE Bookings (
    BookingId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NOT NULL,
	ConnectorId UNIQUEIDENTIFIER NOT NULL,
    StartTime DATETIME NOT NULL,
    EndTime DATETIME NOT NULL,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active', -- Booked, Cancelled, Expired, Completed
    BookingFee DECIMAL(15,2) NOT NULL DEFAULT 0, -- Phí đặt chỗ (VND)

	CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
	FOREIGN KEY (ConnectorId) REFERENCES Connectors(ConnectorId),
);

-- 9.
CREATE TABLE Vehicles (
    VehicleId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NULL,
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
    
	FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE
);

-- 10. (ĐÃ CẬP NHẬT)
CREATE TABLE ChargingSessions (
    SessionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    UserId UNIQUEIDENTIFIER NOT NULL,
    VehicleId UNIQUEIDENTIFIER NULL,
    ConnectorId UNIQUEIDENTIFIER NOT NULL,
    
	BookingId UNIQUEIDENTIFIER NULL,

    BasePricePerKWH DECIMAL(10,2) NOT NULL,      -- Giá gốc
    AppliedPricePerKWH DECIMAL(10,2) NOT NULL,   -- Giá sau khi áp discount/subscription
    
	-- === CỘT ĐƯỢC THAY THẾ ===
	UserSubscriptionId UNIQUEIDENTIFIER NULL,    -- Gói cước CỤ THỂ của user được áp dụng
    
    StartTime DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    EndTime DATETIME NULL,
    EnergyDeliveredKWH DECIMAL(8,3) NOT NULL DEFAULT 0,
    TotalCost DECIMAL(10,2) NOT NULL DEFAULT 0,
    Status VARCHAR(50) NOT NULL DEFAULT 'Active', -- Active, Completed
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
	FOREIGN KEY (UserId) REFERENCES Users(UserId),
	FOREIGN KEY (VehicleId) REFERENCES Vehicles(VehicleId),
	FOREIGN KEY (ConnectorId) REFERENCES Connectors(ConnectorId),
	
	-- === KHÓA NGOẠI MỚI ===
	FOREIGN KEY (UserSubscriptionId) REFERENCES UserSubscriptions(UserSubscriptionId)
);

-- 11.
CREATE TABLE UserInvoices (
    UserInvoiceId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    InvoiceNumber VARCHAR(50) UNIQUE NOT NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,

	SessionId UNIQUEIDENTIFIER,
    Amount DECIMAL(15,2) NOT NULL,                            -- Tổng tiền hóa đơn
	Status VARCHAR(50) NOT NULL DEFAULT 'Pending',			  -- Paid, Pending, Failed, Cancelled

    IssueDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,	  -- Ngày phát hành hóa đơn

    PaidAt DATETIME NULL,								      -- Thời điểm thanh toán
	PaymentMethod VARCHAR(50) NULL,							  -- Hình thức thanh toán (Wallet, Bank, Momo,...)
	Content NVARCHAR(500) NULL,							      -- Nội dung chuyển khoản
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE,
	FOREIGN KEY (SessionId) REFERENCES ChargingSessions(SessionId)

);

-- 12. 
CREATE TABLE Transactions (
    TransactionId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),

    -- Liên kết hóa đơn
    UserInvoiceId UNIQUEIDENTIFIER NULL,
    
    -- Liên kết trực tiếp User (để WALLET_TOPUP / REFUND / WITHDRAW cũng biết user)
    UserId UNIQUEIDENTIFIER NULL,
    
    TransactionType VARCHAR(50) NOT NULL, -- Charge Payment, Wallet Topup 
    Amount DECIMAL(15,2) NOT NULL,
    
    -- Payment info as JSON: {"method": "wallet", "provider": "momo", "providerTransactionId": "xxx"}
    PaymentDetails NVARCHAR(MAX) NOT NULL,
    
    -- Wallet balance after transaction (for wallet transactions)
	WalletBalanceBefore DECIMAL(15,2) NULL,
    WalletBalanceAfter DECIMAL(15,2) NULL,
    
    Status VARCHAR(50) NOT NULL DEFAULT 'Pending', -- Completed, Pending, Failed, Cancelled
    
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (UserInvoiceId) REFERENCES UserInvoices(UserInvoiceId),
    FOREIGN KEY (UserId) REFERENCES Users(UserId) ON DELETE CASCADE
);

-- 13. 
CREATE TABLE Incidents (
    IncidentId UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
	StationId UNIQUEIDENTIFIER NOT NULL,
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
    FOREIGN KEY (ReportedByStaffId) REFERENCES Staff(StaffId),
    FOREIGN KEY (AssignedToUserId) REFERENCES Staff(StaffId)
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
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@LM81_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'DC-01', 'Active'),
(@LM81_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'DC-02', 'Active'),
(@LM81_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-01', 'Active'),
(@LM81_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-02', 'Active'),
(@LM81_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'DC-03', 'Active'),
(@LM81_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc VinFast Landmark 81'), N'AC-03', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@LM81_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@LM81_P1, 'CCS2', 'DC', 350, 3850, 'Right', 'Available'),
(@LM81_P2, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@LM81_P2, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@LM81_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@LM81_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@LM81_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@LM81_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@LM81_P5, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@LM81_P5, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@LM81_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@LM81_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 2: Diamond Plaza (5 trụ) =====
DECLARE @DP_P1 UNIQUEIDENTIFIER = NEWID(), @DP_P2 UNIQUEIDENTIFIER = NEWID(), @DP_P3 UNIQUEIDENTIFIER = NEWID(), @DP_P4 UNIQUEIDENTIFIER = NEWID(), @DP_P5 UNIQUEIDENTIFIER = NEWID();
INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@DP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'DC-01', 'Active'),
(@DP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'DC-02', 'Active'),
(@DP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-01', 'Active'),
(@DP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-02', 'Active'),
(@DP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Diamond Plaza'), N'AC-03', 'Active');
INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@DP_P1, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@DP_P1, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@DP_P2, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@DP_P2, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@DP_P3, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@DP_P3, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@DP_P4, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@DP_P4, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@DP_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@DP_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 3: Crescent Mall (7 trụ) =====
DECLARE @CM_P1 UNIQUEIDENTIFIER = NEWID(), @CM_P2 UNIQUEIDENTIFIER = NEWID(), @CM_P3 UNIQUEIDENTIFIER = NEWID(), @CM_P4 UNIQUEIDENTIFIER = NEWID(), @CM_P5 UNIQUEIDENTIFIER = NEWID(), @CM_P6 UNIQUEIDENTIFIER = NEWID(), @CM_P7 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@CM_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'DC-01', 'Active'),
(@CM_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'DC-02', 'Active'),
(@CM_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-01', 'Active'),
(@CM_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-02', 'Active'),
(@CM_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'DC-03', 'Active'),
(@CM_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-03', 'Active'),
(@CM_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Crescent Mall'), N'AC-04', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@CM_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@CM_P1, 'CCS1', 'DC', 350, 3850, 'Right', 'Available'),
(@CM_P2, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@CM_P2, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@CM_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@CM_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@CM_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@CM_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@CM_P5, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@CM_P5, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@CM_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@CM_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@CM_P7, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@CM_P7, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 4: Saigon Centre (6 trụ) =====
DECLARE @SC_P1 UNIQUEIDENTIFIER = NEWID(), @SC_P2 UNIQUEIDENTIFIER = NEWID(), @SC_P3 UNIQUEIDENTIFIER = NEWID(), @SC_P4 UNIQUEIDENTIFIER = NEWID(), @SC_P5 UNIQUEIDENTIFIER = NEWID(), @SC_P6 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@SC_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'DC-01', 'Active'),
(@SC_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'DC-02', 'Active'),
(@SC_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-01', 'Active'),
(@SC_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-02', 'Active'),
(@SC_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'DC-03', 'Active'),
(@SC_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Saigon Centre'), N'AC-03', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@SC_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@SC_P1, 'CCS1', 'DC', 350, 3850, 'Right', 'Available'),
(@SC_P2, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@SC_P2, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@SC_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@SC_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@SC_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@SC_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@SC_P5, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@SC_P5, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@SC_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@SC_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 5: AEON Mall Tân Phú (7 trụ) =====
DECLARE @AETP_P1 UNIQUEIDENTIFIER = NEWID(), @AETP_P2 UNIQUEIDENTIFIER = NEWID(), @AETP_P3 UNIQUEIDENTIFIER = NEWID(), @AETP_P4 UNIQUEIDENTIFIER = NEWID(), @AETP_P5 UNIQUEIDENTIFIER = NEWID(), @AETP_P6 UNIQUEIDENTIFIER = NEWID(), @AETP_P7 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@AETP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'DC-01', 'Active'),
(@AETP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'DC-02', 'Active'),
(@AETP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-01', 'Active'),
(@AETP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-02', 'Active'),
(@AETP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-03', 'Active'),
(@AETP_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-04', 'Active'),
(@AETP_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Tân Phú'), N'AC-05', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@AETP_P1, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@AETP_P1, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@AETP_P2, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@AETP_P2, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@AETP_P3, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AETP_P3, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AETP_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AETP_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AETP_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AETP_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AETP_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AETP_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AETP_P7, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AETP_P7, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 6: Bitexco Financial Tower (5 trụ) =====
DECLARE @BTX_P1 UNIQUEIDENTIFIER = NEWID(), @BTX_P2 UNIQUEIDENTIFIER = NEWID(), @BTX_P3 UNIQUEIDENTIFIER = NEWID(), @BTX_P4 UNIQUEIDENTIFIER = NEWID(), @BTX_P5 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@BTX_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'DC-01', 'Active'),
(@BTX_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'DC-02', 'Active'),
(@BTX_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-01', 'Active'),
(@BTX_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-02', 'Active'),
(@BTX_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Bitexco Financial Tower'), N'AC-03', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@BTX_P1, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@BTX_P1, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@BTX_P2, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@BTX_P2, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@BTX_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@BTX_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@BTX_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@BTX_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@BTX_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@BTX_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO


-- ===== Trạm 7: Vincom Đồng Khởi (6 trụ) =====
DECLARE @VCDK_P1 UNIQUEIDENTIFIER = NEWID(), @VCDK_P2 UNIQUEIDENTIFIER = NEWID(), @VCDK_P3 UNIQUEIDENTIFIER = NEWID(), @VCDK_P4 UNIQUEIDENTIFIER = NEWID(), @VCDK_P5 UNIQUEIDENTIFIER = NEWID(), @VCDK_P6 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@VCDK_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'DC-01', 'Active'),
(@VCDK_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-01', 'Active'),
(@VCDK_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-02', 'Active'),
(@VCDK_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-03', 'Active'),
(@VCDK_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-04', 'Active'),
(@VCDK_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Đồng Khởi'), N'AC-05', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@VCDK_P1, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@VCDK_P1, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@VCDK_P2, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@VCDK_P2, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@VCDK_P3, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@VCDK_P3, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@VCDK_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@VCDK_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@VCDK_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@VCDK_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@VCDK_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@VCDK_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO

-- ===== Trạm 8: SC VivoCity (7 trụ) =====
DECLARE @SCVC_P1 UNIQUEIDENTIFIER = NEWID(), @SCVC_P2 UNIQUEIDENTIFIER = NEWID(), @SCVC_P3 UNIQUEIDENTIFIER = NEWID(), @SCVC_P4 UNIQUEIDENTIFIER = NEWID(), @SCVC_P5 UNIQUEIDENTIFIER = NEWID(), @SCVC_P6 UNIQUEIDENTIFIER = NEWID(), @SCVC_P7 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@SCVC_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'DC-01', 'Active'),
(@SCVC_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'DC-02', 'Active'),
(@SCVC_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-01', 'Active'),
(@SCVC_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-02', 'Active'),
(@SCVC_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-03', 'Active'),
(@SCVC_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'DC-03', 'Active'),
(@SCVC_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc SC VivoCity'), N'AC-04', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@SCVC_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@SCVC_P1, 'CCS1', 'DC', 350, 3850, 'Right', 'Available'),
(@SCVC_P2, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@SCVC_P2, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@SCVC_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@SCVC_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@SCVC_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@SCVC_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@SCVC_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@SCVC_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@SCVC_P6, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@SCVC_P6, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@SCVC_P7, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@SCVC_P7, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO


-- ===== Trạm 9: Lotte Mart Gò Vấp (5 trụ) =====
DECLARE @LMGV_P1 UNIQUEIDENTIFIER = NEWID(), @LMGV_P2 UNIQUEIDENTIFIER = NEWID(), @LMGV_P3 UNIQUEIDENTIFIER = NEWID(), @LMGV_P4 UNIQUEIDENTIFIER = NEWID(), @LMGV_P5 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@LMGV_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'DC-01', 'Active'),
(@LMGV_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-01', 'Active'),
(@LMGV_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-02', 'Active'),
(@LMGV_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'AC-03', 'Active'),
(@LMGV_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Lotte Mart Gò Vấp'), N'DC-02', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@LMGV_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@LMGV_P1, 'CCS1', 'DC', 350, 3850, 'Right', 'Available'),
(@LMGV_P2, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@LMGV_P2, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@LMGV_P3, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@LMGV_P3, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@LMGV_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@LMGV_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@LMGV_P5, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@LMGV_P5, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available');
GO

-- ===== Trạm 10: AEON Mall Bình Tân (7 trụ) =====
DECLARE @AEBT_P1 UNIQUEIDENTIFIER = NEWID(), @AEBT_P2 UNIQUEIDENTIFIER = NEWID(), @AEBT_P3 UNIQUEIDENTIFIER = NEWID(), @AEBT_P4 UNIQUEIDENTIFIER = NEWID(), @AEBT_P5 UNIQUEIDENTIFIER = NEWID(), @AEBT_P6 UNIQUEIDENTIFIER = NEWID(), @AEBT_P7 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@AEBT_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'DC-01', 'Active'),
(@AEBT_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'DC-02', 'Active'),
(@AEBT_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-01', 'Active'),
(@AEBT_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-02', 'Active'),
(@AEBT_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-03', 'Active'),
(@AEBT_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-04', 'Active'),
(@AEBT_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc AEON Mall Bình Tân'), N'AC-05', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@AEBT_P1, 'CCS2', 'DC', 500, 4200, 'Left', 'Available'), (@AEBT_P1, 'CCS2', 'DC', 500, 4200, 'Right', 'Available'),
(@AEBT_P2, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@AEBT_P2, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@AEBT_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@AEBT_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@AEBT_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AEBT_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AEBT_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AEBT_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AEBT_P6, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AEBT_P6, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@AEBT_P7, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@AEBT_P7, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO


-- ===== Trạm 11: Nowzone Fashion Mall (5 trụ) =====
DECLARE @NWZ_P1 UNIQUEIDENTIFIER = NEWID(), @NWZ_P2 UNIQUEIDENTIFIER = NEWID(), @NWZ_P3 UNIQUEIDENTIFIER = NEWID(), @NWZ_P4 UNIQUEIDENTIFIER = NEWID(), @NWZ_P5 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@NWZ_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'DC-01', 'Active'),
(@NWZ_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'DC-02', 'Active'),
(@NWZ_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-01', 'Active'),
(@NWZ_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-02', 'Active'),
(@NWZ_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Nowzone Fashion Mall'), N'AC-03', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@NWZ_P1, 'CCS1', 'DC', 350, 3850, 'Left', 'Available'), (@NWZ_P1, 'CCS1', 'DC', 350, 3850, 'Right', 'Available'),
(@NWZ_P2, 'CHAdeMO', 'DC', 100, 3600, 'Left', 'Available'), (@NWZ_P2, 'CHAdeMO', 'DC', 100, 3600, 'Right', 'Available'),
(@NWZ_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@NWZ_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@NWZ_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@NWZ_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@NWZ_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@NWZ_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO


-- ===== Trạm 12: Parkson Hùng Vương Plaza (5 trụ) =====
DECLARE @PSHV_P1 UNIQUEIDENTIFIER = NEWID(), @PSHV_P2 UNIQUEIDENTIFIER = NEWID(), @PSHV_P3 UNIQUEIDENTIFIER = NEWID(), @PSHV_P4 UNIQUEIDENTIFIER = NEWID(), @PSHV_P5 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@PSHV_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'DC-01', 'Active'),
(@PSHV_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'DC-02', 'Active'),
(@PSHV_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-01', 'Active'),
(@PSHV_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-02', 'Active'),
(@PSHV_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Parkson Hùng Vương Plaza'), N'AC-03', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@PSHV_P1, 'CCS1', 'DC', 50, 3400, 'Left', 'Available'), (@PSHV_P1, 'CCS1', 'DC', 50, 3400, 'Right', 'Available'),
(@PSHV_P2, 'CHAdeMO', 'DC', 50, 3400, 'Left', 'Available'), (@PSHV_P2, 'CHAdeMO', 'DC', 50, 3400, 'Right', 'Available'),
(@PSHV_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@PSHV_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@PSHV_P4, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@PSHV_P4, 'Type2', 'AC', 22, 3200, 'Right', 'Available'),
(@PSHV_P5, 'Type2', 'AC', 22, 3200, 'Left', 'Available'), (@PSHV_P5, 'Type2', 'AC', 22, 3200, 'Right', 'Available');
GO


-- ===== Trạm 13: Vincom Center Thủ Đức (6 trụ) =====
DECLARE @VCTD_P1 UNIQUEIDENTIFIER = NEWID(), @VCTD_P2 UNIQUEIDENTIFIER = NEWID(), @VCTD_P3 UNIQUEIDENTIFIER = NEWID(), @VCTD_P4 UNIQUEIDENTIFIER = NEWID(), @VCTD_P5 UNIQUEIDENTIFIER = NEWID(), @VCTD_P6 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@VCTD_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'DC-01', 'Active'),
(@VCTD_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'DC-02', 'Active'),
(@VCTD_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-01', 'Active'),
(@VCTD_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-02', 'Active'),
(@VCTD_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-03', 'Active'),
(@VCTD_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Vincom Center Thủ Đức'), N'AC-04', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@VCTD_P1, 'CCS2', 'DC', 60, 3450, 'Left', 'Available'), (@VCTD_P1, 'CCS2', 'DC', 60, 3450, 'Right', 'Available'),
(@VCTD_P2, 'CHAdeMO', 'DC', 50, 3450, 'Left', 'Available'), (@VCTD_P2, 'CHAdeMO', 'DC', 50, 3450, 'Right', 'Available'),
(@VCTD_P3, 'Type1', 'AC', 19, 3000, 'Left', 'Available'), (@VCTD_P3, 'Type1', 'AC', 19, 3000, 'Right', 'Available'),
(@VCTD_P4, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@VCTD_P4, 'Type2', 'AC', 22, 3210, 'Right', 'Available'),
(@VCTD_P5, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@VCTD_P5, 'Type2', 'AC', 22, 3210, 'Right', 'Available'),
(@VCTD_P6, 'Type2', 'AC', 22, 3210, 'Left', 'Chagring'), (@VCTD_P6, 'Type2', 'AC', 22, 3210, 'Right', 'Available');
GO


-- ===== Trạm 14: Gigamall Thủ Đức (7 trụ) =====
DECLARE @GMTD_P1 UNIQUEIDENTIFIER = NEWID(), @GMTD_P2 UNIQUEIDENTIFIER = NEWID(), @GMTD_P3 UNIQUEIDENTIFIER = NEWID(), @GMTD_P4 UNIQUEIDENTIFIER = NEWID(), @GMTD_P5 UNIQUEIDENTIFIER = NEWID(), @GMTD_P6 UNIQUEIDENTIFIER = NEWID(), @GMTD_P7 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@GMTD_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-01', 'Active'),
(@GMTD_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-02', 'Active'),
(@GMTD_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'DC-03', 'Active'),
(@GMTD_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-01', 'Active'),
(@GMTD_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-02', 'Active'),
(@GMTD_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-03', 'Active'),
(@GMTD_P7, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Gigamall Thủ Đức'), N'AC-04', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@GMTD_P1, 'CCS2', 'DC', 150, 3850, 'Left', 'Available'), (@GMTD_P1, 'CHAdeMO', 'DC', 150, 3850, 'Right', 'Available'),
(@GMTD_P2, 'CCS2', 'DC', 150, 3850, 'Left', 'Available'), (@GMTD_P2, 'CHAdeMO', 'DC', 150, 3850, 'Right', 'Available'),
(@GMTD_P3, 'CCS1', 'DC', 50, 3400, 'Left', 'Available'), (@GMTD_P3, 'CCS2', 'DC', 50, 3400, 'Right', 'Available'),
(@GMTD_P4, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@GMTD_P4, 'Type1', 'AC', 22, 3210, 'Right', 'Available'),
(@GMTD_P5, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@GMTD_P5, 'Type2', 'AC', 22, 3210, 'Right', 'Available'),
(@GMTD_P6, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@GMTD_P6, 'Type1', 'AC', 22, 3210, 'Right', 'Available'),
(@GMTD_P7, 'Type2', 'AC', 22, 3210, 'Left', 'Available'), (@GMTD_P7, 'Type2', 'AC', 22, 3210, 'Right', 'Available');
GO

-- ===== Trạm 15: Estella Place (6 trụ) =====
DECLARE @EP_P1 UNIQUEIDENTIFIER = NEWID(), @EP_P2 UNIQUEIDENTIFIER = NEWID(), @EP_P3 UNIQUEIDENTIFIER = NEWID(), @EP_P4 UNIQUEIDENTIFIER = NEWID(), @EP_P5 UNIQUEIDENTIFIER = NEWID(), @EP_P6 UNIQUEIDENTIFIER = NEWID();

INSERT INTO ChargingPoles (PoleId, StationId, PoleName, Status) VALUES
(@EP_P1, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-01', 'Active'),
(@EP_P2, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-02', 'Active'),
(@EP_P3, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-03', 'Active'),
(@EP_P4, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-04', 'Active'),
(@EP_P5, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-05', 'Active'),
(@EP_P6, (SELECT StationId FROM ChargingStations WHERE StationName = N'Trạm sạc Estella Place'), N'AC-06', 'Active');

INSERT INTO Connectors (PoleId, ChargingType, ChargingLevel, MaxPowerKW, BasePricePerKWH, Position, Status) VALUES
(@EP_P1, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P1, 'Type1', 'AC', 22, 3300, 'Right', 'Available'),
(@EP_P2, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P2, 'Type2', 'AC', 22, 3300, 'Right', 'Available'),
(@EP_P3, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P3, 'Type1', 'AC', 22, 3300, 'Right', 'Available'),
(@EP_P4, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P4, 'Type2', 'AC', 22, 3300, 'Right', 'Available'),
(@EP_P5, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P5, 'Type1', 'AC', 22, 3300, 'Right', 'Available'),
(@EP_P6, 'Type2', 'AC', 22, 3300, 'Left', 'Available'), (@EP_P6, 'Type2', 'AC', 22, 3300, 'Right', 'Available');
GO


-- 1. Users
CREATE UNIQUE INDEX idx_users_email ON Users(Email);
CREATE INDEX idx_users_role_status ON Users(Role, Status);

-- 2. SubscriptionPlans (MỚI)
CREATE UNIQUE INDEX idx_plans_planname ON SubscriptionPlans(PlanName);

-- 3. UserSubscriptions (MỚI)
CREATE INDEX idx_usersubscriptions_userid ON UserSubscriptions(UserId);
CREATE INDEX idx_usersubscriptions_planid ON UserSubscriptions(PlanId);
CREATE INDEX idx_usersubscriptions_status ON UserSubscriptions(Status);
CREATE INDEX idx_usersubscriptions_start_end ON UserSubscriptions(StartDate, EndDate);

-- 4. ChargingStations
CREATE INDEX idx_stations_status ON ChargingStations(Status);
CREATE INDEX idx_stations_latlong ON ChargingStations(Latitude, Longitude);

-- 5. Staff
CREATE INDEX idx_staff_userid ON Staff(UserId);
CREATE INDEX idx_staff_stationid ON Staff(StationId);
CREATE INDEX idx_staff_status ON Staff(Status);

-- 6. ChargingPoles
CREATE INDEX idx_poles_stationid ON ChargingPoles(StationId);
CREATE INDEX idx_poles_status ON ChargingPoles(Status);

-- 7. Connectors
CREATE INDEX idx_connectors_poleid ON Connectors(PoleId);
CREATE INDEX idx_connectors_status ON Connectors(Status);
CREATE INDEX idx_connectors_charginglevel ON Connectors(ChargingLevel);
CREATE INDEX idx_connectors_chargingtype ON Connectors(ChargingType);

-- 8. Bookings
CREATE INDEX idx_bookings_userid ON Bookings(UserId);
CREATE INDEX idx_bookings_connectorid ON Bookings(ConnectorId);
CREATE INDEX idx_bookings_start_end ON Bookings(StartTime, EndTime);
CREATE INDEX idx_bookings_status ON Bookings(Status);

-- 9. Vehicles
CREATE INDEX idx_vehicles_userid ON Vehicles(UserId);
CREATE INDEX idx_vehicles_license ON Vehicles(LicensePlate);

-- 10. ChargingSessions (CẬP NHẬT)
CREATE INDEX idx_sessions_userid ON ChargingSessions(UserId);
CREATE INDEX idx_sessions_vehicleid ON ChargingSessions(VehicleId);
CREATE INDEX idx_sessions_connectorid ON ChargingSessions(ConnectorId);
CREATE INDEX idx_sessions_status ON ChargingSessions(Status);
CREATE INDEX idx_sessions_starttime_endtime ON ChargingSessions(StartTime, EndTime);
CREATE INDEX idx_sessions_usersubscriptionid ON ChargingSessions(UserSubscriptionId); -- Index mới

-- 11. UserInvoices
CREATE INDEX idx_invoices_userid ON UserInvoices(UserId);
CREATE INDEX idx_invoices_sessionid ON UserInvoices(SessionId);
CREATE INDEX idx_invoices_status ON UserInvoices(Status);
CREATE INDEX idx_invoices_issuedate ON UserInvoices(IssueDate);

-- 12. Transactions
CREATE INDEX idx_transactions_userid ON Transactions(UserId);
CREATE INDEX idx_transactions_invoiceid ON Transactions(UserInvoiceId);
CREATE INDEX idx_transactions_status ON Transactions(Status);
CREATE INDEX idx_transactions_type ON Transactions(TransactionType);

-- 13. Incidents
CREATE INDEX idx_incidents_stationid ON Incidents(StationId);
CREATE INDEX idx_incidents_connectorid ON Incidents(ConnectorId);
CREATE INDEX idx_incidents_poleid ON Incidents(PoleId);
CREATE INDEX idx_incidents_status ON Incidents(Status);
CREATE INDEX idx_incidents_severity ON Incidents(Severity);
CREATE INDEX idx_incidents_type ON Incidents(IncidentType);
GO

-- Thêm cột BookingLimit vào bảng Users
ALTER TABLE Users
ADD DailyBookingLimit INT NOT NULL DEFAULT 2;

-- Thêm index để tối ưu query
CREATE INDEX idx_bookings_userid_created ON Bookings(UserId, CreatedAt);

-- Insert subscription plans with all required columns
INSERT INTO SubscriptionPlans (PlanName, MonthlyFee, MonthlyFreeKWH, PriceDiscountPercent, Description, Features, IsActive)
VALUES 
(
    N'Free Plan', 
    0.00, 
    10.00,  
    0.00,
    N'Individuals',
    N'Free 10 kWh included|Good service experience|Monthly updates',
    1
),
(
    N'Standard', 
    200000.00, 
    100.00, 
    15.00,
    N'Suitable for family',
    N'100 kWh include|50% discount on booking fees|Good service experience|Monthly updates',
    1
),
(
    N'Premium', 
    400000.00, 
    250.00, 
    25.00,
    N'Suitable for drivers',
    N'250 kWh included|Free booking fee|Good service experience|Monthly updates',
    1
);
GO



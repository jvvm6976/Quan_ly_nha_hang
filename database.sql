-- Database: quanlynhahang
-- Hệ thống quản lý nhà hàng RestMan
-- Thiết kế theo file thietke.pdf

CREATE DATABASE IF NOT EXISTS quanlynhahang CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quanlynhahang;

-- Bảng tblMember - Thông tin chung cho tất cả thành viên
CREATE TABLE IF NOT EXISTS tblMember (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    username VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    birthDate DATE,
    address VARCHAR(500),
    email VARCHAR(255),
    phone VARCHAR(20),
    role VARCHAR(50) NOT NULL,  -- CUSTOMER, SELLER, MANAGER, INVENTORY_STAFF, SUPPLIER
    note TEXT
);

-- Bảng tblStaff - Nhân viên (kế thừa từ Member)
CREATE TABLE IF NOT EXISTS tblStaff (
    tblMemberId INT PRIMARY KEY,
    position VARCHAR(100),
    FOREIGN KEY (tblMemberId) REFERENCES tblMember(id) ON DELETE CASCADE
);

-- Bảng tblManager - Quản lý (kế thừa từ Staff)
CREATE TABLE IF NOT EXISTS tblManager (
    tblMemberId INT PRIMARY KEY,
    FOREIGN KEY (tblMemberId) REFERENCES tblStaff(tblMemberId) ON DELETE CASCADE
);

-- Bảng tblSeller - Nhân viên bán hàng (kế thừa từ Staff)
CREATE TABLE IF NOT EXISTS tblSeller (
    tblMemberId INT PRIMARY KEY,
    FOREIGN KEY (tblMemberId) REFERENCES tblStaff(tblMemberId) ON DELETE CASCADE
);

-- Bảng tblInventoryStaff - Nhân viên kho (kế thừa từ Staff)
CREATE TABLE IF NOT EXISTS tblInventoryStaff (
    tblMemberId INT PRIMARY KEY,
    FOREIGN KEY (tblMemberId) REFERENCES tblStaff(tblMemberId) ON DELETE CASCADE
);

-- Bảng tblCustomer - Khách hàng (kế thừa từ Member)
CREATE TABLE IF NOT EXISTS tblCustomer (
    tblMemberId INT PRIMARY KEY,
    FOREIGN KEY (tblMemberId) REFERENCES tblMember(id) ON DELETE CASCADE
);

-- Bảng tblSupplier - Nhà cung cấp (kế thừa từ Member)
CREATE TABLE IF NOT EXISTS tblSupplier (
    tblMemberId INT PRIMARY KEY,
    FOREIGN KEY (tblMemberId) REFERENCES tblMember(id) ON DELETE CASCADE
);

-- Bảng tblTable - Bàn ăn
CREATE TABLE IF NOT EXISTS tblTable (
    id INT PRIMARY KEY AUTO_INCREMENT,
    seatCount INT NOT NULL,
    status VARCHAR(50) NOT NULL  -- AVAILABLE, OCCUPIED, RESERVED
);

-- Bảng tblFood - Món ăn
CREATE TABLE IF NOT EXISTS tblFood (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    price FLOAT NOT NULL,
    description TEXT,
    image VARCHAR(500)
);

-- Bảng tblIngredient - Nguyên liệu
CREATE TABLE IF NOT EXISTS tblIngredient (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    unit VARCHAR(50) NOT NULL
);

-- Bảng tblCombo - Combo món ăn
CREATE TABLE IF NOT EXISTS tblCombo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    comboPrice FLOAT NOT NULL
);

-- Bảng tblMembershipCard - Thẻ thành viên
CREATE TABLE IF NOT EXISTS tblMembershipCard (
    id INT PRIMARY KEY AUTO_INCREMENT,
    points INT DEFAULT 0,
    tier VARCHAR(50),
    tblCustomerId INT UNIQUE NOT NULL,
    FOREIGN KEY (tblCustomerId) REFERENCES tblCustomer(tblMemberId) ON DELETE CASCADE
);

-- Bảng tblTableReservation - Đặt bàn
CREATE TABLE IF NOT EXISTS tblTableReservation (
    id INT PRIMARY KEY AUTO_INCREMENT,
    partySize INT NOT NULL,
    reservationTime TIMESTAMP NOT NULL,
    status VARCHAR(50) NOT NULL,
    tblCustomerId INT NOT NULL,
    tblTableId INT NOT NULL,
    FOREIGN KEY (tblCustomerId) REFERENCES tblCustomer(tblMemberId) ON DELETE CASCADE,
    FOREIGN KEY (tblTableId) REFERENCES tblTable(id) ON DELETE CASCADE
);

-- Bảng tblFoodOrder - Đơn gọi món
CREATE TABLE IF NOT EXISTS tblFoodOrder (
    id INT PRIMARY KEY AUTO_INCREMENT,
    orderTime TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    tblCustomerId INT NOT NULL,
    tblTableReservationId INT,
    FOREIGN KEY (tblCustomerId) REFERENCES tblCustomer(tblMemberId) ON DELETE CASCADE,
    FOREIGN KEY (tblTableReservationId) REFERENCES tblTableReservation(id) ON DELETE SET NULL
);

-- Bảng tblBill - Hóa đơn
CREATE TABLE IF NOT EXISTS tblBill (
    id VARCHAR(50) PRIMARY KEY,
    totalPrice FLOAT NOT NULL,
    paymentTime TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note TEXT,
    tblSellerId INT NOT NULL,
    tblFoodOrderId INT UNIQUE NOT NULL,
    tblCustomerId INT NOT NULL,
    FOREIGN KEY (tblSellerId) REFERENCES tblSeller(tblMemberId) ON DELETE RESTRICT,
    FOREIGN KEY (tblFoodOrderId) REFERENCES tblFoodOrder(id) ON DELETE CASCADE,
    FOREIGN KEY (tblCustomerId) REFERENCES tblCustomer(tblMemberId) ON DELETE CASCADE
);

-- Bảng tblImportOrder - Đơn nhập hàng
CREATE TABLE IF NOT EXISTS tblImportOrder (
    id INT PRIMARY KEY AUTO_INCREMENT,
    importTime TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note TEXT,
    tblSupplierId INT NOT NULL,
    tblInventoryStaffId INT NOT NULL,
    FOREIGN KEY (tblSupplierId) REFERENCES tblSupplier(tblMemberId) ON DELETE RESTRICT,
    FOREIGN KEY (tblInventoryStaffId) REFERENCES tblInventoryStaff(tblMemberId) ON DELETE RESTRICT
);

-- Bảng tblFoodCombo - Món ăn trong combo
CREATE TABLE IF NOT EXISTS tblFoodCombo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT NOT NULL,
    tblFoodId INT NOT NULL,
    tblComboId INT NOT NULL,
    FOREIGN KEY (tblFoodId) REFERENCES tblFood(id) ON DELETE CASCADE,
    FOREIGN KEY (tblComboId) REFERENCES tblCombo(id) ON DELETE CASCADE
);

-- Bảng tblFoodOrderDetail - Chi tiết món ăn trong đơn gọi món
CREATE TABLE IF NOT EXISTS tblFoodOrderDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT NOT NULL,
    unitPrice FLOAT NOT NULL,
    note TEXT,
    tblFoodId INT NOT NULL,
    tblFoodOrderId INT NOT NULL,
    FOREIGN KEY (tblFoodId) REFERENCES tblFood(id) ON DELETE RESTRICT,
    FOREIGN KEY (tblFoodOrderId) REFERENCES tblFoodOrder(id) ON DELETE CASCADE
);

-- Bảng tblComboOrderDetail - Chi tiết combo trong đơn gọi món
CREATE TABLE IF NOT EXISTS tblComboOrderDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT NOT NULL,
    unitPrice FLOAT NOT NULL,
    note TEXT,
    tblComboId INT NOT NULL,
    tblFoodOrderId INT NOT NULL,
    FOREIGN KEY (tblComboId) REFERENCES tblCombo(id) ON DELETE RESTRICT,
    FOREIGN KEY (tblFoodOrderId) REFERENCES tblFoodOrder(id) ON DELETE CASCADE
);

-- Bảng tblImportOrderDetail - Chi tiết nguyên liệu trong đơn nhập hàng
CREATE TABLE IF NOT EXISTS tblImportOrderDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT NOT NULL,
    unitPrice FLOAT NOT NULL,
    note TEXT,
    tblIngredientId INT NOT NULL,
    tblImportOrderId INT NOT NULL,
    FOREIGN KEY (tblIngredientId) REFERENCES tblIngredient(id) ON DELETE RESTRICT,
    FOREIGN KEY (tblImportOrderId) REFERENCES tblImportOrder(id) ON DELETE CASCADE
);

-- ========================================
-- DỮ LIỆU MẪU PHONG PHÚ ĐỂ TEST MODULE 1 VÀ MODULE 2
-- ========================================

-- ========================================
-- PHẦN 1: THÀNH VIÊN (30 Khách hàng + 7 Nhân viên)
-- ========================================

-- Thêm 30 khách hàng
INSERT INTO tblMember (name, username, password, birthDate, address, email, phone, role, note) VALUES
('Nguyễn Văn An', 'nguyenvanan', 'password123', '1990-05-15', '123 Hoàng Quốc Việt, Cầu Giấy, Hà Nội', 'nguyenvanan@email.com', '0901234567', 'CUSTOMER', NULL),
('Trần Thị Bình', 'tranthibinh', 'password123', '1985-08-20', '456 Lê Văn Việt, Quận 9, TP.HCM', 'tranthibinh@email.com', '0912345678', 'CUSTOMER', NULL),
('Lê Văn Cường', 'levancuong', 'password123', '1995-03-10', '789 Nguyễn Văn Linh, Hải Châu, Đà Nẵng', 'levancuong@email.com', '0923456789', 'CUSTOMER', NULL),
('Phạm Thị Dung', 'phamthidung', 'password123', '1992-12-25', '321 Trần Phú, Hải An, Hải Phòng', 'phamthidung@email.com', '0934567890', 'CUSTOMER', NULL),
('Hoàng Văn Em', 'hoangvanem', 'password123', '1988-07-30', '654 Lý Thường Kiệt, Thanh Xuân, Hà Nội', 'hoangvanem@email.com', '0945678901', 'CUSTOMER', NULL),
('Vũ Thị Phương', 'vuthiphuong', 'password123', '1993-11-18', '147 Hai Bà Trưng, Quận 1, TP.HCM', 'vuthiphuong@email.com', '0956789012', 'CUSTOMER', NULL),
('Đỗ Văn Giang', 'dovangiang', 'password123', '1991-04-22', '258 Trường Chinh, Đống Đa, Hà Nội', 'dovangiang@email.com', '0967890123', 'CUSTOMER', NULL),
('Bùi Thị Hương', 'buithihuong', 'password123', '1987-09-14', '369 Nguyễn Huệ, Quận 1, TP.HCM', 'buithihuong@email.com', '0978901234', 'CUSTOMER', NULL),
('Ngô Văn Hùng', 'ngovanhung', 'password123', '1994-06-08', '741 Lê Lợi, Hải Châu, Đà Nẵng', 'ngovanhung@email.com', '0989012345', 'CUSTOMER', NULL),
('Đinh Thị Kim', 'dinhthikim', 'password123', '1990-01-29', '852 Quang Trung, Hà Đông, Hà Nội', 'dinhthikim@email.com', '0990123456', 'CUSTOMER', NULL),
('Trương Văn Long', 'truongvanlong', 'password123', '1989-10-17', '963 Điện Biên Phủ, Quận 3, TP.HCM', 'truongvanlong@email.com', '0901987654', 'CUSTOMER', NULL),
('Phan Thị Mai', 'phanthimai', 'password123', '1996-05-23', '159 Xô Viết Nghệ Tĩnh, Hải Châu, Đà Nẵng', 'phanthimai@email.com', '0912876543', 'CUSTOMER', NULL),
('Võ Văn Nam', 'vovannam', 'password123', '1986-08-11', '357 Nguyễn Trãi, Thanh Xuân, Hà Nội', 'vovannam@email.com', '0923765432', 'CUSTOMER', NULL),
('Lý Thị Oanh', 'lythioanh', 'password123', '1992-02-28', '486 Pasteur, Quận 3, TP.HCM', 'lythioanh@email.com', '0934654321', 'CUSTOMER', NULL),
('Dương Văn Phúc', 'duongvanphuc', 'password123', '1991-07-05', '753 Lạch Tray, Ngô Quyền, Hải Phòng', 'duongvanphuc@email.com', '0945543210', 'CUSTOMER', NULL),
('Mai Thị Quỳnh', 'maithiquynh', 'password123', '1993-12-19', '864 Hoàng Diệu, Hải Châu, Đà Nẵng', 'maithiquynh@email.com', '0956432109', 'CUSTOMER', NULL),
('Tạ Văn Sơn', 'tavanson', 'password123', '1988-03-26', '975 Giải Phóng, Hoàng Mai, Hà Nội', 'tavanson@email.com', '0967321098', 'CUSTOMER', NULL),
('Hồ Thị Tuyết', 'hothituyet', 'password123', '1995-09-09', '147 Cách Mạng Tháng 8, Quận 10, TP.HCM', 'hothituyet@email.com', '0978210987', 'CUSTOMER', NULL),
('Chu Văn Tuấn', 'chuvantuan', 'password123', '1990-11-30', '258 Võ Văn Kiệt, Cẩm Lệ, Đà Nẵng', 'chuvantuan@email.com', '0989109876', 'CUSTOMER', NULL),
('Lưu Thị Uyên', 'luuthiuyen', 'password123', '1987-04-15', '369 Láng Hạ, Đống Đa, Hà Nội', 'luuthiuyen@email.com', '0990098765', 'CUSTOMER', NULL),
('Cao Văn Vinh', 'caovanvinh', 'password123', '1994-08-03', '741 Võ Thị Sáu, Quận 3, TP.HCM', 'caovanvinh@email.com', '0901876543', 'CUSTOMER', NULL),
('Đặng Thị Xuân', 'dangthixuan', 'password123', '1992-01-21', '852 Trần Hưng Đạo, Hải Châu, Đà Nẵng', 'dangthixuan@email.com', '0912765432', 'CUSTOMER', NULL),
('Tô Văn Yên', 'tovanyen', 'password123', '1989-06-07', '963 Nguyễn Chí Thanh, Đống Đa, Hà Nội', 'tovanyen@email.com', '0923654321', 'CUSTOMER', NULL),
('Hà Thị Ánh', 'hathianh', 'password123', '1996-10-12', '159 Lê Duẩn, Quận 1, TP.HCM', 'hathianh@email.com', '0934543210', 'CUSTOMER', NULL),
('Trịnh Văn Bảo', 'trinhvanbao', 'password123', '1991-03-18', '357 Hùng Vương, Hồng Bàng, Hải Phòng', 'trinhvanbao@email.com', '0945432109', 'CUSTOMER', NULL),
('Đoàn Thị Chinh', 'doanthichinh', 'password123', '1993-07-24', '486 Phan Đình Phùng, Hải Châu, Đà Nẵng', 'doanthichinh@email.com', '0956321098', 'CUSTOMER', NULL),
('Lâm Văn Đức', 'lamvanduc', 'password123', '1988-12-06', '753 Kim Mã, Ba Đình, Hà Nội', 'lamvanduc@email.com', '0967210987', 'CUSTOMER', NULL),
('Ứng Thị Nga', 'ungthinga', 'password123', '1995-02-14', '864 Nam Kỳ Khởi Nghĩa, Quận 3, TP.HCM', 'ungthinga@email.com', '0978109876', 'CUSTOMER', NULL),
('Kiều Văn Hải', 'kieuvanha', 'password123', '1990-08-27', '975 Lê Thánh Tông, Hải Châu, Đà Nẵng', 'kieuvanha@email.com', '0989098765', 'CUSTOMER', NULL),
('Từ Thị Linh', 'tuthilinh', 'password123', '1987-11-09', '147 Tây Sơn, Đống Đa, Hà Nội', 'tuthilinh@email.com', '0990987654', 'CUSTOMER', NULL);

-- Thêm 7 nhân viên bán hàng
INSERT INTO tblMember (name, username, password, birthDate, address, email, phone, role, note) VALUES
('Phạm Văn Dũng', 'phamvandung', 'password123', '1992-03-15', '100 Láng Hạ, Đống Đa, Hà Nội', 'phamvandung@restaurant.com', '0901111111', 'SELLER', 'Ca sáng'),
('Hoàng Thị Lan', 'hoangthilan', 'password123', '1990-07-22', '200 Giải Phóng, Hai Bà Trưng, Hà Nội', 'hoangthilan@restaurant.com', '0902222222', 'SELLER', 'Ca chiều'),
('Nguyễn Văn Minh', 'nguyenvanminh', 'password123', '1993-11-08', '300 Trường Chinh, Thanh Xuân, Hà Nội', 'nguyenvanminh@restaurant.com', '0903333333', 'SELLER', 'Ca tối'),
('Trần Thị Hoa', 'tranthihoa', 'password123', '1991-05-30', '400 Nguyễn Trãi, Thanh Xuân, Hà Nội', 'tranthihoa@restaurant.com', '0904444444', 'SELLER', 'Ca sáng'),
('Lê Văn Tuấn', 'levantuan', 'password123', '1989-09-17', '500 Hoàng Quốc Việt, Cầu Giấy, Hà Nội', 'levantuan@restaurant.com', '0905555555', 'SELLER', 'Ca chiều'),
('Vũ Thị Mai', 'vuthimai', 'password123', '1994-02-25', '600 Láng, Đống Đa, Hà Nội', 'vuthimai@restaurant.com', '0906666666', 'SELLER', 'Ca tối'),
('Đỗ Văn Nam', 'dovannam', 'password123', '1992-12-11', '700 Kim Mã, Ba Đình, Hà Nội', 'dovannam@restaurant.com', '0907777777', 'SELLER', 'Ca sáng, chiều');

-- Thêm vào tblCustomer (30 khách hàng - ID từ 1-30)
INSERT INTO tblCustomer (tblMemberId) VALUES
(1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20),
(21), (22), (23), (24), (25), (26), (27), (28), (29), (30);

-- Thêm vào tblStaff (7 nhân viên - ID từ 31-37)
-- Lưu ý: Phải insert vào tblStaff trước vì tblSeller kế thừa từ tblStaff
INSERT INTO tblStaff (tblMemberId, position) VALUES
(31, 'Nhân viên bán hàng'),
(32, 'Nhân viên bán hàng'),
(33, 'Nhân viên bán hàng'),
(34, 'Nhân viên bán hàng'),
(35, 'Nhân viên bán hàng'),
(36, 'Nhân viên bán hàng'),
(37, 'Nhân viên bán hàng');

-- Thêm vào tblSeller (7 nhân viên - ID từ 31-37)
-- Lưu ý: tblSeller PHẢI reference tblStaff.tblMemberId, không phải tblMember.id
INSERT INTO tblSeller (tblMemberId) VALUES
(31),
(32),
(33),
(34),
(35),
(36),
(37);

-- ========================================
-- PHẦN 2: MÓN ĂN (20 món đa dạng)
-- ========================================

INSERT INTO tblFood (name, price, description, image) VALUES
-- Món bún (4 món)
('Bún chả Hà Nội', 50000, 'Bún chả Hà Nội truyền thống với thịt nướng thơm ngon, nước chấm đậm đà', 'buncha_cham.jpg'),
('Bún bò Huế', 50000, 'Bún bò Huế cay nồng đặc trưng miền Trung', 'bun_bo_hue.jpg'),
('Bún riêu cua', 45000, 'Bún riêu cua đồng với cua đồng tươi ngon', 'bun_rieu.jpg'),
('Bún thịt nướng', 48000, 'Bún thịt nướng với thịt nướng thơm phức', 'bun_thit_nuong.jpg'),

-- Món phở (3 món)
('Phở bò tái', 50000, 'Phở bò tái Hà Nội với thịt bò tươi ngon', 'pho_bo.jpg'),
('Phở gà', 45000, 'Phở gà với thịt gà ta thơm ngon', 'pho_ga.jpg'),
('Phở tái nạm', 52000, 'Phở tái nạm với đủ loại thịt bò', 'pho_tai_nam.jpg'),

-- Món cơm (5 món)
('Cơm tấm sườn', 45000, 'Cơm tấm sườn nướng thơm ngon', 'com_tam.jpg'),
('Cơm gà xối mọi', 50000, 'Cơm gà xối mọi Hội An', 'com_ga.jpg'),
('Cơm chiên dương châu', 45000, 'Cơm chiên dương châu với tôm, xúc xích', 'com_chien.jpg'),
('Cơm sườn nướng', 48000, 'Cơm sườn nướng mật ong', 'com_suon.jpg'),
('Cơm bò lúc lắc', 60000, 'Cơm bò lúc lắc cao cấp', 'com_bo_luc_lac.jpg'),

-- Món mì/miến (4 món)
('Mì Quảng', 50000, 'Mì Quảng Đà Nẵng đặc sản', 'mi_quang.jpg'),
('Hủ tiếu Nam Vang', 48000, 'Hủ tiếu Nam Vang đậm đà', 'hu_tieu.jpg'),
('Cao lầu Hội An', 52000, 'Cao lầu Hội An đặc sản', 'cao_lau.jpg'),
('Bánh canh cua', 50000, 'Bánh canh cua ngon tuyệt', 'banh_canh.jpg'),

-- Món bánh/ăn vặt (4 món)
('Bánh xèo', 35000, 'Bánh xèo miền Trung giòn tan', 'banh_xeo.jpg'),
('Gỏi cuốn', 25000, 'Gỏi cuốn tươi mát', 'goi_cuon.jpg'),
('Nem rán', 30000, 'Nem rán giòn ngon', 'nem_ran.jpg'),
('Chả giò', 35000, 'Chả giò rế miền Nam', 'cha_gio.jpg');

-- ========================================
-- PHẦN 3: ĐƠN GỌI MÓN VÀ HÓA ĐƠN (150 đơn phân bố 2023-2024)
-- ========================================

-- Dữ liệu 2023 (50 đơn)
-- Lưu ý: tblTableReservationId để NULL vì đây là đơn mang đi (không đặt bàn)
INSERT INTO tblFoodOrder (orderTime, status, tblCustomerId, tblTableReservationId) VALUES
-- Tháng 1/2023
('2023-01-05 11:30:00', 'COMPLETED', 1, NULL), ('2023-01-08 12:15:00', 'COMPLETED', 2, NULL),
('2023-01-12 18:30:00', 'COMPLETED', 3, NULL), ('2023-01-15 19:00:00', 'COMPLETED', 4, NULL),
('2023-01-20 13:45:00', 'COMPLETED', 5, NULL), ('2023-01-25 20:15:00', 'COMPLETED', 1, NULL),
-- Tháng 2/2023
('2023-02-03 12:00:00', 'COMPLETED', 6, NULL), ('2023-02-07 18:45:00', 'COMPLETED', 7, NULL),
('2023-02-14 19:30:00', 'COMPLETED', 8, NULL), ('2023-02-18 13:00:00', 'COMPLETED', 9, NULL),
('2023-02-22 20:00:00', 'COMPLETED', 10, NULL), ('2023-02-28 12:30:00', 'COMPLETED', 2, NULL),
-- Tháng 3/2023
('2023-03-05 11:45:00', 'COMPLETED', 11, NULL), ('2023-03-10 19:15:00', 'COMPLETED', 12, NULL),
('2023-03-15 13:30:00', 'COMPLETED', 13, NULL), ('2023-03-20 18:00:00', 'COMPLETED', 14, NULL),
('2023-03-25 20:30:00', 'COMPLETED', 15, NULL), ('2023-03-30 12:00:00', 'COMPLETED', 3, NULL),
-- Tháng 4/2023
('2023-04-02 11:30:00', 'COMPLETED', 16, NULL), ('2023-04-08 18:45:00', 'COMPLETED', 17, NULL),
('2023-04-12 19:00:00', 'COMPLETED', 18, NULL), ('2023-04-18 13:15:00', 'COMPLETED', 19, NULL),
('2023-04-22 20:00:00', 'COMPLETED', 20, NULL), ('2023-04-28 12:30:00', 'COMPLETED', 1, NULL),
-- Tháng 5/2023
('2023-05-05 11:45:00', 'COMPLETED', 21, NULL), ('2023-05-10 18:30:00', 'COMPLETED', 22, NULL),
('2023-05-15 19:15:00', 'COMPLETED', 23, NULL), ('2023-05-20 13:00:00', 'COMPLETED', 24, NULL),
('2023-05-25 20:30:00', 'COMPLETED', 25, NULL), ('2023-05-30 12:15:00', 'COMPLETED', 2, NULL),
-- Tháng 6/2023
('2023-06-03 11:30:00', 'COMPLETED', 26, NULL), ('2023-06-08 18:45:00', 'COMPLETED', 27, NULL),
('2023-06-12 19:00:00', 'COMPLETED', 28, NULL), ('2023-06-18 13:30:00', 'COMPLETED', 29, NULL),
('2023-06-22 20:15:00', 'COMPLETED', 30, NULL), ('2023-06-28 12:00:00', 'COMPLETED', 1, NULL),
-- Tháng 7/2023
('2023-07-05 11:45:00', 'COMPLETED', 5, NULL), ('2023-07-10 19:00:00', 'COMPLETED', 10, NULL),
('2023-07-15 13:15:00', 'COMPLETED', 15, NULL), ('2023-07-20 18:30:00', 'COMPLETED', 20, NULL),
('2023-07-25 20:00:00', 'COMPLETED', 25, NULL), ('2023-07-30 12:30:00', 'COMPLETED', 3, NULL),
-- Tháng 8/2023
('2023-08-05 11:30:00', 'COMPLETED', 4, NULL), ('2023-08-10 18:45:00', 'COMPLETED', 8, NULL),
('2023-08-15 19:15:00', 'COMPLETED', 12, NULL), ('2023-08-20 13:00:00', 'COMPLETED', 16, NULL),
('2023-08-25 20:30:00', 'COMPLETED', 20, NULL), ('2023-08-30 12:15:00', 'COMPLETED', 1, NULL);

-- Dữ liệu 2024 (100 đơn - nhiều hơn để test thống kê)
INSERT INTO tblFoodOrder (orderTime, status, tblCustomerId, tblTableReservationId) VALUES
-- Tháng 1/2024 (15 đơn)
('2024-01-05 11:30:00', 'COMPLETED', 1, NULL), ('2024-01-05 18:45:00', 'COMPLETED', 2, NULL),
('2024-01-08 12:15:00', 'COMPLETED', 3, NULL), ('2024-01-08 19:00:00', 'COMPLETED', 4, NULL),
('2024-01-12 13:30:00', 'COMPLETED', 5, NULL), ('2024-01-12 20:15:00', 'COMPLETED', 1, NULL),
('2024-01-15 11:45:00', 'COMPLETED', 6, NULL), ('2024-01-15 18:30:00', 'COMPLETED', 7, NULL),
('2024-01-18 12:00:00', 'COMPLETED', 8, NULL), ('2024-01-18 19:15:00', 'COMPLETED', 9, NULL),
('2024-01-22 13:15:00', 'COMPLETED', 10, NULL), ('2024-01-22 20:00:00', 'COMPLETED', 2, NULL),
('2024-01-25 11:30:00', 'COMPLETED', 11, NULL), ('2024-01-28 18:45:00', 'COMPLETED', 12, NULL),
('2024-01-30 12:30:00', 'COMPLETED', 1, NULL),
-- Tháng 2/2024 (15 đơn)
('2024-02-03 11:30:00', 'COMPLETED', 13, NULL), ('2024-02-03 19:00:00', 'COMPLETED', 14, NULL),
('2024-02-07 12:15:00', 'COMPLETED', 15, NULL), ('2024-02-07 20:30:00', 'COMPLETED', 16, NULL),
('2024-02-10 13:00:00', 'COMPLETED', 1, NULL), ('2024-02-10 18:45:00', 'COMPLETED', 17, NULL),
('2024-02-14 11:45:00', 'COMPLETED', 18, NULL), ('2024-02-14 19:15:00', 'COMPLETED', 19, NULL),
('2024-02-18 12:30:00', 'COMPLETED', 20, NULL), ('2024-02-18 20:00:00', 'COMPLETED', 2, NULL),
('2024-02-22 13:15:00', 'COMPLETED', 21, NULL), ('2024-02-22 18:30:00', 'COMPLETED', 22, NULL),
('2024-02-25 11:30:00', 'COMPLETED', 1, NULL), ('2024-02-28 19:00:00', 'COMPLETED', 23, NULL),
('2024-02-29 12:00:00', 'COMPLETED', 3, NULL),
-- Tháng 3/2024 (15 đơn)
('2024-03-03 11:45:00', 'COMPLETED', 24, NULL), ('2024-03-03 18:30:00', 'COMPLETED', 25, NULL),
('2024-03-07 12:15:00', 'COMPLETED', 26, NULL), ('2024-03-07 19:15:00', 'COMPLETED', 1, NULL),
('2024-03-10 13:00:00', 'COMPLETED', 27, NULL), ('2024-03-10 20:00:00', 'COMPLETED', 28, NULL),
('2024-03-14 11:30:00', 'COMPLETED', 2, NULL), ('2024-03-14 18:45:00', 'COMPLETED', 29, NULL),
('2024-03-18 12:30:00', 'COMPLETED', 30, NULL), ('2024-03-18 19:30:00', 'COMPLETED', 4, NULL),
('2024-03-22 13:15:00', 'COMPLETED', 5, NULL), ('2024-03-22 20:15:00', 'COMPLETED', 1, NULL),
('2024-03-25 11:45:00', 'COMPLETED', 6, NULL), ('2024-03-28 18:30:00', 'COMPLETED', 7, NULL),
('2024-03-30 12:00:00', 'COMPLETED', 8, NULL),
-- Tháng 4/2024 (15 đơn)
('2024-04-02 11:30:00', 'COMPLETED', 9, NULL), ('2024-04-02 19:00:00', 'COMPLETED', 1, NULL),
('2024-04-05 12:15:00', 'COMPLETED', 10, NULL), ('2024-04-05 20:30:00', 'COMPLETED', 11, NULL),
('2024-04-08 13:00:00', 'COMPLETED', 12, NULL), ('2024-04-08 18:45:00', 'COMPLETED', 2, NULL),
('2024-04-12 11:45:00', 'COMPLETED', 13, NULL), ('2024-04-12 19:15:00', 'COMPLETED', 14, NULL),
('2024-04-15 12:30:00', 'COMPLETED', 15, NULL), ('2024-04-15 20:00:00', 'COMPLETED', 1, NULL),
('2024-04-18 13:15:00', 'COMPLETED', 16, NULL), ('2024-04-18 18:30:00', 'COMPLETED', 17, NULL),
('2024-04-22 11:30:00', 'COMPLETED', 3, NULL), ('2024-04-25 19:00:00', 'COMPLETED', 18, NULL),
('2024-04-28 12:00:00', 'COMPLETED', 19, NULL),
-- Tháng 5/2024 (15 đơn)
('2024-05-03 11:45:00', 'COMPLETED', 20, NULL), ('2024-05-03 18:30:00', 'COMPLETED', 1, NULL),
('2024-05-07 12:15:00', 'COMPLETED', 21, NULL), ('2024-05-07 19:15:00', 'COMPLETED', 22, NULL),
('2024-05-10 13:00:00', 'COMPLETED', 2, NULL), ('2024-05-10 20:00:00', 'COMPLETED', 23, NULL),
('2024-05-14 11:30:00', 'COMPLETED', 24, NULL), ('2024-05-14 18:45:00', 'COMPLETED', 25, NULL),
('2024-05-18 12:30:00', 'COMPLETED', 1, NULL), ('2024-05-18 19:30:00', 'COMPLETED', 4, NULL),
('2024-05-22 13:15:00', 'COMPLETED', 26, NULL), ('2024-05-22 20:15:00', 'COMPLETED', 27, NULL),
('2024-05-25 11:45:00', 'COMPLETED', 28, NULL), ('2024-05-28 18:30:00', 'COMPLETED', 29, NULL),
('2024-05-30 12:00:00', 'COMPLETED', 30, NULL),
-- Tháng 6/2024 (10 đơn)
('2024-06-03 11:30:00', 'COMPLETED', 1, NULL), ('2024-06-03 19:00:00', 'COMPLETED', 5, NULL),
('2024-06-07 12:15:00', 'COMPLETED', 6, NULL), ('2024-06-10 13:00:00', 'COMPLETED', 2, NULL),
('2024-06-14 11:45:00', 'COMPLETED', 7, NULL), ('2024-06-18 12:30:00', 'COMPLETED', 8, NULL),
('2024-06-22 13:15:00', 'COMPLETED', 1, NULL), ('2024-06-25 11:30:00', 'COMPLETED', 9, NULL),
('2024-06-28 12:00:00', 'COMPLETED', 10, NULL), ('2024-06-30 18:45:00', 'COMPLETED', 3, NULL),
-- Tháng 7/2024 (10 đơn)
('2024-07-03 11:45:00', 'COMPLETED', 11, NULL), ('2024-07-07 12:15:00', 'COMPLETED', 12, NULL),
('2024-07-10 13:00:00', 'COMPLETED', 1, NULL), ('2024-07-14 11:30:00', 'COMPLETED', 13, NULL),
('2024-07-18 12:30:00', 'COMPLETED', 14, NULL), ('2024-07-22 13:15:00', 'COMPLETED', 2, NULL),
('2024-07-25 11:45:00', 'COMPLETED', 15, NULL), ('2024-07-28 12:00:00', 'COMPLETED', 16, NULL),
('2024-07-30 18:30:00', 'COMPLETED', 1, NULL), ('2024-07-31 19:00:00', 'COMPLETED', 4, NULL),
-- Tháng 8/2024 (5 đơn)
('2024-08-02 11:30:00', 'COMPLETED', 17, NULL), ('2024-08-05 12:15:00', 'COMPLETED', 18, NULL),
('2024-08-08 13:00:00', 'COMPLETED', 19, NULL), ('2024-08-12 11:45:00', 'COMPLETED', 1, NULL),
('2024-08-15 12:30:00', 'COMPLETED', 20, NULL);

-- Tạo hóa đơn cho tất cả 150 đơn gọi món (ID từ 1-150)
-- 2023: 50 hóa đơn
INSERT INTO tblBill (id, totalPrice, paymentTime, note, tblSellerId, tblFoodOrderId, tblCustomerId) VALUES
-- 2023 (50 bills)
('HD2023001', 145000, '2023-01-05 12:00:00', 'Thanh toán tiền mặt', 31, 1, 1),
('HD2023002', 195000, '2023-01-08 12:45:00', 'Thanh toán thẻ', 32, 2, 2),
('HD2023003', 280000, '2023-01-12 19:00:00', 'Thanh toán chuyển khoản', 33, 3, 3),
('HD2023004', 165000, '2023-01-15 19:30:00', 'Thanh toán tiền mặt', 34, 4, 4),
('HD2023005', 220000, '2023-01-20 14:15:00', 'Thanh toán thẻ', 35, 5, 5),
('HD2023006', 310000, '2023-01-25 20:45:00', 'Thanh toán tiền mặt', 31, 6, 1),
('HD2023007', 175000, '2023-02-03 12:30:00', 'Thanh toán thẻ', 32, 7, 6),
('HD2023008', 265000, '2023-02-07 19:15:00', 'Thanh toán tiền mặt', 33, 8, 7),
('HD2023009', 290000, '2023-02-14 20:00:00', 'Thanh toán chuyển khoản', 34, 9, 8),
('HD2023010', 185000, '2023-02-18 13:30:00', 'Thanh toán tiền mặt', 35, 10, 9),
('HD2023011', 240000, '2023-02-22 20:30:00', 'Thanh toán thẻ', 36, 11, 10),
('HD2023012', 320000, '2023-02-28 13:00:00', 'Thanh toán tiền mặt', 32, 12, 2),
('HD2023013', 155000, '2023-03-05 12:15:00', 'Thanh toán thẻ', 31, 13, 11),
('HD2023014', 275000, '2023-03-10 19:45:00', 'Thanh toán chuyển khoản', 33, 14, 12),
('HD2023015', 210000, '2023-03-15 14:00:00', 'Thanh toán tiền mặt', 34, 15, 13),
('HD2023016', 195000, '2023-03-20 18:30:00', 'Thanh toán thẻ', 35, 16, 14),
('HD2023017', 345000, '2023-03-25 21:00:00', 'Thanh toán tiền mặt', 36, 17, 15),
('HD2023018', 380000, '2023-03-30 12:30:00', 'Thanh toán chuyển khoản', 31, 18, 3),
('HD2023019', 160000, '2023-04-02 12:00:00', 'Thanh toán tiền mặt', 32, 19, 16),
('HD2023020', 285000, '2023-04-08 19:15:00', 'Thanh toán thẻ', 33, 20, 17),
('HD2023021', 305000, '2023-04-12 19:30:00', 'Thanh toán tiền mặt', 34, 21, 18),
('HD2023022', 190000, '2023-04-18 13:45:00', 'Thanh toán thẻ', 35, 22, 19),
('HD2023023', 255000, '2023-04-22 20:30:00', 'Thanh toán chuyển khoản', 36, 23, 20),
('HD2023024', 420000, '2023-04-28 13:00:00', 'Thanh toán tiền mặt', 31, 24, 1),
('HD2023025', 170000, '2023-05-05 12:15:00', 'Thanh toán thẻ', 32, 25, 21),
('HD2023026', 295000, '2023-05-10 19:00:00', 'Thanh toán tiền mặt', 33, 26, 22),
('HD2023027', 315000, '2023-05-15 19:45:00', 'Thanh toán thẻ', 34, 27, 23),
('HD2023028', 205000, '2023-05-20 13:30:00', 'Thanh toán chuyển khoản', 35, 28, 24),
('HD2023029', 365000, '2023-05-25 21:00:00', 'Thanh toán tiền mặt', 36, 29, 25),
('HD2023030', 390000, '2023-05-30 12:45:00', 'Thanh toán thẻ', 32, 30, 2),
('HD2023031', 165000, '2023-06-03 12:00:00', 'Thanh toán tiền mặt', 31, 31, 26),
('HD2023032', 280000, '2023-06-08 19:15:00', 'Thanh toán thẻ', 32, 32, 27),
('HD2023033', 325000, '2023-06-12 19:30:00', 'Thanh toán chuyển khoản', 33, 33, 28),
('HD2023034', 215000, '2023-06-18 14:00:00', 'Thanh toán tiền mặt', 34, 34, 29),
('HD2023035', 375000, '2023-06-22 20:45:00', 'Thanh toán thẻ', 35, 35, 30),
('HD2023036', 450000, '2023-06-28 12:30:00', 'Thanh toán tiền mặt', 31, 36, 1),
('HD2023037', 180000, '2023-07-05 12:15:00', 'Thanh toán thẻ', 36, 37, 5),
('HD2023038', 290000, '2023-07-10 19:30:00', 'Thanh toán chuyển khoản', 32, 38, 10),
('HD2023039', 235000, '2023-07-15 13:45:00', 'Thanh toán tiền mặt', 33, 39, 15),
('HD2023040', 310000, '2023-07-20 19:00:00', 'Thanh toán thẻ', 34, 40, 20),
('HD2023041', 385000, '2023-07-25 20:30:00', 'Thanh toán tiền mặt', 35, 41, 25),
('HD2023042', 460000, '2023-07-30 13:00:00', 'Thanh toán chuyển khoản', 31, 42, 3),
('HD2023043', 175000, '2023-08-05 12:00:00', 'Thanh toán tiền mặt', 36, 43, 4),
('HD2023044', 300000, '2023-08-10 19:15:00', 'Thanh toán thẻ', 32, 44, 8),
('HD2023045', 245000, '2023-08-15 19:45:00', 'Thanh toán tiền mặt', 33, 45, 12),
('HD2023046', 320000, '2023-08-20 13:30:00', 'Thanh toán thẻ', 34, 46, 16),
('HD2023047', 395000, '2023-08-25 21:00:00', 'Thanh toán chuyển khoản', 35, 47, 20),
('HD2023048', 470000, '2023-08-30 12:45:00', 'Thanh toán tiền mặt', 31, 48, 1),
('HD2023049', 255000, '2023-09-05 12:30:00', 'Thanh toán thẻ', 36, 49, 6),
('HD2023050', 330000, '2023-09-10 19:00:00', 'Thanh toán tiền mặt', 32, 50, 11);

-- 2024: 100 hóa đơn
INSERT INTO tblBill (id, totalPrice, paymentTime, note, tblSellerId, tblFoodOrderId, tblCustomerId) VALUES
-- Tháng 1/2024 (15 bills - ID từ 51-65)
('HD2024001', 185000, '2024-01-05 12:00:00', 'Thanh toán tiền mặt', 31, 51, 1),
('HD2024002', 295000, '2024-01-05 19:15:00', 'Thanh toán thẻ', 33, 52, 2),
('HD2024003', 215000, '2024-01-08 12:45:00', 'Thanh toán chuyển khoản', 32, 53, 3),
('HD2024004', 340000, '2024-01-08 19:30:00', 'Thanh toán tiền mặt', 34, 54, 4),
('HD2024005', 265000, '2024-01-12 14:00:00', 'Thanh toán thẻ', 35, 55, 5),
('HD2024006', 410000, '2024-01-12 20:45:00', 'Thanh toán tiền mặt', 36, 56, 1),
('HD2024007', 195000, '2024-01-15 12:15:00', 'Thanh toán thẻ', 31, 57, 6),
('HD2024008', 320000, '2024-01-15 19:00:00', 'Thanh toán chuyển khoản', 32, 58, 7),
('HD2024009', 245000, '2024-01-18 12:30:00', 'Thanh toán tiền mặt', 33, 59, 8),
('HD2024010', 365000, '2024-01-18 19:45:00', 'Thanh toán thẻ', 34, 60, 9),
('HD2024011', 285000, '2024-01-22 13:45:00', 'Thanh toán tiền mặt', 35, 61, 10),
('HD2024012', 435000, '2024-01-22 20:30:00', 'Thanh toán chuyển khoản', 36, 62, 2),
('HD2024013', 205000, '2024-01-25 12:00:00', 'Thanh toán tiền mặt', 31, 63, 11),
('HD2024014', 345000, '2024-01-28 19:15:00', 'Thanh toán thẻ', 32, 64, 12),
('HD2024015', 520000, '2024-01-30 13:00:00', 'Thanh toán tiền mặt', 33, 65, 1),
-- Tháng 2/2024 (15 bills - ID từ 66-80)
('HD2024016', 225000, '2024-02-03 12:00:00', 'Thanh toán thẻ', 34, 66, 13),
('HD2024017', 370000, '2024-02-03 19:30:00', 'Thanh toán chuyển khoản', 35, 67, 14),
('HD2024018', 295000, '2024-02-07 12:45:00', 'Thanh toán tiền mặt', 36, 68, 15),
('HD2024019', 445000, '2024-02-07 21:00:00', 'Thanh toán thẻ', 31, 69, 16),
('HD2024020', 540000, '2024-02-10 13:30:00', 'Thanh toán tiền mặt', 32, 70, 1),
('HD2024021', 315000, '2024-02-10 19:15:00', 'Thanh toán thẻ', 33, 71, 17),
('HD2024022', 235000, '2024-02-14 12:15:00', 'Thanh toán chuyển khoản', 34, 72, 18),
('HD2024023', 385000, '2024-02-14 19:45:00', 'Thanh toán tiền mặt', 35, 73, 19),
('HD2024024', 310000, '2024-02-18 13:00:00', 'Thanh toán thẻ', 36, 74, 20),
('HD2024025', 460000, '2024-02-18 20:30:00', 'Thanh toán tiền mặt', 31, 75, 2),
('HD2024026', 275000, '2024-02-22 13:45:00', 'Thanh toán chuyển khoản', 32, 76, 21),
('HD2024027', 405000, '2024-02-22 19:00:00', 'Thanh toán tiền mặt', 33, 77, 22),
('HD2024028', 560000, '2024-02-25 12:00:00', 'Thanh toán thẻ', 34, 78, 1),
('HD2024029', 350000, '2024-02-28 19:30:00', 'Thanh toán tiền mặt', 35, 79, 23),
('HD2024030', 480000, '2024-02-29 12:30:00', 'Thanh toán thẻ', 36, 80, 3),
-- Tháng 3/2024 (15 bills - ID từ 81-95)
('HD2024031', 245000, '2024-03-03 12:15:00', 'Thanh toán chuyển khoản', 31, 81, 24),
('HD2024032', 390000, '2024-03-03 19:00:00', 'Thanh toán tiền mặt', 32, 82, 25),
('HD2024033', 325000, '2024-03-07 12:45:00', 'Thanh toán thẻ', 33, 83, 26),
('HD2024034', 575000, '2024-03-07 19:45:00', 'Thanh toán tiền mặt', 34, 84, 1),
('HD2024035', 295000, '2024-03-10 13:30:00', 'Thanh toán thẻ', 35, 85, 27),
('HD2024036', 470000, '2024-03-10 20:30:00', 'Thanh toán chuyển khoản', 36, 86, 28),
('HD2024037', 510000, '2024-03-14 12:00:00', 'Thanh toán tiền mặt', 31, 87, 2),
('HD2024038', 365000, '2024-03-14 19:15:00', 'Thanh toán thẻ', 32, 88, 29),
('HD2024039', 425000, '2024-03-18 13:00:00', 'Thanh toán tiền mặt', 33, 89, 30),
('HD2024040', 540000, '2024-03-18 20:00:00', 'Thanh toán chuyển khoản', 34, 90, 4),
('HD2024041', 315000, '2024-03-22 13:45:00', 'Thanh toán tiền mặt', 35, 91, 5),
('HD2024042', 590000, '2024-03-22 20:45:00', 'Thanh toán thẻ', 36, 92, 1),
('HD2024043', 275000, '2024-03-25 12:15:00', 'Thanh toán tiền mặt', 31, 93, 6),
('HD2024044', 445000, '2024-03-28 19:00:00', 'Thanh toán thẻ', 32, 94, 7),
('HD2024045', 385000, '2024-03-30 12:30:00', 'Thanh toán chuyển khoản', 33, 95, 8),
-- Tháng 4/2024 (15 bills - ID từ 96-110)
('HD2024046', 305000, '2024-04-02 12:00:00', 'Thanh toán tiền mặt', 34, 96, 9),
('HD2024047', 605000, '2024-04-02 19:30:00', 'Thanh toán thẻ', 35, 97, 1),
('HD2024048', 335000, '2024-04-05 12:45:00', 'Thanh toán tiền mặt', 36, 98, 10),
('HD2024049', 485000, '2024-04-05 21:00:00', 'Thanh toán chuyển khoản', 31, 99, 11),
('HD2024050', 410000, '2024-04-08 13:30:00', 'Thanh toán tiền mặt', 32, 100, 12),
('HD2024051', 550000, '2024-04-08 19:15:00', 'Thanh toán thẻ', 33, 101, 2),
('HD2024052', 285000, '2024-04-12 12:15:00', 'Thanh toán tiền mặt', 34, 102, 13),
('HD2024053', 460000, '2024-04-12 19:45:00', 'Thanh toán thẻ', 35, 103, 14),
('HD2024054', 395000, '2024-04-15 13:00:00', 'Thanh toán chuyển khoản', 36, 104, 15),
('HD2024055', 620000, '2024-04-15 20:30:00', 'Thanh toán tiền mặt', 31, 105, 1),
('HD2024056', 345000, '2024-04-18 13:45:00', 'Thanh toán thẻ', 32, 106, 16),
('HD2024057', 505000, '2024-04-18 19:00:00', 'Thanh toán tiền mặt', 33, 107, 17),
('HD2024058', 565000, '2024-04-22 12:00:00', 'Thanh toán chuyển khoản', 34, 108, 3),
('HD2024059', 425000, '2024-04-25 19:30:00', 'Thanh toán tiền mặt', 35, 109, 18),
('HD2024060', 490000, '2024-04-28 12:30:00', 'Thanh toán thẻ', 36, 110, 19),
-- Tháng 5/2024 (15 bills - ID từ 111-125)
('HD2024061', 355000, '2024-05-03 12:15:00', 'Thanh toán tiền mặt', 31, 111, 20),
('HD2024062', 640000, '2024-05-03 19:00:00', 'Thanh toán thẻ', 32, 112, 1),
('HD2024063', 375000, '2024-05-07 12:45:00', 'Thanh toán chuyển khoản', 33, 113, 21),
('HD2024064', 525000, '2024-05-07 19:45:00', 'Thanh toán tiền mặt', 34, 114, 22),
('HD2024065', 580000, '2024-05-10 13:30:00', 'Thanh toán thẻ', 35, 115, 2),
('HD2024066', 435000, '2024-05-10 20:30:00', 'Thanh toán tiền mặt', 36, 116, 23),
('HD2024067', 395000, '2024-05-14 12:00:00', 'Thanh toán thẻ', 31, 117, 24),
('HD2024068', 515000, '2024-05-14 19:15:00', 'Thanh toán chuyển khoản', 32, 118, 25),
('HD2024069', 660000, '2024-05-18 13:00:00', 'Thanh toán tiền mặt', 33, 119, 1),
('HD2024070', 575000, '2024-05-18 20:00:00', 'Thanh toán thẻ', 34, 120, 4),
('HD2024071', 365000, '2024-05-22 13:45:00', 'Thanh toán tiền mặt', 35, 121, 26),
('HD2024072', 545000, '2024-05-22 20:45:00', 'Thanh toán chuyển khoản', 36, 122, 27),
('HD2024073', 415000, '2024-05-25 12:15:00', 'Thanh toán tiền mặt', 31, 123, 28),
('HD2024074', 535000, '2024-05-28 19:00:00', 'Thanh toán thẻ', 32, 124, 29),
('HD2024075', 455000, '2024-05-30 12:30:00', 'Thanh toán tiền mặt', 33, 125, 30),
-- Tháng 6/2024 (10 bills - ID từ 126-135)
('HD2024076', 680000, '2024-06-03 12:00:00', 'Thanh toán thẻ', 34, 126, 1),
('HD2024077', 385000, '2024-06-03 19:30:00', 'Thanh toán chuyển khoản', 35, 127, 5),
('HD2024078', 465000, '2024-06-07 12:45:00', 'Thanh toán tiền mặt', 36, 128, 6),
('HD2024079', 595000, '2024-06-10 13:30:00', 'Thanh toán thẻ', 31, 129, 2),
('HD2024080', 425000, '2024-06-14 12:15:00', 'Thanh toán tiền mặt', 32, 130, 7),
('HD2024081', 555000, '2024-06-18 13:00:00', 'Thanh toán chuyển khoản', 33, 131, 8),
('HD2024082', 700000, '2024-06-22 13:45:00', 'Thanh toán tiền mặt', 34, 132, 1),
('HD2024083', 475000, '2024-06-25 12:00:00', 'Thanh toán thẻ', 35, 133, 9),
('HD2024084', 565000, '2024-06-28 12:30:00', 'Thanh toán tiền mặt', 36, 134, 10),
('HD2024085', 610000, '2024-06-30 19:15:00', 'Thanh toán thẻ', 31, 135, 3),
-- Tháng 7/2024 (10 bills - ID từ 136-145)
('HD2024086', 405000, '2024-07-03 12:15:00', 'Thanh toán chuyển khoản', 32, 136, 11),
('HD2024087', 575000, '2024-07-07 12:45:00', 'Thanh toán tiền mặt', 33, 137, 12),
('HD2024088', 720000, '2024-07-10 13:30:00', 'Thanh toán thẻ', 34, 138, 1),
('HD2024089', 485000, '2024-07-14 12:00:00', 'Thanh toán tiền mặt', 35, 139, 13),
('HD2024090', 625000, '2024-07-18 13:00:00', 'Thanh toán chuyển khoản', 36, 140, 14),
('HD2024091', 640000, '2024-07-22 13:45:00', 'Thanh toán tiền mặt', 31, 141, 2),
('HD2024092', 445000, '2024-07-25 12:15:00', 'Thanh toán thẻ', 32, 142, 15),
('HD2024093', 590000, '2024-07-28 12:30:00', 'Thanh toán tiền mặt', 33, 143, 16),
('HD2024094', 740000, '2024-07-30 19:00:00', 'Thanh toán thẻ', 34, 144, 1),
('HD2024095', 655000, '2024-07-31 19:30:00', 'Thanh toán chuyển khoản', 35, 145, 4),
-- Tháng 8/2024 (5 bills - ID từ 146-150)
('HD2024096', 495000, '2024-08-02 12:00:00', 'Thanh toán tiền mặt', 36, 146, 17),
('HD2024097', 605000, '2024-08-05 12:45:00', 'Thanh toán thẻ', 31, 147, 18),
('HD2024098', 670000, '2024-08-08 13:30:00', 'Thanh toán tiền mặt', 32, 148, 19),
('HD2024099', 760000, '2024-08-12 12:15:00', 'Thanh toán chuyển khoản', 33, 149, 1),
('HD2024100', 515000, '2024-08-15 13:00:00', 'Thanh toán tiền mặt', 34, 150, 20);

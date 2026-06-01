USE md2;

-- Bước 1: Khởi tạo bảng danh mục nhân viên và bảng nhật ký biến động lương
DROP TABLE IF EXISTS staff_members;
CREATE TABLE staff_members (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    monthly_salary DECIMAL(10,2) NOT NULL,
    work_email VARCHAR(100) UNIQUE NOT NULL,
    contact_number VARCHAR(15)
);

DROP TABLE IF EXISTS compensation_history_log;
CREATE TABLE compensation_history_log (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT NOT NULL,
    previous_salary DECIMAL(10, 2) NOT NULL,
    updated_salary DECIMAL(10, 2) NOT NULL,
    modified_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (staff_id) REFERENCES staff_members(staff_id)
);

-- Bước 2: Khởi tạo tập dữ liệu ban đầu gồm 10 nhân sự
INSERT INTO staff_members (first_name, last_name, monthly_salary, work_email, contact_number) VALUES
('Alice', 'Smith', 5000.00, 'alice@company.com', '1234567890'),
('Bob', 'Johnson', 6000.00, 'bob@company.com', '1234567891'),
('Charlie', 'Williams', 5500.00, 'charlie@company.com', '1234567892'),
('Diana', 'Brown', 4500.00, 'diana@company.com', '1234567893'),
('Edward', 'Jones', 7000.00, 'edward@company.com', '1234567894'),
('Fiona', 'Garcia', 4800.00, 'fiona@company.com', '1234567895'),
('George', 'Martinez', 5200.00, 'george@company.com', '1234567896'),
('Hannah', 'Davis', 6000.00, 'hannah@company.com', '1234567897'),
('Ian', 'Miller', 5800.00, 'ian@company.com', '1234567898'),
('Jane', 'Wilson', 7500.00, 'jane@company.com', '1234567899');

-- Bước 3: Khởi tạo Trigger ghi nhận nhật ký biến động lương sau khi điều chỉnh thông tin nhân sự
DELIMITER //

CREATE TRIGGER trg_log_salary_adjustment
AFTER UPDATE ON staff_members
FOR EACH ROW
BEGIN
    INSERT INTO compensation_history_log (staff_id, previous_salary, updated_salary)
    VALUES (NEW.staff_id, OLD.monthly_salary, NEW.monthly_salary);
END //

DELIMITER ;

-- Bước 4: Thực hiện điều chỉnh tăng lương định kỳ cho nhân sự để thử nghiệm
UPDATE staff_members SET monthly_salary = 6000.00 WHERE staff_id = 1;
UPDATE staff_members SET monthly_salary = 7000.00 WHERE staff_id = 2;

-- Bước 5: Truy vấn xác minh dữ liệu nhật ký biến động lương hệ thống
SELECT * FROM compensation_history_log;
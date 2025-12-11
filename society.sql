CREATE DATABASE society;

use society;

show tables;


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    password_hash VARCHAR(100),
    role ENUM('admin', 'secretary', 'security', 'resident', 'staff'),
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE flats (
    flat_id INT AUTO_INCREMENT PRIMARY KEY,
    flat_no VARCHAR(100),
    block_name VARCHAR(100),
    floor_no INT,
    status ENUM('occupied', 'vacant') DEFAULT 'vacant',
    owner_user_id INT,
    tenant_user_id INT,
    FOREIGN KEY (owner_user_id)
        REFERENCES users (user_id),
    FOREIGN KEY (tenant_user_id)
        REFERENCES users (user_id)
);


CREATE TABLE residents (
    resident_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    flat_id INT,
    resident_type ENUM('owner', 'tenant'),
    move_in_date DATE,
    move_out_date DATE NULL,
    FOREIGN KEY (user_id)
        REFERENCES users (user_id),
    FOREIGN KEY (flat_id)
        REFERENCES flats (flat_id)
);
 
CREATE TABLE amenities (
    amenity_id INT AUTO_INCREMENT PRIMARY KEY,
    amenity_name VARCHAR(100),
    description TEXT,
    charges_per_hour DECIMAL(10,2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE amenity_bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    amenity_id INT,
    user_id INT,
    flat_id INT,
    booking_date DATE,
    start_time TIME,
    end_time TIME,
    amount DECIMAL(10,2),
    status ENUM('pending','approved','rejected','completed') DEFAULT 'pending',
    FOREIGN KEY (amenity_id) REFERENCES amenities(amenity_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (flat_id) REFERENCES flats(flat_id)
);


CREATE TABLE complaints (
    complaint_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    flat_id INT,
    category VARCHAR(100),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('open','in_progress','resolved') DEFAULT 'open',
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (flat_id) REFERENCES flats(flat_id)
);

CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15),
    staff_role VARCHAR(100),
    salary DECIMAL(10,2),
    joining_date DATE,
    status ENUM('active','inactive') DEFAULT 'active'
);

CREATE TABLE complaint_task (
    task_id INT AUTO_INCREMENT PRIMARY KEY,
    complaint_id INT,
    staff_id INT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP NULL,
    FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

CREATE TABLE staff_attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT,
    date DATE,
    in_time TIME,
    out_time TIME,
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);


CREATE TABLE visitor_logs (
    visitor_id INT AUTO_INCREMENT PRIMARY KEY,
    visitor_name VARCHAR(100),
    phone VARCHAR(15),
    person_to_meet VARCHAR(50),
    purpose VARCHAR(255),
    in_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    out_time TIMESTAMP NULL,
    approved_by INT,
    guard_id INT,
    FOREIGN KEY (approved_by) REFERENCES users(user_id),
    FOREIGN KEY (guard_id) REFERENCES staff(staff_id)
);


CREATE TABLE maintenance_bills (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    flat_id INT,
    month_year VARCHAR(15),
    amount DECIMAL(10,2),
    due_date DATE,
    status ENUM('paid','unpaid','overdue') DEFAULT 'unpaid',
    FOREIGN KEY (flat_id) REFERENCES flats(flat_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT,
    user_id INT,
    amount_paid DECIMAL(10,2),
    payment_method ENUM('UPI','card','cash'),
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_reference VARCHAR(100),
    FOREIGN KEY (bill_id) REFERENCES maintenance_bills(bill_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE notices (
    notice_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    message TEXT,
    posted_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    target_audience ENUM('all','residents','staff','flat'),
    FOREIGN KEY (posted_by) REFERENCES users(user_id)
);

CREATE TABLE global_chat (
    chat_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    message TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE private_chat (
    chat_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_id INT,
    receiver_id INT,
    message TEXT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES users(user_id)
);


CREATE TABLE audit_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(100),
    description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- T1
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    member_number VARCHAR(20) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    medical_conditions TEXT,
    join_date DATE DEFAULT (CURDATE()),
    membership_status VARCHAR(20) DEFAULT 'active' 
        CHECK (membership_status IN ('active', 'suspended', 'expired', 'cancelled')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- T2

CREATE TABLE membership_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    description TEXT,
    duration_months INT NOT NULL CHECK (duration_months IN (1, 3, 6, 12)),
    monthly_price DECIMAL(10,2) NOT NULL CHECK (monthly_price > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price > 0),
    includes_personal_training BOOLEAN DEFAULT FALSE,
    includes_group_classes BOOLEAN DEFAULT TRUE,
    access_hours VARCHAR(50) CHECK (access_hours IN ('24/7', 'Peak Hours', 'Off-Peak')),
    is_active BOOLEAN DEFAULT TRUE
);

-- T3

CREATE TABLE member_plans (
    member_plan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    plan_id INT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    auto_renew BOOLEAN DEFAULT FALSE,
    status VARCHAR(20) DEFAULT 'active' 
        CHECK (status IN ('active', 'expired', 'cancelled')),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (plan_id) REFERENCES membership_plans(plan_id)
);

-- T4 
CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    instructor_name VARCHAR(100) NOT NULL,
    class_type VARCHAR(50) CHECK (class_type IN ('Yoga', 'HIIT', 'Zumba', 'Pilates', 'Spinning', 'Strength', 'Cardio', 'Stretching')),
    day_of_week VARCHAR(10) CHECK (day_of_week IN ('Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    duration_minutes INT NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    location VARCHAR(50),
    difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('Beginner', 'Intermediate', 'Advanced')),
    is_active BOOLEAN DEFAULT TRUE
);

-- T5

 CREATE TABLE class_bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    class_id INT,
    booking_date DATE DEFAULT (CURDATE()),
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'confirmed' 
        CHECK (status IN ('confirmed', 'cancelled', 'attended', 'no_show')),
    check_in_time TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE CASCADE,
    UNIQUE KEY unique_booking (member_id, class_id, booking_date)
);

-- T6

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    member_plan_id INT,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_date DATE DEFAULT (CURDATE()),
    payment_method VARCHAR(20) CHECK (payment_method IN ('cash', 'credit_card', 'debit_card', 'bank_transfer')),
    payment_for VARCHAR(50) CHECK (payment_for IN ('membership', 'personal_training', 'class_package', 'other')),
    receipt_number VARCHAR(50) UNIQUE,
    status VARCHAR(20) DEFAULT 'completed' 
        CHECK (status IN ('completed', 'pending', 'failed', 'refunded')),
    notes TEXT,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (member_plan_id) REFERENCES member_plans(member_plan_id)
);

-- T7

CREATE TABLE workout_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    workout_date DATE NOT NULL,
    exercise_type VARCHAR(50) CHECK (exercise_type IN ('Cardio', 'Strength', 'HIIT', 'Yoga', 'Stretching', 'Other')),
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    calories_burned INT,
    intensity_level VARCHAR(20) CHECK (intensity_level IN ('Low', 'Medium', 'High')),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
);


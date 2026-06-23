--Initializing hospital database
CREATE DATABASE Hospital;

--Creating disease table
CREATE TABLE disease (
    disease_id INT PRIMARY KEY,
    disease_name VARCHAR(255),
    disease_category VARCHAR(255)
);

--Creating department table
CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255),
    department_type VARCHAR(255),
    floor_number INT,
    status VARCHAR(255)
);

--Creating ward table
CREATE TABLE ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(255),
    ward_type VARCHAR(255),
    total_beds INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

--Creating employee table
CREATE TABLE employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(255),
    gender VARCHAR(255),
    role VARCHAR(255),
    employment_type VARCHAR(255),
    date_of_joining DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

--Creating staff assignment table
CREATE TABLE staff_assignment (
    assignment_id INT PRIMARY KEY,
    employee_id INT,
    ward_id INT, 
    shift VARCHAR(255),
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

--Creating doctor table
CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY,
    employee_id INT, 
    specialization VARCHAR(255),
    qualification VARCHAR(255),
    experience_years INT,
    FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);

--Creating diagnostic test table
CREATE TABLE diagnostic_test (
    test_id INT PRIMARY KEY,
    test_name VARCHAR(255),
    test_category VARCHAR(255),
    standard_cost INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

--Creating bed table
CREATE TABLE bed (
    bed_id INT PRIMARY KEY,
    bed_number VARCHAR(255),
    bed_status VARCHAR(255),
    ward_id INT,
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id)
);

--Creating drug manufacturer table
CREATE TABLE drug_manufacturer (
    manufacturer_id INT PRIMARY KEY,
    manufacturer_name VARCHAR(255),
    country VARCHAR(255),
    reliability_rating NUMERIC(3,3),
    contract_status VARCHAR(255)
);

--Creating drug table
CREATE TABLE drug (
    drug_id INT PRIMARY KEY,
    drug_name VARCHAR(255),
    brand_name VARCHAR(255),
    drug_category VARCHAR(255),
    unit_cost INT,
    manufacturer_id INT,
    FOREIGN KEY (manufacturer_id) REFERENCES drug_manufacturer(manufacturer_id)
);

--Creating drug inventory table
CREATE TABLE drug_inventory (
    inventory_id INT PRIMARY KEY,
    current_stock INT,
    reorder_level INT,
    inventory_status VARCHAR(255),
    last_restock_date DATE,
    drug_id INT,
    FOREIGN KEY (drug_id) REFERENCES drug(drug_id)
);

--Creating patient table
CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    gender VARCHAR(255),
    date_of_birth DATE,
    blood_group VARCHAR(255),
    city VARCHAR(255),
    contact_number INT
);

--Creating admission table
CREATE TABLE admission (
    admission_id INT PRIMARY KEY,
    admission_date DATE,
    discharge_date DATE,
    admission_type VARCHAR(255),
    admission_status VARCHAR(255),
    patient_id INT,
    department_id INT,
    ward_id INT,
    bed_id INT,
    disease_id INT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (department_id) REFERENCES department(department_id),
    FOREIGN KEY (ward_id) REFERENCES ward(ward_id),
    FOREIGN KEY (bed_id) REFERENCES bed(bed_id),
    FOREIGN KEY (disease_id) REFERENCES disease(disease_id)
);

--Creating patient diagnostic table
CREATE TABLE patient_diagnostic (
    patient_diagnostic_id INT PRIMARY KEY,
    test_date DATE,
    result_status VARCHAR(255),
    admission_id INT,
    test_id INT,
    doctor_id INT,
    FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
    FOREIGN KEY (test_id) REFERENCES diagnostic_test(test_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

--Creating prescription table
CREATE TABLE prescription (
    prescription_id INT PRIMARY KEY,
    dosage VARCHAR(255),
    frequency VARCHAR(255),
    duration_days INT,
    admission_id INT,
    drug_id INT,
    FOREIGN KEY (admission_id) REFERENCES admission(admission_id),
    FOREIGN KEY (drug_id) REFERENCES drug(drug_id)
);

--Creating billing table 
CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    bill_date DATE,
    total_amount INT,
    insurance_covered_amount NUMERIC(10,10),
    patient_payable_amount NUMERIC(10,10),
    payment_status VARCHAR(255),
    payment_mode VARCHAR(255),
    admission_id INT,
    FOREIGN KEY (admission_id) REFERENCES admission(admission_id)
);

--Creating billing details table
CREATE TABLE billing_detail (
    billing_detail_id INT PRIMARY KEY,
    charge_type VARCHAR(255),
    reference_id INT,
    amount INT,
    bill_id INT,
    FOREIGN KEY (bill_id) REFERENCES billing(bill_id)
);

--Creating insurance provider table
CREATE TABLE insurance_provider (
    insurance_provider_id INT PRIMARY KEY,
    provider_name VARCHAR(255),
    provider_type VARCHAR(255),
    contact_details INT,
    coverage_limit INT
);

--Creating patient insurance table
CREATE TABLE patient_insurance (
    patient_insurance_id INT PRIMARY KEY,
    policy_number VARCHAR(255),
    coverage_percentage INT,
    policy_start_date DATE,
    policy_end_date DATE,
    patient_id INT,
    insurance_provider_id INT,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (insurance_provider_id) REFERENCES insurance_provider(insurance_provider_id)
);

--Setting all tables' ownership to current user 
ALTER TABLE disease OWNER TO postgres;
ALTER TABLE department OWNER TO postgres;
ALTER TABLE ward OWNER TO postgres;
ALTER TABLE employee OWNER TO postgres;
ALTER TABLE staff_assignment OWNER TO postgres;
ALTER TABLE doctor OWNER TO postgres;
ALTER TABLE diagnostic_test OWNER TO postgres;
ALTER TABLE bed OWNER TO postgres;
ALTER TABLE drug_manufacturer OWNER TO postgres;
ALTER TABLE drug OWNER TO postgres;
ALTER TABLE drug_inventory OWNER TO postgres;
ALTER TABLE patient OWNER TO postgres;
ALTER TABLE admission OWNER TO postgres;
ALTER TABLE patient_diagnostic OWNER TO postgres;
ALTER TABLE prescription OWNER TO postgres;
ALTER TABLE billing OWNER TO postgres;
ALTER TABLE billing_detail OWNER TO postgres;
ALTER TABLE insurance_provider OWNER TO postgres;
ALTER TABLE patient_insurance OWNER TO postgres;

---- Creating all relevant indexes for the Hospital schema 

-- Department & Ward Relationships
CREATE INDEX idx_ward_department_id ON ward(department_id);
CREATE INDEX idx_employee_department_id ON employee(department_id);

-- Staff Assignments & Doctors
CREATE INDEX idx_staff_assignment_employee_id ON staff_assignment(employee_id);
CREATE INDEX idx_staff_assignment_ward_id ON staff_assignment(ward_id);
CREATE INDEX idx_doctor_employee_id ON doctor(employee_id);

-- Operational Assets (Beds & Diagnostics)
CREATE INDEX idx_diagnostic_test_department_id ON diagnostic_test(department_id);
CREATE INDEX idx_bed_ward_id ON bed(ward_id);

-- Pharmacy & Inventory Management
CREATE INDEX idx_drug_manufacturer_id ON drug(manufacturer_id);
CREATE INDEX idx_drug_inventory_drug_id ON drug_inventory(drug_id);

-- Patient Admissions (Highly queried fields)
CREATE INDEX idx_admission_patient_id ON admission(patient_id);
CREATE INDEX idx_admission_department_id ON admission(department_id);
CREATE INDEX idx_admission_ward_id ON admission(ward_id);
CREATE INDEX idx_admission_bed_id ON admission(bed_id);
CREATE INDEX idx_admission_disease_id ON admission(disease_id);
CREATE INDEX idx_admission_date ON admission(admission_date);

-- Medical Records (Diagnostics & Prescriptions)
CREATE INDEX idx_patient_diagnostic_admission_id ON patient_diagnostic(admission_id);
CREATE INDEX idx_patient_diagnostic_test_id ON patient_diagnostic(test_id);
CREATE INDEX idx_patient_diagnostic_doctor_id ON patient_diagnostic(doctor_id);
CREATE INDEX idx_prescription_admission_id ON prescription(admission_id);
CREATE INDEX idx_prescription_drug_id ON prescription(drug_id);

-- Billing & Insurance Financials
CREATE INDEX idx_billing_admission_id ON billing(admission_id);
CREATE INDEX idx_billing_detail_bill_id ON billing_detail(bill_id);
CREATE INDEX idx_patient_insurance_patient_id ON patient_insurance(patient_id);
CREATE INDEX idx_patient_insurance_provider_id ON patient_insurance(insurance_provider_id);

ALTER TABLE drug_manufacturer 
ALTER COLUMN reliability_rating TYPE NUMERIC(3,1);

ALTER TABLE patient 
ALTER COLUMN contact_number TYPE VARCHAR(50);

ALTER TABLE insurance_provider 
ALTER COLUMN contact_details TYPE VARCHAR(255);

ALTER TABLE billing 
ALTER COLUMN insurance_covered_amount TYPE NUMERIC(12,2);

ALTER TABLE billing 
ALTER COLUMN patient_payable_amount TYPE NUMERIC(12,2);

ALTER TABLE billing_detail
ALTER COLUMN reference_id TYPE numeric(12,2);
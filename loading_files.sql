TRUNCATE TABLE disease, department, ward, employee, staff_assignment, doctor, diagnostic_test, bed, drug_manufacturer, drug, drug_inventory, patient, admission, patient_diagnostic, prescription, billing, billing_detail, insurance_provider, patient_insurance CASCADE;
--Loading disease table
COPY disease(disease_id, disease_name, disease_category)
FROM 'C:\hospital_data\disease.csv'
DELIMITER ',' CSV HEADER;
--Loading department table
COPY department(department_id, department_name, department_type, floor_number, status)
FROM 'C:\hospital_data\department.csv'
DELIMITER ',' CSV HEADER;
--Loading ward table
COPY ward(ward_id, ward_name, ward_type, total_beds, department_id)
FROM 'C:\hospital_data\ward.csv'
DELIMITER ',' CSV HEADER;
--Loading employee table
COPY employee(employee_id, employee_name, gender, role, employment_type, date_of_joining, department_id)
FROM 'C:\hospital_data\employee.csv'
DELIMITER ',' CSV HEADER;
--Loading staff assignment table
COPY staff_assignment(assignment_id, employee_id, ward_id, shift)
FROM 'C:\hospital_data\staff_assignment.csv'
DELIMITER ',' CSV HEADER;
--Loading doctor table
COPY doctor(doctor_id, employee_id, specialization, qualification, experience_years)
FROM 'C:\hospital_data\doctor.csv'
DELIMITER ',' CSV HEADER;
--Loading diagnostic test table
COPY diagnostic_test(test_id, test_name, test_category, standard_cost, department_id)
FROM 'C:\hospital_data\diagnostic_test.csv'
DELIMITER ',' CSV HEADER;
--Loading bed table
COPY bed(bed_id, bed_number, bed_status, ward_id)
FROM 'C:\hospital_data\bed.csv'
DELIMITER ',' CSV HEADER;
--Loading drug manufacturer table
COPY drug_manufacturer(manufacturer_id, manufacturer_name, country, reliability_rating, contract_status)
FROM 'C:\hospital_data\drug_manufacturer.csv'
DELIMITER ',' CSV HEADER;
--Loading drug table
COPY drug(drug_id, drug_name, brand_name, drug_category, unit_cost, manufacturer_id)
FROM 'C:\hospital_data\drug.csv'
DELIMITER ',' CSV HEADER;
--Loading drug inventory table
COPY drug_inventory(inventory_id, current_stock, reorder_level, inventory_status, last_restock_date, drug_id)
FROM 'C:\hospital_data\drug_inventory.csv'
DELIMITER ',' CSV HEADER;
--Loading patient table
COPY patient(patient_id, gender, date_of_birth, blood_group, city, contact_number)
FROM 'C:\hospital_data\patient.csv'
DELIMITER ',' CSV HEADER;
--Loading admission table
COPY admission(admission_id, admission_date, discharge_date, admission_type, admission_status, patient_id, department_id, ward_id, bed_id, disease_id)
FROM 'C:\hospital_data\admission.csv'
DELIMITER ',' CSV HEADER;
--Loading patient diagnostic table
COPY patient_diagnostic(patient_diagnostic_id, test_date, result_status, admission_id, test_id, doctor_id)
FROM 'C:\hospital_data\patient_diagnostic.csv'
DELIMITER ',' CSV HEADER;
--Loading prescription table
COPY prescription(prescription_id, dosage, frequency, duration_days, admission_id, drug_id)
FROM 'C:\hospital_data\prescription.csv'
DELIMITER ',' CSV HEADER;
--Loading billing table
COPY billing(bill_id, bill_date, total_amount, insurance_covered_amount, patient_payable_amount, payment_status, payment_mode, admission_id)
FROM 'C:\hospital_data\billing.csv'
DELIMITER ',' CSV HEADER;
--Loading billing detail table
COPY billing_detail(billing_detail_id, charge_type, reference_id, amount, bill_id)
FROM 'C:\hospital_data\billing_detail.csv'
DELIMITER ',' CSV HEADER;
--Loading insurance provider table
COPY insurance_provider(insurance_provider_id, provider_name, provider_type, contact_details, coverage_limit)
FROM 'C:\hospital_data\insurance_provider.csv'
DELIMITER ',' CSV HEADER;
--Loading patient insurance table
COPY patient_insurance(patient_insurance_id, policy_number, coverage_percentage, policy_start_date, policy_end_date, patient_id, insurance_provider_id)
FROM 'C:\hospital_data\patient_insurance.csv'
DELIMITER ',' CSV HEADER;

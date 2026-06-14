CREATE SCHEMA ss12_bai5;

CREATE TABLE ss12_bai5.employees (
                                     emp_id SERIAL PRIMARY KEY,
                                     name VARCHAR(50) NOT NULL,
                                     position VARCHAR(50) NOT NULL
);

CREATE TABLE ss12_bai5.employee_log (
                                        log_id SERIAL PRIMARY KEY,
                                        emp_name VARCHAR(50) NOT NULL,
                                        action_time TIMESTAMP NOT NULL
);

INSERT INTO ss12_bai5.employees(name, position)
VALUES
    ('Nguyen Van A', 'Developer'),
    ('Tran Thi B', 'Tester'),
    ('Le Van C', 'Manager');

CREATE OR REPLACE FUNCTION log_employee_update()
    RETURNS TRIGGER
AS $$
BEGIN
    INSERT INTO ss12_bai5.employee_log(emp_name, action_time)
    VALUES (NEW.name, NOW());

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_employee_update
    AFTER UPDATE
    ON ss12_bai5.employees
    FOR EACH ROW
EXECUTE FUNCTION log_employee_update();

UPDATE ss12_bai5.employees
SET position = 'Senior Developer'
WHERE emp_id = 1;

UPDATE ss12_bai5.employees
SET position = 'Lead Tester'
WHERE emp_id = 2;

SELECT * FROM ss12_bai5.employees;

SELECT * FROM ss12_bai5.employee_log;
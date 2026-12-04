
-- Chicago Traffic Citations - Sample Queries


USE chicago_citations;


-- Query 1: Total number of citations

-- This query shows the total number of traffic citations
-- included in our database. It helps give a general overview
-- of the size of the dataset we used for the project.

SELECT COUNT(*) AS total_citations
FROM citation;


-- Query 2: Most common violation types

-- This query identifies which types of violations appear most
-- often in the database. It is useful because one of our
-- project goals is to understand which traffic violations
-- are most common.

SELECT
    vt.violation_description,
    COUNT(c.ticket_number) AS total_citations
FROM citation c
JOIN violation_type vt
    ON c.violation_code_id = vt.violation_code_id
GROUP BY vt.violation_description
ORDER BY total_citations DESC;



-- Query 3: Citations by ZIP code

-- This query shows how many citations occurred in each ZIP
-- code. It helps identify locations with higher or lower
-- citation activity, while also reminding us that ZIP-code-
-- level results should be interpreted carefully and with
-- context.

SELECT
    l.zip_code,
    COUNT(c.ticket_number) AS total_citations
FROM citation c
JOIN location l
    ON c.location_id = l.location_id
GROUP BY l.zip_code
ORDER BY total_citations DESC;



-- Query 4: Total fine amount

-- This query calculates the total amount of fines recorded
-- in the database. This helps answer one of our project
-- questions about the total dollar amount of fines given.

SELECT
    SUM(fine_level_1_amount + fine_level_2_amount) AS total_fine_amount
FROM citation;



-- Query 5: Citations by date

-- This query shows citation totals by date. It helps identify
-- whether certain days had more traffic citations than others.

SELECT
    DATE(issue_date) AS citation_date,
    COUNT(ticket_number) AS total_citations
FROM citation
GROUP BY DATE(issue_date)
ORDER BY citation_date;



-- View: Citation Summary View

-- This view combines the most important information from
-- several tables into one summarized view. It makes it easier
-- to analyze citation records without writing the same joins
-- repeatedly.

CREATE OR REPLACE VIEW citation_summary AS
SELECT
    c.ticket_number,
    c.issue_date,
    vt.violation_description,
    l.address,
    l.zip_code,
    v.vehicle_make,
    c.fine_level_1_amount,
    c.fine_level_2_amount,
    c.current_amount_due,
    c.total_payments
FROM citation c
JOIN violation_type vt
    ON c.violation_code_id = vt.violation_code_id
JOIN location l
    ON c.location_id = l.location_id
JOIN vehicle v
    ON c.vehicle_id = v.vehicle_id;



-- Additional Views


CREATE OR REPLACE VIEW common_violations AS
SELECT
    vt.violation_description,
    COUNT(c.ticket_number) AS total_citations
FROM citation c
JOIN violation_type vt ON c.violation_code_id = vt.violation_code_id
GROUP BY vt.violation_description
ORDER BY total_citations DESC;

CREATE OR REPLACE VIEW citations_by_zip AS
SELECT
    l.zip_code,
    COUNT(c.ticket_number) AS total_citations
FROM citation c
JOIN location l ON c.location_id = l.location_id
GROUP BY l.zip_code
ORDER BY total_citations DESC;

CREATE OR REPLACE VIEW total_fines AS
SELECT
    SUM(fine_level_1_amount + fine_level_2_amount) AS total_fine_amount
FROM citation;

CREATE OR REPLACE VIEW citations_by_date AS
SELECT
    DATE(issue_date) AS citation_date,
    COUNT(ticket_number) AS total_citations
FROM citation
GROUP BY DATE(issue_date)
ORDER BY citation_date;
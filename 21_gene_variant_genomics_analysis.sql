-- Q1. GENE ANALYSIS: Find the total number of tests
--     performed for each gene.
SELECT 
        gene_name,
        COUNT(gene_test_id) gene_test_count

FROM gene_tests
GROUP BY gene_name;

-- Q2. GENE ANALYSIS: Find the number of patients
--     tested for each gene.
SELECT 
       gene_name,
       COUNT(DISTINCT patient_id) patient_id

FROM gene_tests
GROUP BY gene_name;

-- Q3: show all genes tied for most tested
SELECT gene_name,
       COUNT(gene_test_id) AS test_count
FROM gene_tests
GROUP BY gene_name
QUALIFY RANK() OVER (ORDER BY COUNT(gene_test_id) DESC) = 1;

-- Q4: leave out 'None', as it isn't a variant
SELECT variant_found,
       COUNT(DISTINCT patient_id) AS patient_count
FROM gene_tests
WHERE variant_found <> 'None'
GROUP BY variant_found;

-- Q5. PATIENT + GENE ANALYSIS: Display each patient's
--     name along with the gene tested and the
--     corresponding variant/result.
SELECT 
       p.name patient_name,
       gt.gene_name gene_name,
       gt.variant_found
       
FROM patients p
LEFT JOIN gene_tests gt
          ON gt.patient_id = p.patient_id;

-- Q6. GENE + VARIANT ANALYSIS: Find the number of
--     different variants/results identified for each gene.
SELECT
        gene_name,
        COUNT(DISTINCT NULLIF(variant_found, 'None')) variant_count

FROM gene_tests
GROUP BY gene_name;

-- Q7: show all top genes with their percentage
WITH patient_count AS (
    SELECT gene_name,
           COUNT(DISTINCT patient_id) AS patient_count
    FROM gene_tests
    GROUP BY gene_name
)
SELECT gene_name, patient_count,
       ROUND(patient_count * 100 /
             (SELECT COUNT(DISTINCT patient_id) FROM gene_tests), 2)
       AS percentage_of_tested_patients
FROM patient_count
QUALIFY RANK() OVER (ORDER BY patient_count DESC) = 1;
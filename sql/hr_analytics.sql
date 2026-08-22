-- ==============================================================================
-- PROYECTO: Análisis de Rotación y Retención de Talento (HR Analytics)
-- FASE 1: Definición del Esquema y Carga Masiva de Datos (Staging)
-- ==============================================================================

-- 1. Crear la tabla de staging para almacenar los datos crudos del CSV
CREATE TABLE stg_hr_data (
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(50),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(50),
    EmployeeCount INT,
    EmployeeNumber INT,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(15),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(50),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(25),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);

-- 2. Ingestión masiva del conjunto de datos original
COPY stg_hr_data 
FROM 'D:/Analisis_RRHH/data/imb_hr_data.csv' 
WITH (FORMAT csv, HEADER true, DELIMITER ',');

-- 3. Verificación de integridad de la carga inicial
SELECT * FROM stg_hr_data;

-- ==============================================================================
-- FASE 2: Capa de Transformación, Mapeo y Creación de Vista Analítica
-- ==============================================================================
-- Creación de la vista para consumo directo en Power BI.
-- Aplica estandarización de variables, codificación de banderas y mapeo de etiquetas.
CREATE OR REPLACE VIEW vw_hr_analytics_clean AS
SELECT 
    EmployeeNumber AS employee_id,
    Age AS age,
    -- Agrupamiento demográfico por rangos de edad
    CASE 
        WHEN Age < 30 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS age_group,
    Gender AS gender,
    MaritalStatus AS marital_status,
    Department AS department,
    JobRole AS job_role,
    JobLevel AS job_level,
    -- Mapeo de niveles académicos numéricos a etiquetas descriptivas
    CASE Education
        WHEN 1 THEN 'Por debajo de universidad'
        WHEN 2 THEN 'Universidad'
        WHEN 3 THEN 'Licenciado'
        WHEN 4 THEN 'Master'
        WHEN 5 THEN 'Doctor'
    END AS education_level,
    EducationField AS education_field,
    DistanceFromHome AS distance_from_home_km,
    MonthlyIncome AS monthly_income,
    PercentSalaryHike AS percent_salary_hike,
    NumCompaniesWorked AS num_companies_worked,
    TotalWorkingYears AS total_working_years,
    TrainingTimesLastYear AS training_times_last_year,
    YearsAtCompany AS years_at_company,
    YearsInCurrentRole AS years_in_current_role,
    YearsSinceLastPromotion AS years_since_last_promotion,
    YearsWithCurrManager AS years_with_curr_manager,
    OverTime AS over_time,
    BusinessTravel AS business_travel,
    -- Mapeo de escalas Likert de satisfacción y desempeño a formato ordinal claro
    CASE EnvironmentSatisfaction
        WHEN 1 THEN 'Bajo' WHEN 2 THEN 'Medio' WHEN 3 THEN 'Alto' WHEN 4 THEN 'Muy alto'
    END AS environment_satisfaction,
    CASE JobInvolvement
        WHEN 1 THEN 'Bajo' WHEN 2 THEN 'Medio' WHEN 3 THEN 'Alto' WHEN 4 THEN 'Muy alto'
    END AS job_involvement,
    CASE JobSatisfaction
        WHEN 1 THEN 'Bajo' WHEN 2 THEN 'Medio' WHEN 3 THEN 'Alto' WHEN 4 THEN 'Muy alto'
    END AS job_satisfaction,
    CASE RelationshipSatisfaction
        WHEN 1 THEN 'Bajo' WHEN 2 THEN 'Medio' WHEN 3 THEN 'Alto' WHEN 4 THEN 'Muy alto'
    END AS relationship_satisfaction,
    CASE PerformanceRating
        WHEN 1 THEN 'Bajo' WHEN 2 THEN 'Bueno' WHEN 3 THEN 'Excelente' WHEN 4 THEN 'Sobresaliente'
    END AS performance_rating,
    CASE WorkLifeBalance
        WHEN 1 THEN 'Malo' WHEN 2 THEN 'Bueno' WHEN 3 THEN 'Mejor' WHEN 4 THEN 'Mejores'
    END AS work_life_balance,
    Attrition AS attrition,
    -- Creación de indicador binario (0/1) para el cálculo eficiente de métricas en Power BI
    CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END AS attrition_flag
FROM stg_hr_data;



-- Consulta
select * from stg_hr_data

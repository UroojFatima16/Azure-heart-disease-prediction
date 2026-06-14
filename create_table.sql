-- =============================================
-- Heart Disease Predictions Table
-- Azure SQL Database
-- =============================================

-- Drop table if exists
DROP TABLE IF EXISTS HeartPredictions;

-- Create table
CREATE TABLE HeartPredictions (
    PatientID     INT IDENTITY(1,1) PRIMARY KEY,
    Age           VARCHAR(10),
    Sex           VARCHAR(10),
    CP            VARCHAR(10),
    Trestbps      VARCHAR(10),
    Chol          VARCHAR(10),
    Fbs           VARCHAR(10),
    Restecg       VARCHAR(10),
    Thalach       VARCHAR(10),
    Exang         VARCHAR(10),
    Oldpeak       VARCHAR(20),
    Slope         VARCHAR(10),
    CA            VARCHAR(10),
    Thal          VARCHAR(10),
    Target        VARCHAR(10),
    PredictedRisk VARCHAR(10),
    RiskProbability VARCHAR(20),
    RiskLabel     VARCHAR(20)
);

-- Verify table created
SELECT TOP 5 * FROM HeartPredictions;

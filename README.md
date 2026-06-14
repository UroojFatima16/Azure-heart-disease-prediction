# 🏥 Heart Disease Risk Prediction Pipeline on Microsoft Azure

![Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoft-azure&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Machine Learning](https://img.shields.io/badge/Machine_Learning-FF6F00?style=for-the-badge&logo=scikit-learn&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)

---

## 📌 Project Overview

This project implements an **end-to-end Heart Disease Risk Prediction Pipeline** on **Microsoft Azure**. Patient health data is ingested into Azure Blob Storage, processed using Azure Machine Learning (Random Forest Classifier), and predictions are automatically loaded into Azure SQL Database via Azure Data Factory. Results are visualized through an interactive Power BI Dashboard.

---

## 🏗️ Architecture

```
Kaggle Dataset (heart.csv)
         │
         ▼
┌─────────────────────┐
│  Azure Blob Storage  │  ← Raw data & predictions stored here
│  (raw-data container)│
└────────┬────────────┘
         │
         ▼
┌─────────────────────┐
│  Azure Machine       │  ← Model training & prediction
│  Learning Studio     │
│  Random Forest (85%) │
└────────┬────────────┘
         │
         ▼
┌─────────────────────┐
│  Azure Data Factory  │  ← Automated ETL Pipeline
│  (ETL Pipeline)      │  ← Daily scheduled trigger
└────────┬────────────┘
         │
         ▼
┌─────────────────────┐
│  Azure SQL Database  │  ← Predictions stored here
│  (HeartPredictions)  │
└────────┬────────────┘
         │
         ▼
┌─────────────────────┐
│  Power BI Dashboard  │  ← Interactive visualization
│  (Risk Analysis)     │
└─────────────────────┘
```

---

## 📊 Dataset

- **Source:** [Kaggle — Heart Disease Dataset](https://www.kaggle.com/datasets/johnsmith88/heart-disease-dataset)
- **Samples:** 1,025 patients
- **Features:** 13 clinical features
- **Target:** 0 = No Disease, 1 = Heart Disease

### Features Description

| Feature | Description |
|---------|-------------|
| age | Patient age |
| sex | Gender (0=Female, 1=Male) |
| cp | Chest pain type (0-3) |
| trestbps | Resting blood pressure |
| chol | Cholesterol level |
| fbs | Fasting blood sugar |
| restecg | Resting ECG results |
| thalach | Maximum heart rate |
| exang | Exercise induced angina |
| oldpeak | ST depression |
| slope | ST slope |
| ca | Number of major vessels |
| thal | Thalassemia type |

---

## 🤖 Machine Learning Model

### Model: Random Forest Classifier

```
Train Accuracy:  94%
Test Accuracy:   85%
Precision (0):   90%
Recall (0):      79%
Precision (1):   82%
Recall (1):      91%  ← Most important for medical diagnosis
```

### Hyperparameters

```python
RandomForestClassifier(
    n_estimators=100,
    max_depth=5,
    min_samples_split=10,
    min_samples_leaf=5,
    max_features='sqrt',
    random_state=42
)
```

### Feature Importance

| Rank | Feature | Importance |
|------|---------|------------|
| 1 | cp (Chest Pain) | 0.174 |
| 2 | ca (Major Vessels) | 0.152 |
| 3 | thal (Thalassemia) | 0.149 |
| 4 | oldpeak (ST Depression) | 0.133 |
| 5 | thalach (Max Heart Rate) | 0.109 |

> **Key Insight:** Chest pain type is the strongest predictor of heart disease!

---

## ☁️ Azure Services Used

| Service | Purpose | Cost |
|---------|---------|------|
| Azure Blob Storage | Raw data & predictions storage | Free (5GB) |
| Azure Machine Learning | Model training & evaluation | Free tier |
| Azure Data Factory | ETL pipeline automation | Free (5 runs/month) |
| Azure SQL Database | Predictions storage | Free (32GB lifetime) |
| Power BI Desktop | Dashboard visualization | Completely Free |

---

## 📁 Project Structure

```
azure-heart-disease-ml/
│
├── 📓 heart_model.ipynb        # Main ML notebook (Azure ML Studio)
├── 📊 heart.csv                # Raw dataset (Kaggle)
├── 📈 predictions.csv          # ML model predictions output
├── 🗄️ create_table.sql         # SQL table creation script
├── 📊 feature_importance.png   # Feature importance chart
└── 📖 README.md                # Project documentation
```

---

## 🚀 How to Run

### Step 1 — Setup Azure Resources
```
1. Create Resource Group: heart-disease-rg
2. Create Storage Account: heartdiseasestorage
3. Create Azure ML Workspace: heart-disease-ml
4. Create Azure SQL Database: heartdb
5. Create Azure Data Factory: heart-adf
```

### Step 2 — Upload Dataset
```
1. Download heart.csv from Kaggle
2. Upload to Azure Blob Storage (raw-data container)
```

### Step 3 — Train ML Model
```
1. Open Azure ML Studio
2. Create Compute Instance (Standard_DS11_v2)
3. Upload heart_model.ipynb
4. Run all cells
5. predictions.csv will be generated
```

### Step 4 — Run ETL Pipeline
```
1. Upload predictions.csv to Blob Storage
2. Run ADF Pipeline (HeartPredictionsPipeline)
3. Verify data in SQL Database
```

### Step 5 — View Dashboard
```
1. Open Power BI Desktop
2. Connect to Azure SQL Database
3. Load HeartPredictions table
4. Build charts and publish to app.powerbi.com
```

---

## 📈 Sample Predictions

| Age | Chest Pain | Risk Label | Probability |
|-----|-----------|------------|-------------|
| 62 | Type 0 | 🔴 High Risk | 83.9% |
| 53 | Type 0 | 🔴 High Risk | 88.8% |
| 55 | Type 0 | 🟢 Low Risk | 4.2% |
| 50 | Type 0 | 🔴 High Risk | 93.6% |
| 48 | Type 0 | 🟢 Low Risk | 11.1% |

---

## 🛠️ Tech Stack

- **Cloud Platform:** Microsoft Azure
- **ML Framework:** Scikit-learn
- **Model:** Random Forest Classifier
- **Language:** Python 3.10
- **Database:** Azure SQL Database
- **ETL:** Azure Data Factory
- **Visualization:** Power BI
- **Storage:** Azure Blob Storage

---

## 👩‍💻 Author

**Urooj**
Iqra University, Karachi
MS Data Science Student

---

## 📄 License

This project is for educational purposes only.
```

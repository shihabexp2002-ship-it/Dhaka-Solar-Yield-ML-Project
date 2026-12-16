# Solar Power Yield Classification and Prediction for Dhaka City

**Course:** EEE-436 — Machine Learning (Section 01, Fall 2026)  
**Department:** Electrical and Electronic Engineering (EEE), East West University  
**Instructor:** Dr. Fakir Mashuque Alamgir  
**Repository:** https://github.com/shihabexp2002-ship-it/Dhaka-Solar-Yield-ML-Project

---

## 1. Project Overview
This project builds a leakage-free, two-stage machine learning pipeline to forecast next-day daily solar irradiance (`y(t+1)`, in `kW-hr/m²/day`) and classify daily operational solar yield tiers (**Low Yield**, **Moderate Yield**, **High Yield**) for **Dhaka City** (23.8103°N, 90.4125°E).

- **Stage 1 (Regression):** Predicts tomorrow's exact daily solar irradiance using historical weather and engineered time/calendar features.
- **Stage 2 (Classification):** Maps continuous irradiance predictions into three operational yield tiers using thresholds derived strictly from the training set (`Low < 4.0558`, `Moderate: 4.0558–5.0849`, `High > 5.0849 kW-hr/m²/day`).

---

## 2. Dataset & Provenance
- **Source:** NASA Langley Research Center (LaRC) POWER Project (Renewable Energy Community Daily Meteorological Data)
- **Time Span:** January 1, 2010 to December 31, 2023 (5,113 daily records; 5,106 usable rows after lag/rolling window alignment from January 7, 2010 to December 30, 2023)
- **Raw Variables:**
  - `ALLSKY_SFC_SW_DWN` (`kW-hr/m²/day`): All-sky surface shortwave downward irradiance (CERES SYN1deg, 1° × 1° grid)
  - `CLRSKY_SFC_SW_DWN` (`kW-hr/m²/day`): Clear-sky surface shortwave downward irradiance (CERES SYN1deg, 1° × 1° grid)
  - `T2M` (`°C`): Daily average temperature at 2 meters (MERRA-2, 0.5° × 0.625° grid)
  - `RH2M` (`%`): Daily average relative humidity at 2 meters (MERRA-2, 0.5° × 0.625° grid)

---

## 3. Chronological Split & Methodology
To prevent data leakage, records were split strictly in chronological order:
- **Training Set (2010–2019):** 3,646 samples (`2010-01-07` to `2019-12-31`) — used for 5-fold `TimeSeriesSplit` cross-validation and `GridSearchCV` hyperparameter tuning.
- **Validation Set (2020–2021):** 731 samples (`2020-01-01` to `2021-12-31`) — used for final model selection before touching the test set.
- **Held-Out Test Set (2022–2023):** 729 samples (`2022-01-01` to `2023-12-30`) — evaluated once after retraining models on the combined `2010–2021` window.

**Models Evaluated:**
- Persistence (Naive Baseline)
- Linear Regression (`StandardScaler` + `LinearRegression`)
- Support Vector Regression — Default & Tuned (`StandardScaler` + `SVR(kernel='rbf')`)
- Random Forest Regressor — Default & Tuned (`n_estimators=200`, `max_depth=16`, `min_samples_leaf=10`, `max_features=0.7`)

---

## 4. Key Results (Held-Out Test Set: 2022–2023)
- Adding 15 engineered features (Clearness Index, cyclical month/day-of-year features, lag features, and backward rolling statistics) on top of the 4 raw features improved performance across models.
- **Tuned Random Forest** (selected via validation RMSE = `0.8864`) achieved a **Test RMSE of `0.9071`** (an **11.5% reduction** compared to the Persistence baseline `Test RMSE = 1.0249`), slightly outperforming Linear Regression (`0.9131`), with **62.96% tier accuracy** and **Macro F1 = `0.6323`**.
- **Default SVR** achieved `Test RMSE = 0.8985` and `Macro F1 = 0.6623` on the 2022–2023 test set.
- Forecast accuracy is highest in dry winter months (e.g., December `RMSE = 0.4907`) and most challenged during sudden monsoon storm transitions (e.g., June `RMSE = 1.3293`).

---

## 5. Repository Contents
- `Dhaka_Solar_Yield_ML_Project.ipynb`: End-to-end Python notebook covering data checks, EDA, feature engineering, model tuning, evaluation, and error analysis.
- `Dhaka_Solar_Weather_Dataset_2010_2023 (1).xlsx`: Daily NASA POWER dataset for Dhaka (2010–2023).
- `MATLAAB_Code.m`: MATLAB script generating comparative bar visualizations.
- `01_eda_histograms.png` – `08_monthly_error_analysis.png` & MATLAB figure PNGs: Exploratory and evaluation plots included in the report.
- `README.md`: Project documentation.
- `requirements.txt`: Python package dependencies.

---

## 6. How to Run
1. Install Python dependencies:
   ```bash
   pip install -r requirements.txt

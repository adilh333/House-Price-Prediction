# Portfolio 3: Predictive Modeling for Property Prices

## Overview
This project implements a comprehensive machine learning solution for predicting property prices using the CRISP-DM (Cross-Industry Standard Process for Data Mining) methodology. The project demonstrates the application of multiple machine learning algorithms including Support Vector Regression (SVR), Random Forest, Decision Trees, and XGBoost to predict housing prices based on various property features.

## Author
**Adil Hussain**

## Project Structure
```
Portfolio 3/
├── README.md                           # Project documentation
├── Portfolio 3 Complete.Rmd           # Main analysis notebook
├── Portfolio 3.Rproj                  # R Project file
├── Housing Data_Same Region.csv       # Original dataset
├── housing_opt_data.csv               # Cleaned and optimized dataset
├── final_xgb_model.model              # Trained XGBoost model
├── Data Cleaning.R                    # Data preprocessing script
├── SVR Implementation.R               # SVR model implementation
├── Random Forest Implementation.R     # Random Forest implementation
├── Decision Tree Model.R              # Decision Tree implementation
├── Optimized Model.R                  # Model optimization script
└── Output Files/
    ├── SVR Predictions                # SVR prediction results
    ├── RF predictions                 # Random Forest predictions
    ├── Tree Predictions               # Decision Tree predictions
    ├── actual vs predictions          # Model comparison plots
    └── Randome forest plotting        # Random Forest visualization
```

## Dataset Description
The project uses a comprehensive housing dataset containing the following features:
- **Price**: Property sale price (target variable)
- **LandArea**: Total land area of the property
- **TotLvgArea**: Total living area
- **SpecFeatVal**: Value of special features
- **RailDist**: Distance to nearest railway
- **OceanDist**: Distance to ocean
- **WaterDist**: Distance to water bodies
- **CntrDist**: Distance to city center
- **SubCntrDist**: Distance to sub-center
- **HwyDist**: Distance to highway
- **Age**: Property age
- **StructureQuality**: Quality rating of the structure
- **MonthSold**: Month when property was sold

## Methodology

### 1. Business Understanding and Data Understanding
- Data loading and initial exploration
- Data type conversion and cleaning
- Outlier detection and removal using Z-score method
- Missing value analysis and handling
- Data visualization for understanding distributions

### 2. Feature Engineering and Data Preparation
- Creation of derived features:
  - `PropertyAge`: Calculated as 2025 - Age
  - `PRICE_PER_SQFT`: Price per square foot ratio
- Data splitting: 80% training, 20% testing
- Feature scaling and normalization

### 3. Model Training and Evaluation
Four different machine learning models were implemented and compared:

#### Support Vector Regression (SVR)
- Kernel: Radial Basis Function
- Parameters: cost=10, gamma=0.1
- Performance: Evaluated using RMSE

#### Random Forest
- Number of trees: 100
- Feature importance analysis included
- Performance: Evaluated using RMSE

#### Decision Tree
- Method: Anova (for regression)
- Performance: Evaluated using RMSE

#### XGBoost
- Objective: reg:squarederror
- Learning rate: 0.1
- Max depth: 6
- Number of rounds: 100
- Performance: Evaluated using RMSE

### 4. Model Comparison and Selection
The models were compared based on Root Mean Square Error (RMSE) on the test dataset. XGBoost was selected as the final model due to its superior performance.

## Key Features

### Data Preprocessing
- Comprehensive data cleaning pipeline
- Outlier detection and removal
- Feature engineering for improved model performance
- Proper train-test split for unbiased evaluation

### Model Implementation
- Multiple algorithm comparison
- Hyperparameter tuning
- Cross-validation techniques
- Feature importance analysis

### Visualization
- Distribution plots for data understanding
- Model performance comparison charts
- Feature importance visualizations
- Actual vs. predicted price scatter plots

## Results
The project successfully demonstrates:
- Effective data preprocessing and feature engineering
- Implementation of multiple machine learning algorithms
- Comprehensive model evaluation and comparison
- Practical application for property price prediction

## Usage

### Prerequisites
```r
# Required R packages
library(tidyverse)
library(ggplot2)
library(dplyr)
library(caret)
library(randomForest)
library(e1071)
library(data.table)
library(rpart)
library(xgboost)
```

### Running the Analysis
1. Open `Portfolio 3 Complete.Rmd` in RStudio
2. Install required packages if not already installed
3. Run the R Markdown file to execute the complete analysis
4. View the generated HTML report for detailed results

### Making Predictions
The trained XGBoost model can be used to predict property prices for new data:
```r
# Load the saved model
loaded_model <- xgb.load("final_xgb_model.model")

# Prepare new data with the same feature structure
# Use the prediction code from the notebook
```

## Technical Details
- **Language**: R
- **IDE**: RStudio
- **Data Format**: CSV
- **Model Persistence**: XGBoost binary format (.model)
- **Output Format**: HTML report via R Markdown

## Files Description
- `Portfolio 3 Complete.Rmd`: Main analysis notebook containing the complete workflow
- `Data Cleaning.R`: Standalone data preprocessing script
- Individual model files: Separate implementations for each algorithm
- Output files: Generated predictions and visualizations for each model

## Future Enhancements
- Hyperparameter optimization for all models
- Feature selection techniques
- Ensemble methods combining multiple models
- Real-time prediction API development
- Interactive dashboard for model exploration

## License
This project is part of a portfolio demonstration and is available for educational purposes.

## Contact
For questions or collaboration opportunities, please contact Adil Hussain.

---
*This project demonstrates proficiency in machine learning, data science, and the CRISP-DM methodology for solving real-world predictive modeling problems.*

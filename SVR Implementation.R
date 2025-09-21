library(ggplot2)
library(dplyr)
library(randomForest)  
library(e1071)
library(tidyverse)
library(caret)

rm(list = ls())   # Clear all objects
gc()              # Garbage collection (frees up memory)

housing_New1 <- read.csv("Housing_opt_data.csv", header = FALSE)
colnames(housing_New1) <- c("Price", "LandArea", 
                            "TotLvgArea", "SpecFeatVal", "RailDist", "OceanDist", 
                            "WaterDist", "CntrDist", "SubCntrDist", "HwyDist", 
                            "Age", "StructureQuality", "MonthSold", "propertyAge", "Price_pr_sqft")

#converting datatype into numeric
housing_New1[] <- lapply(housing_New1, function(x) as.numeric(as.character(x)))

#check NAs
sum(is.na(housing_New1))

#handle NAs
housing_Cleaned <- na.omit(housing_New1)
sum(is.na(housing_Cleaned))

normalize <- function(x) {
  return((x - min(x, na.rm = TRUE)) / (max(x, na.rm = TRUE) - min(x, na.rm = TRUE)))
}

housing_Cleaned <- housing_Cleaned %>%
  mutate(across(where(is.numeric), normalize))


# Split data into training (80%) and testing (20%) sets
train_index <- createDataPartition(housing_Cleaned$Price, p = 0.8, list = FALSE)
train_data <- housing_Cleaned[train_index, ]
test_data <- housing_Cleaned[-train_index, ]

X_train <- train_data %>% select(-Price)
y_train <- train_data$Price
X_test <- test_data %>% select(-Price)
y_test <- test_data$Price

#Implementing SVR MODEL
svr_model <- svm(y_train ~ ., data = X_train, kernel = "radial", cost = 10, gamma = 0.1)

# Make predictions
svr_predictions <- predict(svr_model, X_test)

# Evaluate performance (RMSE)
svr_rmse <- sqrt(mean((expm1(svr_predictions) - expm1(y_test))^2))
print(paste("SVR RMSE:", svr_rmse))


predicted_prices <- expm1(svr_predictions)
actual_prices <- expm1(y_test)

svr_rmse_dollars <- sqrt(mean((predicted_prices - actual_prices)^2))

print(paste("SVR RMSE in dollars:", format(round(svr_rmse_dollars, 2), big.mark = ",")))


head(y_test)

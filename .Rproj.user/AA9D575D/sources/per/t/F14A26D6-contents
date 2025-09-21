library(ggplot2)
library(dplyr)
library(randomForest)  
library(e1071)
library(tidyverse)
library(caret)
library(rpart)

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

# Split data into training (80%) and testing (20%) sets
train_index <- createDataPartition(housing_Cleaned$Price, p = 0.8, list = FALSE)
train_data <- housing_Cleaned[train_index, ]
test_data <- housing_Cleaned[-train_index, ]

# Train a Decision Tree model
tree_model <- rpart(Price ~ ., data = train_data, method = "anova")

# Make predictions
tree_predictions <- predict(tree_model, test_data)

# Evaluate performance (RMSE)
tree_rmse <- sqrt(mean((tree_predictions - test_data$Price)^2))
print(paste("Decision Tree RMSE:", tree_rmse))
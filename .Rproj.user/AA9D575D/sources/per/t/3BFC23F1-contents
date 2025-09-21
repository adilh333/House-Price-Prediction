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

#Implementing SVR MODEL
svr_model <- svm(Price~., data = train_data, kernel = "radial", cost = 10, gamma = 0.1)

# Make predictions
svr_predictions <- predict(svr_model, test_data)


# Create a data frame for the input data
input_data <- data.frame(
  LandArea = 9375,
  TotLvgArea = 1493,
  SpecFeatVal = 11668,
  RailDist = 2081.8, 
  OceanDist = 13043.8,
  WaterDist = 51.5,
  CntrDist = 43481.7,
  SubCntrDist = 38542.0,
  HwyDist = 15623.3,
  Age = 56,
  StructureQuality = 3,
  MonthSold = 4,
  propertyAge = 1969,
  Price_pr_sqft = 167.44809
)

# Predict using the SVR model
predicted_price <- predict(svr_model, input_data)

# Print the predicted price
print(paste("Predicted Price:", round(predicted_price, 2)))



summary(svr_predictions)


# Load ggplot2 for better visuals
library(ggplot2)

# Create a dataframe for plotting
comparison_df <- data.frame(
  Actual = test_data$Price,
  Predicted = svr_predictions
)

# Create the plot
ggplot(comparison_df, aes(x = Actual, y = Predicted)) +
  geom_point(color = "steelblue", alpha = 0.6, size = 2) +
  geom_abline(slope = 1, intercept = 0, color = "red", linetype = "dashed", size = 1) +
  labs(
    title = "Actual vs Predicted House Prices",
    x = "Actual Price ($)",
    y = "Predicted Price ($)"
  ) +
  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.title = element_text(face = "bold")
  ) +
  scale_x_continuous(labels = scales::comma) +
  scale_y_continuous(labels = scales::comma)











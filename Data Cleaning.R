library(tidyverse)
library(ggplot2)
library(dplyr)
library(randomForest)  
library(e1071)
library(data.table)


# Load the dataset
housing_data <- read.csv("Housing Data_Same Region.csv", header = FALSE)
housing_Op <- as.data.table(housing_data)

# Assign column names (based on your dataset structure)
colnames(housing_Op) <- c("Latitude", "Longitude", "ParcelNo", "Price", "LandArea", 
                            "TotLvgArea", "SpecFeatVal", "RailDist", "OceanDist", 
                            "WaterDist", "CntrDist", "SubCntrDist", "HwyDist", 
                            "Age", "AvNo60Plus", "StructureQuality", "MonthSold")

#removing unwanted colomns Latitude, longitude and Parcelno
housing_New <- housing_Op %>%
  select(-ParcelNo, -Latitude, -Longitude, -AvNo60Plus)

#checking for NAs
colSums(is.na(housing_New))

#converting datatype into numeric
housing_New$Price <- gsub("[+,]", "", housing_New$Price)   # remove $ and ,
housing_New$Price <- as.numeric(housing_New$Price)

#feature engineering
#converting datatype and adding new colomn
housing_New$Age <- as.numeric(housing_New$Age)
housing_New$PopertyAge <- 2025 - housing_New$Age 

#converting datatype and adding new colomn
housing_New$TotLvgArea <- as.numeric(housing_New$TotLvgArea)
housing_New$PRICE_PER_SQFT <- housing_New$Price / housing_New$TotLvgArea

# Visualize outliers using boxplots
boxplot(housing_New$Price, main = "Boxplot of Property Prices", ylab = "Price")

# Remove extreme outliers (e.g., prices beyond 99th percentile)
price_threshold <- quantile(housing_New$Price, 0.99, na.rm = TRUE)
housing_New <- housing_New %>%
  filter(Price <= price_threshold)

#Histogram – shows the distribution
hist(housing_New$Price, breaks = 50, col = "skyblue", main = "Sale Price Distribution")

#Scatter Plot – for spotting outliers in context
plot(housing_New$TotLvgArea, housing_New$Price,
     main = "Living Area vs Sale Price",
     xlab = "Total Living Area", ylab = "Sale Price")

#outlier detecting by using z-score method
z_scores <- scale(housing_New$Price)
outliers <- which(abs(z_scores) > 3)  # Z-score threshold = 3
length(outliers)  # Number of outliers

#Data Preprocessing
# Check for missing values
sum(is.na(housing_New))

write.csv(housing_New, 'housing_opt_data.csv', row.names = FALSE)



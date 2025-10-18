# Load the necessary libraries
library(C50)
library(rpart)
library(caret)
library(dplyr)
library(rattle)

# Load the data
housing.df <- read.csv("WestRoxburyCat.csv")

# Removing the total value and tax from the data
housing.df <- housing.df %>% select(-TOTAL.VALUE, -TAX)

# Convert character columns to factor
housing.df$REMODEL <- as.factor(housing.df$REMODEL)

# Convert target variable to factor for classification
housing.df$CAT.VALUE <- as.factor(housing.df$CAT.VALUE)

# Set seed for reproducibility
set.seed(2001)

# Create 70% training and 30% testing partitions
train_index <- createDataPartition(housing.df$CAT.VALUE, p = 0.7, list = FALSE)
train <- housing.df[train_index, ]
test <- housing.df[-train_index, ]

# Percentage of houses in the orginial data >= $500K
percentage_OG <- sum(housing.df$CAT.VALUE == 1)/nrow(housing.df) * 100

# Display Percentage
percentage_OG

# Percentage of houses in the training data >= $500K
percentage_train <- sum(train$CAT.VALUE == 1)/nrow(train) * 100

# Display Percentage
percentage_train

# Percentage of houses in the testing data >= $500K
percentage_test <- sum(test$CAT.VALUE == 1)/nrow(test) * 100

# Display Percentage
percentage_test


# Training C5.0 classification tree
c50_model <- C5.0(CAT.VALUE ~ ., data = train)
summary(c50_model)

plot(c50_model)
# Number of classification rules 
c50_model$size

# Evaluate model performance on test set
pred_c50 <- predict(c50_model, test)
conf_matrix_c50 <- confusionMatrix(pred_c50, test$CAT.VALUE, positive = "1")
conf_matrix_c50

# Creating another model with rpart
rpart_model <- rpart(CAT.VALUE ~ ., data = train, method = "class")

fancyRpartPlot(rpart_model, tweak = 1.4)

pred_rpart <- predict(rpart_model, test, type = "class")
conf_matrix_rpart <- confusionMatrix(pred_rpart, test$CAT.VALUE, positive = "1")
conf_matrix_rpart

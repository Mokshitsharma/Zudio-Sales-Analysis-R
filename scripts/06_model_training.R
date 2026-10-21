# =====================================================
# Zudio Sales Analytics Project
# 06 - Model Training
# =====================================================

# Load packages
source("../requirements.R")

# -----------------------------------------------------
# Load dataset
# -----------------------------------------------------

zudio_data <- readRDS("../data/processed/featured_zudio_sales.rds")

cat("Dataset loaded for model training.\n")

# -----------------------------------------------------
# Define Target Variable
# -----------------------------------------------------

# We will predict revenue
if(!"revenue" %in% colnames(zudio_data)){
  stop("Revenue column not found.")
}

# -----------------------------------------------------
# Select Features for Modeling
# -----------------------------------------------------

model_data <- zudio_data %>%
  select(revenue, price, quantity, profit, month, quarter)

# Remove rows with missing values
model_data <- na.omit(model_data)

# -----------------------------------------------------
# Train Test Split
# -----------------------------------------------------

set.seed(123)

train_index <- caret::createDataPartition(
  model_data$revenue,
  p = 0.8,
  list = FALSE
)

train_data <- model_data[train_index, ]
test_data  <- model_data[-train_index, ]

cat("Train and test split completed.\n")

# -----------------------------------------------------
# Linear Regression Model
# -----------------------------------------------------

lm_model <- lm(
  revenue ~ .,
  data = train_data
)

cat("Linear Regression model trained.\n")

# Save model
saveRDS(lm_model, "../models/linear_regression_model.rds")

# -----------------------------------------------------
# Random Forest Model
# -----------------------------------------------------

rf_model <- randomForest(
  revenue ~ .,
  data = train_data,
  ntree = 200,
  importance = TRUE
)

cat("Random Forest model trained.\n")

saveRDS(rf_model, "../models/random_forest_model.rds")

# -----------------------------------------------------
# XGBoost Model
# -----------------------------------------------------

# Prepare data for XGBoost
train_matrix <- model.matrix(revenue ~ . -1, data = train_data)
test_matrix  <- model.matrix(revenue ~ . -1, data = test_data)

train_label <- train_data$revenue

dtrain <- xgboost::xgb.DMatrix(
  data = train_matrix,
  label = train_label
)

xgb_model <- xgboost::xgboost(
  data = dtrain,
  nrounds = 100,
  objective = "reg:squarederror",
  verbose = 0
)

cat("XGBoost model trained.\n")

saveRDS(xgb_model, "../models/xgboost_model.rds")

# -----------------------------------------------------
# Save Test Data for Evaluation
# -----------------------------------------------------

saveRDS(test_data, "../data/processed/test_data.rds")

cat("Models saved successfully.\n")
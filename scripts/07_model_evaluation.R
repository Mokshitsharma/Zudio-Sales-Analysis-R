# =====================================================
# Zudio Sales Analytics Project
# 07 - Model Evaluation
# =====================================================

# Load required packages
source("../requirements.R")

# -----------------------------------------------------
# Load Test Dataset
# -----------------------------------------------------

test_data <- readRDS("../data/processed/test_data.rds")

# -----------------------------------------------------
# Load Trained Models
# -----------------------------------------------------

lm_model  <- readRDS("../models/linear_regression_model.rds")
rf_model  <- readRDS("../models/random_forest_model.rds")
xgb_model <- readRDS("../models/xgboost_model.rds")

cat("Models loaded successfully.\n")

# -----------------------------------------------------
# Actual Values
# -----------------------------------------------------

actual_values <- test_data$revenue

# -----------------------------------------------------
# Linear Regression Predictions
# -----------------------------------------------------

lm_predictions <- predict(
  lm_model,
  newdata = test_data
)

# -----------------------------------------------------
# Random Forest Predictions
# -----------------------------------------------------

rf_predictions <- predict(
  rf_model,
  newdata = test_data
)

# -----------------------------------------------------
# XGBoost Predictions
# -----------------------------------------------------

test_matrix <- model.matrix(revenue ~ . -1, data = test_data)

xgb_predictions <- predict(
  xgb_model,
  newdata = test_matrix
)

# -----------------------------------------------------
# Evaluation Metrics Function
# -----------------------------------------------------

evaluate_model <- function(actual, predicted) {

  rmse <- Metrics::rmse(actual, predicted)
  mae  <- Metrics::mae(actual, predicted)
  r2   <- cor(actual, predicted)^2

  return(
    data.frame(
      RMSE = rmse,
      MAE  = mae,
      R2   = r2
    )
  )
}

# -----------------------------------------------------
# Evaluate Models
# -----------------------------------------------------

lm_results  <- evaluate_model(actual_values, lm_predictions)
rf_results  <- evaluate_model(actual_values, rf_predictions)
xgb_results <- evaluate_model(actual_values, xgb_predictions)

# -----------------------------------------------------
# Combine Results
# -----------------------------------------------------

model_performance <- rbind(
  cbind(Model = "Linear Regression", lm_results),
  cbind(Model = "Random Forest", rf_results),
  cbind(Model = "XGBoost", xgb_results)
)

cat("\nModel Performance Comparison:\n")
print(model_performance)

# -----------------------------------------------------
# Save Results
# -----------------------------------------------------

write.csv(
  model_performance,
  "../outputs/reports/model_performance.csv",
  row.names = FALSE
)

cat("\nModel performance report saved.\n")

# -----------------------------------------------------
# Feature Importance (Random Forest)
# -----------------------------------------------------

importance_values <- randomForest::importance(rf_model)

importance_df <- data.frame(
  Feature = rownames(importance_values),
  Importance = importance_values[,1]
)

importance_df <- importance_df[order(-importance_df$Importance),]

cat("\nTop Important Features (Random Forest):\n")
print(importance_df)

write.csv(
  importance_df,
  "../outputs/reports/feature_importance.csv",
  row.names = FALSE
)

cat("\nFeature importance saved.\n")
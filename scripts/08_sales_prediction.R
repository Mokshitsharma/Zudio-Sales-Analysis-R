# =====================================================
# Zudio Sales Analytics Project
# 08 - Sales Prediction Pipeline
# =====================================================

# Load packages
source("../requirements.R")

# -----------------------------------------------------
# Load Best Model (XGBoost)
# -----------------------------------------------------

xgb_model <- readRDS("../models/xgboost_model.rds")

cat("XGBoost model loaded successfully.\n")

# -----------------------------------------------------
# Example Input Data
# -----------------------------------------------------

# New sales scenario
new_data <- data.frame(
  price = c(799, 499, 1299),
  quantity = c(2, 1, 3),
  profit = c(150, 80, 250),
  month = c(6, 11, 12),
  quarter = c(2, 4, 4)
)

cat("\nInput Data:\n")
print(new_data)

# -----------------------------------------------------
# Convert Input to Model Matrix
# -----------------------------------------------------

prediction_matrix <- model.matrix(~ . -1, data = new_data)

# -----------------------------------------------------
# Predict Revenue
# -----------------------------------------------------

predicted_revenue <- predict(
  xgb_model,
  newdata = prediction_matrix
)

# -----------------------------------------------------
# Combine Input + Prediction
# -----------------------------------------------------

prediction_results <- new_data

prediction_results$predicted_revenue <- predicted_revenue

cat("\nPredicted Sales Revenue:\n")
print(prediction_results)

# -----------------------------------------------------
# Save Predictions
# -----------------------------------------------------

write.csv(
  prediction_results,
  "../outputs/reports/sales_predictions.csv",
  row.names = FALSE
)

cat("\nPredictions saved to outputs/reports/sales_predictions.csv\n")
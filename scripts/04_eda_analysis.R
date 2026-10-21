# =====================================================
# Zudio Sales Analytics Project
# 04 - Exploratory Data Analysis (EDA)
# =====================================================

# Load packages
source("../requirements.R")

# -----------------------------------------------------
# Load dataset
# -----------------------------------------------------

zudio_data <- readRDS("../data/processed/featured_zudio_sales.rds") # nolint

cat("Feature engineered dataset loaded for EDA.\n")

# -----------------------------------------------------
# Basic Dataset Overview
# -----------------------------------------------------

cat("\nDataset Dimensions:\n")
print(dim(zudio_data))

cat("\nColumn Names:\n")
print(colnames(zudio_data))

cat("\nData Structure:\n")
str(zudio_data)

cat("\nSummary Statistics:\n")
summary(zudio_data)

# -----------------------------------------------------
# Category-wise Sales
# -----------------------------------------------------

if("category" %in% colnames(zudio_data)) {

  category_sales <- zudio_data %>%
    group_by(category) %>%
    summarise(
      total_revenue = sum(revenue, na.rm = TRUE),
      total_orders = n()
    ) %>%
    arrange(desc(total_revenue))

  cat("\nTop Categories by Revenue:\n")
  print(category_sales)

}

# -----------------------------------------------------
# State-wise Sales
# -----------------------------------------------------

if("state" %in% colnames(zudio_data)) {

  state_sales <- zudio_data %>%
    group_by(state) %>%
    summarise(
      total_revenue = sum(revenue, na.rm = TRUE),
      total_orders = n()
    ) %>%
    arrange(desc(total_revenue))

  cat("\nState-wise Revenue:\n")
  print(state_sales)

}

# -----------------------------------------------------
# Monthly Sales Trend
# -----------------------------------------------------

if("month_name" %in% colnames(zudio_data)) {

  monthly_sales <- zudio_data %>%
    group_by(month_name) %>%
    summarise(
      monthly_revenue = sum(revenue, na.rm = TRUE)
    )

  cat("\nMonthly Sales Trend:\n")
  print(monthly_sales)

}

# -----------------------------------------------------
# Profit Analysis
# -----------------------------------------------------

if("profit" %in% colnames(zudio_data)) {

  profit_summary <- zudio_data %>%
    summarise(
      total_profit = sum(profit, na.rm = TRUE),
      avg_profit = mean(profit, na.rm = TRUE),
      max_profit = max(profit, na.rm = TRUE)
    )

  cat("\nProfit Summary:\n")
  print(profit_summary)

}

# -----------------------------------------------------
# Quantity Segmentation Analysis
# -----------------------------------------------------

if("quantity_segment" %in% colnames(zudio_data)) {

  quantity_analysis <- zudio_data %>%
    group_by(quantity_segment) %>%
    summarise(
      orders = n(),
      total_revenue = sum(revenue, na.rm = TRUE)
    )

  cat("\nOrder Size Analysis:\n")
  print(quantity_analysis)

}

# -----------------------------------------------------
# Price Category Analysis
# -----------------------------------------------------

if("price_category" %in% colnames(zudio_data)) {

  price_analysis <- zudio_data %>%
    group_by(price_category) %>%
    summarise(
      orders = n(),
      total_revenue = sum(revenue, na.rm = TRUE)
    )

  cat("\nPrice Category Performance:\n")
  print(price_analysis)

}

# -----------------------------------------------------
# Correlation Analysis
# -----------------------------------------------------

numeric_data <- zudio_data %>%
  select(where(is.numeric))

if(ncol(numeric_data) > 1) {

  correlation_matrix <- cor(numeric_data, use = "complete.obs")

  cat("\nCorrelation Matrix:\n")
  print(correlation_matrix)

}

# -----------------------------------------------------
# Save EDA summary report
# -----------------------------------------------------

sink("../outputs/reports/eda_summary.txt")

cat("Zudio Sales EDA Report\n")
cat("======================\n\n")

cat("Dataset Size:\n")
print(dim(zudio_data))

cat("\nSummary Statistics:\n")
print(summary(zudio_data))

cat("\nCorrelation Matrix:\n")
print(cor(numeric_data, use = "complete.obs"))

sink()

cat("\nEDA report saved successfully.\n")
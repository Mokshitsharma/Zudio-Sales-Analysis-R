# =====================================================
# Zudio Sales Analytics Project
# 03 - Feature Engineering
# =====================================================

# Load required packages
source("../requirements.R")

# -----------------------------------------------------
# Load cleaned dataset
# -----------------------------------------------------

zudio_data <- readRDS("../data/processed/cleaned_zudio_sales.rds") # nolint

cat("Cleaned dataset loaded for feature engineering.\n")

# -----------------------------------------------------
# Create Revenue Feature
# -----------------------------------------------------

# If price and quantity exist
if(all(c("price","quantity") %in% colnames(zudio_data))) {
  
  zudio_data <- zudio_data %>%
    mutate(revenue = price * quantity)
  
  cat("Revenue feature created.\n")
}

# -----------------------------------------------------
# Profit Margin Feature
# -----------------------------------------------------

if(all(c("sales","profit") %in% colnames(zudio_data))) {
  
  zudio_data <- zudio_data %>%
    mutate(profit_margin = profit / sales)
  
  cat("Profit margin feature created.\n")
}

# -----------------------------------------------------
# Date Based Features
# -----------------------------------------------------

if("order_date" %in% colnames(zudio_data)) {
  
  zudio_data <- zudio_data %>%
    mutate(
      year = lubridate::year(order_date),
      month = lubridate::month(order_date),
      month_name = lubridate::month(order_date, label = TRUE),
      day = lubridate::day(order_date),
      weekday = lubridate::wday(order_date, label = TRUE),
      quarter = lubridate::quarter(order_date)
    )
  
  cat("Date features created.\n")
}

# -----------------------------------------------------
# High / Low Price Category
# -----------------------------------------------------

if("price" %in% colnames(zudio_data)) {
  
  median_price <- median(zudio_data$price, na.rm = TRUE)
  
  zudio_data <- zudio_data %>%
    mutate(
      price_category = ifelse(price > median_price, "High Price", "Low Price")
    )
  
  zudio_data$price_category <- as.factor(zudio_data$price_category)
  
  cat("Price category feature created.\n")
}

# -----------------------------------------------------
# Quantity Segmentation
# -----------------------------------------------------

if("quantity" %in% colnames(zudio_data)) {
  
  zudio_data <- zudio_data %>%
    mutate(
      quantity_segment = case_when(
        quantity == 1 ~ "Single",
        quantity <= 3 ~ "Small Order",
        quantity <= 6 ~ "Medium Order",
        TRUE ~ "Bulk Order"
      )
    )
  
  zudio_data$quantity_segment <- as.factor(zudio_data$quantity_segment)
  
  cat("Quantity segment feature created.\n")
}

# -----------------------------------------------------
# Convert engineered features to factor where needed
# -----------------------------------------------------

zudio_data <- zudio_data %>%
  mutate(
    month_name = as.factor(month_name),
    weekday = as.factor(weekday),
    quarter = as.factor(quarter)
  )

# -----------------------------------------------------
# Check final structure
# -----------------------------------------------------

cat("\nDataset structure after feature engineering:\n")
str(zudio_data)

# -----------------------------------------------------
# Save engineered dataset
# -----------------------------------------------------

write_csv(zudio_data, "../data/processed/featured_zudio_sales.csv")# nolint
saveRDS(zudio_data, "../data/processed/featured_zudio_sales.rds") # nolint

cat("\nFeature engineered dataset saved successfully.\n")
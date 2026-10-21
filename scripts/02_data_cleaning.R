# =====================================================
# Zudio Sales Analytics Project
# 02 - Data Cleaning
# =====================================================

# Load packages
source("../requirements.R")

# -----------------------------------------------------
# Load processed data
# -----------------------------------------------------

zudio_data <- readRDS("../data/processed/loaded_zudio_data.rds")# nolint

cat("Data Loaded for Cleaning\n")

# -----------------------------------------------------
# Standardize column names
# -----------------------------------------------------

zudio_data <- janitor::clean_names(zudio_data)

cat("\nColumn names standardized.\n")

# -----------------------------------------------------
# Remove duplicate rows
# -----------------------------------------------------

initial_rows <- nrow(zudio_data)

zudio_data <- zudio_data %>% distinct()

final_rows <- nrow(zudio_data)

cat("\nDuplicates removed:", initial_rows - final_rows, "\n")

# -----------------------------------------------------
# Handle missing values
# -----------------------------------------------------

missing_values <- colSums(is.na(zudio_data))

cat("\nMissing values before cleaning:\n")
print(missing_values)

# Replace numeric NA with median
zudio_data <- zudio_data %>%
  mutate(across(where(is.numeric),
                ~ifelse(is.na(.), median(., na.rm = TRUE), .)))

# Replace categorical NA with "Unknown"
zudio_data <- zudio_data %>%
  mutate(across(where(is.character),
                ~ifelse(is.na(.), "Unknown", .)))

cat("\nMissing values handled.\n")

# -----------------------------------------------------
# Convert data types
# -----------------------------------------------------

# Convert character columns to factor
zudio_data <- zudio_data %>%
  mutate(across(where(is.character), as.factor))

# Convert date column if present
if ("order_date" %in% colnames(zudio_data)) {
  zudio_data$order_date <- as.Date(zudio_data$order_date)
}

cat("\nData types converted.\n")

# -----------------------------------------------------
# Check dataset structure after cleaning
# -----------------------------------------------------

cat("\nUpdated Dataset Structure:\n")
str(zudio_data)

# -----------------------------------------------------
# Save cleaned dataset
# -----------------------------------------------------

write_csv(zudio_data, "../data/processed/cleaned_zudio_sales.csv")

saveRDS(zudio_data, "../data/processed/cleaned_zudio_sales.rds") # nolint

cat("\nCleaned dataset saved successfully.\n")
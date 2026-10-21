# =====================================================
# Zudio Sales Analytics Project
# 01 - Data Loading Script
# =====================================================

# Load required packages
source("../requirements.R") #nolint

# -----------------------------------------------------
# Define file path
# -----------------------------------------------------

data_path <- "../data/raw/Zudio_sales_data.csv" # nolint

# -----------------------------------------------------
# Check if file exists
# -----------------------------------------------------

if (!file.exists(data_path)) {
  stop("ERROR: Dataset not found in data/raw folder.")
}

# -----------------------------------------------------
# Load dataset
# -----------------------------------------------------

zudio_data <- read.csv(data_path, stringsAsFactors = FALSE)

# -----------------------------------------------------
# Basic dataset inspection
# -----------------------------------------------------

cat("Dataset Loaded Successfully\n")

cat("\nNumber of Rows:", nrow(zudio_data))
cat("\nNumber of Columns:", ncol(zudio_data), "\n")

cat("\nColumn Names:\n")
print(colnames(zudio_data))

cat("\nData Structure:\n")
str(zudio_data)

cat("\nSummary Statistics:\n")
summary(zudio_data)

# -----------------------------------------------------
# Check missing values
# -----------------------------------------------------

missing_values <- colSums(is.na(zudio_data))

cat("\nMissing Values Per Column:\n")
print(missing_values)

# -----------------------------------------------------
# Save loaded data object
# -----------------------------------------------------

saveRDS(zudio_data, "../data/processed/loaded_zudio_data.rds") # nolint

cat("\nData saved to processed folder.\n")
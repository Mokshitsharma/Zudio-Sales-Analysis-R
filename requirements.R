# =====================================================
# Zudio Sales Analytics Project
# Package Requirements
# =====================================================

required_packages <- c(
  
  # Data Manipulation
  "tidyverse",
  "dplyr",
  "tidyr",
  "data.table",
  
  # Data Visualization
  "ggplot2",
  "plotly",
  
  # Date Handling
  "lubridate",
  
  # Data Understanding
  "skimr",
  "janitor",
  
  # Correlation Analysis
  "corrplot",
  
  # Machine Learning
  "caret",
  "randomForest",
  "xgboost",
  
  # Model Evaluation
  "Metrics",
  
  # Time Series
  "forecast",
  
  # Saving Models
  "readr"
)

# Install missing packages
install_if_missing <- function(packages){
  
  installed <- packages %in% installed.packages()[,"Package"]
  
  if(any(!installed)){
    
    install.packages(packages[!installed])
    
  }
}

install_if_missing(required_packages)

# Load all libraries
lapply(required_packages, library, character.only = TRUE)

cat("All required packages installed and loaded successfully.\n")
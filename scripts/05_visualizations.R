# =====================================================
# Zudio Sales Analytics Project
# 05 - Data Visualizations
# =====================================================

# Load packages
source("../requirements.R")

# -----------------------------------------------------
# Load dataset
# -----------------------------------------------------

zudio_data <- readRDS("../data/processed/cleaned_zudio_sales.rds") # nolint

cat("Dataset loaded for visualization.\n")

# -----------------------------------------------------
# Sales by Category
# -----------------------------------------------------

if("category" %in% colnames(zudio_data)){

  category_sales <- zudio_data %>%
    group_by(category) %>%
    summarise(total_revenue = sum(revenue, na.rm = TRUE)) %>%
    arrange(desc(total_revenue))

  p1 <- ggplot(category_sales,
               aes(x = reorder(category, total_revenue),
                   y = total_revenue)) +
    geom_bar(stat="identity", fill="steelblue") +
    coord_flip() +
    labs(
      title="Sales by Category",
      x="Category",
      y="Total Revenue"
    ) +
    theme_minimal()

  ggsave("../outputs/plots/sales_by_category.png", p1, width=8, height=6) # nolint

}

# -----------------------------------------------------
# State-wise Sales
# -----------------------------------------------------

if("state" %in% colnames(zudio_data)){

  state_sales <- zudio_data %>%
    group_by(state) %>%
    summarise(total_revenue = sum(revenue, na.rm = TRUE)) %>%
    arrange(desc(total_revenue)) %>%
    head(10)

  p2 <- ggplot(state_sales,
               aes(x = reorder(state, total_revenue),
                   y = total_revenue)) +
    geom_bar(stat="identity", fill="darkgreen") +
    coord_flip() +
    labs(
      title="Top 10 States by Revenue",
      x="State",
      y="Revenue"
    ) +
    theme_minimal()

  ggsave("../outputs/plots/state_sales.png", p2, width=8, height=6)# nolint

}

# -----------------------------------------------------
# Monthly Sales Trend
# -----------------------------------------------------

if("month_name" %in% colnames(zudio_data)){

  monthly_sales <- zudio_data %>%
    group_by(month_name) %>%
    summarise(total_revenue = sum(revenue, na.rm = TRUE))

  p3 <- ggplot(monthly_sales,
               aes(x = month_name,
                   y = total_revenue,
                   group = 1)) +
    geom_line(size=1.2, color="blue") +
    geom_point(size=3) +
    labs(
      title="Monthly Sales Trend",
      x="Month",
      y="Revenue"
    ) +
    theme_minimal()

  ggsave("../outputs/plots/monthly_sales_trend.png", p3, width=8, height=6)# nolint

}

# -----------------------------------------------------
# Profit Distribution
# -----------------------------------------------------

if("profit" %in% colnames(zudio_data)){

  p4 <- ggplot(zudio_data,
               aes(x = profit)) +
    geom_histogram(bins=30, fill="purple", color="white") +
    labs(
      title="Profit Distribution",
      x="Profit",
      y="Frequency"
    ) +
    theme_minimal()

  ggsave("../outputs/plots/profit_distribution.png", p4, width=8, height=6)# nolint

}

# -----------------------------------------------------
# Correlation Heatmap
# -----------------------------------------------------

numeric_data <- zudio_data %>%
  select(where(is.numeric))

if(ncol(numeric_data) > 1){

  correlation_matrix <- cor(numeric_data, use="complete.obs")

  png("../outputs/plots/correlation_heatmap.png", width=800, height=800)# nolint

  corrplot(
    correlation_matrix,
    method="color",
    type="upper",
    tl.col="black",
    tl.srt=45
  )

  dev.off()

}

cat("All visualizations saved in outputs/plots folder.\n")
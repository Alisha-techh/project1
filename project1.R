# 🔧 Step 1: Install and load required packages
required_packages <- c("dplyr", "titanic")

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
  library(pkg, character.only = TRUE)
}

# ✅ Step 2: Choose and load a dataset

# Option 1: Load the built-in Iris dataset
df <- iris

# Option 2: Load Titanic dataset (uncomment to use)
# df <- titanic::titanic_train

# Option 3: Load your own CSV file (uncomment and provide file path)
# df <- read.csv("your_dataset.csv")

# 📊 Step 3: Explore the dataset

# Column names
cat("🔹 Column Names:\n")
print(names(df))
cat("\n")

# Dataset dimensions (rows and columns)
cat("🔹 Dataset Dimensions:\n")
cat(paste("Rows:", nrow(df), " Columns:", ncol(df)), "\n\n")

# Data types of each column
cat("🔹 Data Types:\n")
print(sapply(df, class))
cat("\n")

# Summary statistics
cat("🔹 Summary Statistics:\n")
print(summary(df))
cat("\n")

# Check for missing values
cat("🔹 Missing Values per Column:\n")
print(colSums(is.na(df)))
cat("\n")


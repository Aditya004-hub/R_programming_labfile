#8th April
# ================================
# Q1: Line Graph for Product Sales
# ================================
productA <- c(20, 35, 40, 55, 70, 90)
productB <- c(15, 25, 30, 45, 60, 80)
months1 <- 1:6

plot(months1, productA, type="l", col="blue", lty=1, lwd=2,
     xlab="Months", ylab="Sales",
     main="Q1: Sales Comparison of Product A and B")

lines(months1, productB, col="red", lty=2, lwd=2)

legend("topleft", legend=c("Product A", "Product B"),
       col=c("blue", "red"), lty=c(1,2), lwd=2)

# Pause between plots
readline("Press Enter to continue to Q2...")

# ================================
# Q2: Scatter Plot (Height vs Weight)
# ================================
height <- c(150, 152, 155, 160, 162, 165, 168, 170, 172, 175)
weight <- c(45, 47, 50, 55, 58, 60, 62, 65, 68, 70)

group <- c(rep("A",5), rep("B",5))

plot(height, weight,
     col=ifelse(group=="A","blue","red"),
     pch=ifelse(group=="A",16,17),
     xlab="Height (cm)", ylab="Weight (kg)",
     main="Q2: Height vs Weight")

legend("topleft", legend=c("Group A", "Group B"),
       col=c("blue","red"), pch=c(16,17))

readline("Press Enter to continue to Q3...")

# ================================
# Q3: Pie Chart (Sales Distribution)
# ================================
sales3 <- c(25, 30, 20, 25)
regions3 <- c("North", "South", "East", "West")
colors3 <- c("blue", "red", "green", "orange")

pie(sales3, labels=regions3, col=colors3,
    main="Q3: Sales Distribution")

legend("topright", legend=regions3, fill=colors3)

readline("Press Enter to continue to Q4...")

# ================================
# Q4: Monthly Temperature Line Chart
# ================================
months4 <- 1:12
temperature <- c(15, 18, 22, 28, 32, 35, 34, 33, 30, 25, 20, 16)

plot(months4, temperature, type="l",
     col="red", lty=2, lwd=2,
     xlab="Months", ylab="Temperature (°C)",
     main="Q4: Monthly Temperature Variation")

readline("Press Enter to continue to Q5...")

# ================================
# Q5: Bar Chart (Sales by Region)
# ================================
sales5 <- c(120, 150, 100, 130)
regions5 <- c("North", "South", "East", "West")
colors5 <- c("blue", "red", "green", "orange")

barplot(sales5, names.arg=regions5,
        col=colors5,
        xlab="Regions", ylab="Sales",
        main="Q5: Sales by Region")

legend("topright", legend=regions5, fill=colors5)

readline("Press Enter to continue to Q6...")

# ================================
# Q6: Box Plot (Class A vs Class B)
# ================================
classA <- c(65, 70, 75, 80, 85, 90)
classB <- c(60, 62, 68, 72, 78, 82)

boxplot(classA, classB,
        col=c("blue","red"),
        names=c("Class A","Class B"),
        main="Q6: Exam Scores Comparison",
        xlab="Class", ylab="Scores")

readline("Press Enter to continue to Q7...")

# ================================
# Q7: Scatter Plot (Male vs Female)
# ================================
gender <- c("Male","Male","Female","Female","Male",
            "Female","Male","Female","Male","Female")

plot(height, weight,
     col=ifelse(gender=="Male","blue","red"),
     pch=ifelse(gender=="Male",16,17),
     xlab="Height (cm)", ylab="Weight (kg)",
     main="Q7: Height vs Weight by Gender")

legend("topleft", legend=c("Male","Female"),
       col=c("blue","red"), pch=c(16,17))

readline("Press Enter to continue to Q8...")

# ================================
# Q8: Pie Chart with Legend
# ================================
sales8 <- c(25, 30, 20, 25)
regions8 <- c("North", "South", "East", "West")
colors8 <- c("blue", "red", "green", "orange")

pie(sales8, col=colors8,
    main="Q8: Quarterly Sales Distribution")

legend("topright", legend=regions8, fill=colors8)

# 16th April
# =====================================================
# 1. LOAD LIBRARIES
# =====================================================
library(ggplot2)
library(dplyr)
library(tidyr)
library(readxl)
library(jsonlite)

# =====================================================
# 2. LOAD DATASETS (Big Mart & Train)
# =====================================================
# Replace with your actual file paths
bigmart <- read.csv("C:/Users/pc/Downloads/bigmart.csv")
train <- read.csv("C:/Users/pc/Downloads/train.csv")

# =====================================================
# 3. EXPLORATORY DATA ANALYSIS (EDA)
# =====================================================
summary(bigmart)
str(bigmart)

summary(train)
str(train)

# =====================================================
# 4. DATA CLEANING
# =====================================================
# Check missing values
colSums(is.na(bigmart))

# Remove missing values
bigmart_clean <- na.omit(bigmart)

# Fill missing values using tidyr
bigmart <- bigmart %>%
  fill(everything(), .direction = "downup")

# =====================================================
# 5. UNIVARIATE ANALYSIS (BIG MART)
# =====================================================
# Histogram
ggplot(bigmart, aes(x = Item_Outlet_Sales)) +
  geom_histogram(fill="blue", bins=30) +
  ggtitle("Histogram of Sales")

# Boxplot
ggplot(bigmart, aes(y = Item_Outlet_Sales)) +
  geom_boxplot(fill="red") +
  ggtitle("Boxplot of Sales")

# =====================================================
# 6. BIVARIATE ANALYSIS (BIG MART)
# =====================================================
# Scatter Plot
ggplot(bigmart, aes(x = Item_MRP, y = Item_Outlet_Sales)) +
  geom_point(color="green") +
  ggtitle("MRP vs Sales")

# Bar Plot
ggplot(bigmart, aes(x = Item_Type, y = Item_Outlet_Sales)) +
  geom_bar(stat="identity", fill="orange") +
  theme(axis.text.x = element_text(angle=90)) +
  ggtitle("Sales by Item Type")

# =====================================================
# 7. TRAIN DATASET ANALYSIS
# =====================================================
# Univariate
ggplot(train, aes(x = Age)) +
  geom_histogram(fill="purple", bins=20)

# Bivariate
ggplot(train, aes(x = Age, y = Salary)) +
  geom_point(color="black")

# =====================================================
# 8. LINEAR MODEL (100 VARIABLES SIMULATION)
# =====================================================
# Create dummy dataset with 100 variables
set.seed(123)
data100 <- as.data.frame(matrix(runif(1000), ncol=100))
colnames(data100) <- paste0("X",1:100)

# Target variable
data100$Y <- rowSums(data100[,1:5]) + rnorm(10)

# Linear model
model100 <- lm(Y ~ ., data=data100)
summary(model100)

# =====================================================
# 9. IMPORT / EXPORT DATA
# =====================================================
# CSV
write.csv(bigmart, "C:/Users/pc/Downloads/output.csv", row.names=FALSE)
data_csv <- read.csv("C:/Users/pc/Downloads/output.csv")

# Excel
# data_excel <- read_excel("C:/Users/pc/Downloads/file.xlsx")

# JSON
write_json(bigmart, "C:/Users/pc/Downloads/data.json")
data_json <- fromJSON("C:/Users/pc/Downloads/data.json")

# =====================================================
# 10. PREDICTION MODEL (LM)
# =====================================================
model <- lm(Item_Outlet_Sales ~ Item_MRP + Item_Weight, data=bigmart)
summary(model)

# Residual Plot
plot(model$residuals, main="Residual Plot", col="blue")

# =====================================================
# 11. ADVANCED PROJECT: ASTROLOGY ANALYSIS (IKS)
# =====================================================
# Sample dataset (dummy)
astro <- data.frame(
  planet_position = runif(50,1,360),
  dosha_score = runif(50,0,10),
  health_index = runif(50,50,100)
)

# Correlation
cor(astro)

# Model
astro_model <- lm(health_index ~ dosha_score, data=astro)
summary(astro_model)

# =====================================================
# 12. ENVIRONMENTAL DATA ANALYSIS (AQI, WATER)
# =====================================================
env <- data.frame(
  AQI = runif(50,50,300),
  pH = runif(50,6,9),
  turbidity = runif(50,1,10)
)

# Plot AQI trend
plot(env$AQI, type="l", col="red", main="AQI Trend")

# Prediction
env_model <- lm(AQI ~ pH + turbidity, data=env)
summary(env_model)

# =====================================================
# 13. STOCK MARKET ANALYSIS
# =====================================================
stock <- data.frame(
  price = cumsum(rnorm(100,5,2))
)

plot(stock$price, type="l", col="blue", main="Stock Price Trend")

# Model
stock_model <- lm(price ~ seq_along(price), data=stock)
summary(stock_model)

# =====================================================
# 14. GENDER EQUALITY ANALYSIS
# =====================================================
gender <- data.frame(
  education = runif(50,50,100),
  income = runif(50,20000,100000),
  employment = runif(50,40,90)
)

# Scatter
ggplot(gender, aes(x=education, y=income)) +
  geom_point(color="pink") +
  ggtitle("Education vs Income")

# Model
gender_model <- lm(income ~ education + employment, data=gender)
summary(gender_model)



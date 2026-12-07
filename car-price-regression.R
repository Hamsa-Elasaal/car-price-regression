# important package 
install.packages("car")
install.packages("GGally")
install.packages("readxl")

#loading package
library(car)
library(GGally)
library(readxl)

# optional library(jtools) summ(model) 

# import data 
data = read_excel("C:/Users/B2B/Desktop/car_price.xlsx")
# correlation matrix 
ggpairs(data)

#Scatterplot for each var.
# List of explanatory variables
variables <- c("wheelbase", "carlength", "carwidth", "carheight", 
               "curbweight", "enginesize", "boreratio", "stroke", 
               "compressionratio", "horsepower", "peakrpm", "citympg", "highwaympg")

# Loop through variables and plot each against price
for (var in variables) {
  plot(data[[var]] ~ data$price,
       xlab = "Price",
       ylab = var,
       main = paste("Scatterplot of", var, "vs Price"),
       pch = 19)
}

# multiple regression model ORIGINAL
model = lm(price~ wheelbase+carlength+carwidth+carheight+curbweight+enginesize
           +boreratio+stroke+compressionratio+horsepower+
           peakrpm+citympg+highwaympg,data=data)

# Regression model summary
summary(model)

# ANOVA table
anova(model)

# Checking multicollinearity using VIF
vif(model)

residuals(model)
rstandard(model)

plot(model$residuals ~ model$model[[14]], 
     xlab = "Observed Values (y)", 
     ylab = "Residuals", 
     main = "Residuals vs Observed Values")
abline(h = 0, lty = 2, col = "red")

###############################

# multiple regression model after remove citympg
model4 = lm(price~ wheelbase+carlength+carwidth+carheight+curbweight+enginesize+boreratio+stroke+compressionratio+horsepower+peakrpm+highwaympg
           ,data=data)
# Regression model summary
summary(model4)

# ANOVA table
anova(model4)

# Checking multicollinearity using VIF
vif(model4)

#################################
# multiple regression model after remove curbweight

model5 = lm(price~ wheelbase+carlength+carwidth+carheight+enginesize+boreratio+stroke+compressionratio+horsepower+peakrpm+highwaympg
            ,data=data)
# Regression model summary
summary(model5)

# ANOVA table
anova(model5)

# Checking multicollinearity using VIF
vif(model5)
####################################

# Checking assumptions through residual plots

# Residuals vs Fitted
plot(rstandard(model5) ~ fitted(model5),
     main = "Residuals vs Fitted",
     xlab = "Fitted Values",
     ylab = "Standardized Residuals")

# Add a horizontal line at y = 0
abline(h = 0, col = "red", lty = 2)

qqnorm(rstandard(model5))
qqline(rstandard(model5),lty=2)
hist(rstandard(model5))

# Q-Q Plot for model5
plot(model5, which = 2)

# Cook's Distance for model5
plot(model5, which = 5)

########################################
# Transformation: Log Model
log_model <- lm(log(price)~wheelbase+carlength+carwidth+carheight+
                  enginesize+boreratio+stroke+compressionratio+horsepower+
                  peakrpm,data=data)

# Residuals vs Fitted for log-log model
plot(rstandard(log_model) ~ fitted(log_model),
     main = "Residuals vs Fitted",
     xlab = "Fitted Values",
     ylab = "Standardized Residuals")

# Add a horizontal line at y = 0
abline(h = 0, col = "red", lty = 2)

# Q-Q Plot for log-log model
plot(log_model, which = 2)

# Cook's Distance for log-log model
plot(log_model, which = 5)

hist(rstandard(log_model))
# Transformation: Log-Log Model
log_log_model <- lm(log(price) ~ log(wheelbase) + log(carlength) + log(carwidth) + 
                      log(carheight) + log(enginesize) + 
                      log(boreratio) + log(stroke) + log(compressionratio) + 
                      log(horsepower) + log(peakrpm) + log(highwaympg), 
                    data = data)

# Summary of log-log model
summary(log_log_model)
# anova table 
anova(log_log_model)
# checking multicollinearity using VIF 
vif(log_log_model)

# Correlation matrix summary for log-log model (each variable with price only)
log_data <- data.frame(
  price = log(data$price),
  wheelbase = log(data$wheelbase),
  carlength = log(data$carlength),
  carwidth = log(data$carwidth),
  carheight = log(data$carheight),
  curbweight = log(data$curbweight),
  enginesize = log(data$enginesize),
  boreratio = log(data$boreratio),
  stroke = log(data$stroke),
  compressionratio = log(data$compressionratio),
  horsepower = log(data$horsepower),
  peakrpm = log(data$peakrpm),
  citympg = log(data$citympg),
  highwaympg = log(data$highwaympg)
)
cor_with_price <- sapply(log_data[-1], function(x) cor(log_data$price, x, 
                                                       use = "complete.obs"))

# Print correlation summary with price
print(round(cor_with_price, 2))

# Checking assumptions through residual plots

# Residuals vs Fitted for log-log model
plot(rstandard(log_log_model) ~ fitted(log_log_model),
     main = "Residuals vs Fitted",
     xlab = "Fitted Values",
     ylab = "Standardized Residuals")

# Add a horizontal line at y = 0
abline(h = 0, col = "red", lty = 2)
# Q-Q Plot for log-log model
plot(log_log_model, which = 2)
# Cook's Distance for log-log model
plot(log_log_model, which = 5)
hist(rstandard(log_log_model))
##################################
# Load necessary libraries
install.packages("tidyverse")
library(tidyverse)

# Calculate 95% confidence intervals for the coefficients
conf_intervals <- confint(log_log_model, level = 0.95)
print(conf_intervals)


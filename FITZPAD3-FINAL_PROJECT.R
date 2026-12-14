# fitzpad-final_project.R
# STA 145 Final Project

#load packages
library(readr)

# load data
data<-read.csv("data.csv")

# Three Checks
dim(data)
names(data)
summary(data)

# Descriptive Statistics
sd(data$age_of_artist)
mean(data$age_of_artist)
min(data$age_of_artist)
max(data$age_of_artist)
table(data$pop)

#linear regression 
linear_model<-lm(age_of_artist~as.factor(pop), data=data)
summary(linear_model)

# Box plot
boxplot(age_of_artist~as.factor(pop), data=data)

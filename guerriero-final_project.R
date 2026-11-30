library(readr)

data <- read_csv("data.csv")

dim(data)
names(data)
summary(data)
table(data$daily_screen_hours, data$sleep_hours)
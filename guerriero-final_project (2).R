library(readr)

data <- read_csv("data.csv")

dim(data)
names(data)
summary(data)

table(data$any_exercise)

summary(data$sleep_hours)

boxplot(data$sleep_hours)

anova <- aov(sleep_hours ~ any_exercise, data = data)

sleep_hours$difference <- sleep_hours$score - mean(sleep_hours$score)

plot3 <- ggplot(sleep_hours, aes(x = any_exercise, y = difference, color = any_exercise)) + 
  geom_point(size = 3) +
  ggtitle("Sleep Hours Deviation by if the Person Exercises") +
  ylab("Deviation from Mean Score")
print(plot3)
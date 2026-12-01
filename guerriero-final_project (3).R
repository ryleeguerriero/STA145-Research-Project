# STA 145 Replication Package
# Research focus: Exercise participation and self-reported sleep hours

library(readr)
library(dplyr)
library(ggplot2)

# 1. Import the data
data <- read_csv("data.csv", show_col_types = FALSE)

# 2. Inspect the dataset
dim(data)
names(data)
str(data)
summary(data)

# 3. Identify missing values in each variable
missing_summary <- data %>%
  summarise(across(everything(), ~ sum(is.na(.)))) %>%
  tidyr::pivot_longer(
    cols = everything(),
    names_to = "variable",
    values_to = "missing_n"
  )
print(missing_summary)

# 4. Descriptive statistics for the main variables
exercise_frequency <- data %>%
  count(any_exercise, name = "frequency") %>%
  mutate(percent = round(100 * frequency / sum(frequency), 1))
print(exercise_frequency)

sleep_descriptives <- data %>%
  summarise(
    n = sum(!is.na(sleep_hours)),
    mean = mean(sleep_hours, na.rm = TRUE),
    sd = sd(sleep_hours, na.rm = TRUE),
    median = median(sleep_hours, na.rm = TRUE),
    minimum = min(sleep_hours, na.rm = TRUE),
    maximum = max(sleep_hours, na.rm = TRUE)
  )
print(sleep_descriptives)

weekly_exercise_descriptives <- data %>%
  summarise(
    n = sum(!is.na(weekly_exercise)),
    mean = mean(weekly_exercise, na.rm = TRUE),
    sd = sd(weekly_exercise, na.rm = TRUE),
    median = median(weekly_exercise, na.rm = TRUE),
    minimum = min(weekly_exercise, na.rm = TRUE),
    maximum = max(weekly_exercise, na.rm = TRUE)
  )
print(weekly_exercise_descriptives)


numeric_descriptives <- data %>%
  select(where(is.numeric)) %>%
  select(where(~ any(!is.na(.)))) %>%
  summarise(across(
    everything(),
    list(
      n = ~ sum(!is.na(.)),
      mean = ~ mean(., na.rm = TRUE),
      sd = ~ sd(., na.rm = TRUE),
      median = ~ median(., na.rm = TRUE),
      min = ~ min(., na.rm = TRUE),
      max = ~ max(., na.rm = TRUE)
    ),
    .names = "{.col}_{.fn}"
  ))
print(numeric_descriptives)


categorical_variables <- names(data)[sapply(data, function(x) is.character(x) ||
                                              is.factor(x))]
for (variable in categorical_variables) {
  cat("\nFrequency table for:", variable, "\n")
  print(table(data[[variable]], useNA = "ifany"))
}

# 5. Bivariate analysis: exercise participation and sleep hours
sleep_by_exercise <- data %>%
  group_by(any_exercise) %>%
  summarise(
    n = sum(!is.na(sleep_hours)),
    mean_sleep = mean(sleep_hours, na.rm = TRUE),
    sd_sleep = sd(sleep_hours, na.rm = TRUE),
    median_sleep = median(sleep_hours, na.rm = TRUE),
    .groups = "drop"
  )
print(sleep_by_exercise)


sleep_plot <- ggplot(
  data,
  aes(x = any_exercise, y = sleep_hours, color = any_exercise)
) +
  geom_boxplot(outlier.shape = NA, alpha = 0.2) +
  geom_jitter(width = 0.12, height = 0, size = 2.5, na.rm = TRUE) +
  labs(
    title = "Self-Reported Sleep Hours by Exercise Participation",
    x = "Does the respondent exercise?",
    y = "Hours of sleep",
    color = "Exercise participation"
  ) +
  theme_minimal()

print(sleep_plot)


data <- data %>%
  mutate(sleep_deviation = sleep_hours - mean(sleep_hours, na.rm = TRUE))

deviation_plot <- ggplot(
  data,
  aes(x = any_exercise, y = sleep_deviation, color = any_exercise)
) +
  geom_point(position = position_jitter(width = 0.12), size = 2.5,
             na.rm = TRUE) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(
    title = "Sleep Hours Deviation by Exercise Participation",
    x = "Does the respondent exercise?",
    y = "Deviation from mean sleep hours",
    color = "Exercise participation"
  ) +
  theme_minimal()

print(deviation_plot)

# 6. Exploratory one-way ANOVA
anova_model <- aov(sleep_hours ~ any_exercise, data = data)
print(summary(anova_model))

## Exercise Participation and Sleep Hours: Replication Package

## Project overview

This replication package contains the survey dataset and R script used to examine self-reported exercise participation and sleep hours. The bivariate analysis considers whether reported sleep hours differ according to whether respondents said they exercise.

**Important:** Confirm that this description matches the exact research question and survey wording in your final paper before submitting. The assignment directions say that the README should closely match the paper's Data section; that section was not included with the files provided here.

## Files in this repository

- `data.csv` — the survey response dataset.
- `guerriero-final_project.R` — R code for importing the data, inspecting and summarizing variables, producing descriptive statistics, conducting the bivariate analysis, creating plots, and running an exploratory ANOVA.

## Data and observations

The dataset contains 33 survey responses and 32 columns. The variables include exercise participation and frequency, sleep hours, water intake, activity and lifestyle measures, motivations, and respondent characteristics.

The main variables used in the bivariate analysis are:

- **Exercise participation (`any_exercise`):** a categorical survey response indicating whether the respondent exercises (Yes or No).
- **Sleep hours (`sleep_hours`):** a numeric, self-reported measure of hours of sleep.

The script also reports descriptive statistics for `weekly_exercise` and other numeric variables, along with frequency tables for categorical variables.

## Operationalization

For the main bivariate analysis, exercise participation is operationalized using `any_exercise`, with the responses retained in their recorded Yes/No categories. Sleep is operationalized using the numeric `sleep_hours` variable. The analysis reports the number of valid observations and the mean, standard deviation, and median sleep hours within each exercise-participation category.

`weekly_exercise` is treated as a numeric measure of reported exercise frequency. Other survey variables are included in the dataset and are summarized by the script, but they are not all used in the main bivariate analysis.

## Data cleaning and missing data

The CSV is imported using `readr::read_csv()`. The script checks the dataset dimensions, variable names, structure, summary statistics, and missing-value counts.

Missing values are not replaced with invented values. R's `na.rm = TRUE` option is used when calculating numeric descriptive statistics so that available observations are used. The script also reports how many observations are available for the key variables.

The uploaded dataset contains 33 rows. The `Score`, `best_exercise_type`, `physical_mental`, and `water_ounce` columns contain no observed values. These empty columns are retained in the original CSV for transparency but are not used in the main analysis. There is one missing value in `sleep_hours`.

## Descriptive statistics and bivariate analysis

The R script produces:
1. Dataset dimensions, variable names, structure, and summary output.
2. A frequency table and percentage distribution for `any_exercise`.
3. Descriptive statistics (valid n, mean, standard deviation, median, minimum, and maximum) for `sleep_hours` and `weekly_exercise`.
4. Descriptive statistics for all numeric variables and frequency tables for categorical variables.
5. A grouped summary of sleep hours by exercise participation.
6. A plot of sleep hours by exercise participation and a plot showing each respondent's deviation from the overall mean sleep hours.
7. An exploratory one-way ANOVA of sleep hours by exercise participation.

### Important limitation

In the provided data, 32 respondents answered Yes to `any_exercise` and only 1 answered No. There are 31 non-missing sleep-hour observations among the Yes respondents and 1 among the No respondents. Because the No group contains only one observation, the group comparison and ANOVA are not sufficiently supported for a reliable inferential conclusion. The ANOVA output is included to document the analysis attempted, but its p-value should not be interpreted as strong evidence of a relationship. This imbalance should be acknowledged in the written project.

## How to reproduce the analysis

1. Download or clone this repository.
2. Open `analysis.R` in RStudio.
3. Make sure `data.csv` is in the same working directory as `analysis.R`.
4. Install the required packages if necessary:

   ```r
   install.packages(c("readr", "dplyr", "ggplot2", "tidyr"))
   ```

5. Run the script from top to bottom. It imports `data.csv`, prints the descriptive statistics and frequency tables, creates the plots, and displays the exploratory ANOVA output.

The analysis was written in R and is intended to be run from the repository's root folder.

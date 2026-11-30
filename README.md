# STA145-Research-Project
Statistical analysis and replication package for my research project
roject Overview

This repository contains the dataset and statistical analysis code for my STA 145 research project at The College of New Jersey. The project examines exercise habits and various health and fitness behaviors through survey responses. The survey explores relationships between physical activity, exercise frequency, diet, hydration, sleep, screen time, and other lifestyle factors.

The purpose of this replication package is to provide the data and instructions necessary for others to access the dataset and reproduce the statistical analyses conducted for this project.

Data Description

The dataset was collected through a survey and contains 33 observations (responses) and 32 variables (columns). The survey gathered information about participants' exercise routines, physical activity levels, and other health-related behaviors.

The dataset includes several categories of information:

Exercise habits: Whether participants exercise, how frequently they exercise per week, their primary form of exercise, and the average duration of their workouts.

Physical activity: Average daily steps, exercise location, and time spent outdoors.

Health behaviors: Self-reported diet, daily water consumption, hours of sleep, resting heart rate, and daily sitting time.

Exercise motivation: Participants' motivations for exercising, including general health and fitness, weight management, stress relief, socialization, and performance or competition.

Lifestyle factors: Screen time, wearable fitness technology usage, energy levels, living arrangements, and social media influence.

Demographic information: Gender identity and whether participants are students at The College of New Jersey.

The survey includes both quantitative and qualitative variables. Quantitative responses include exercise frequency, workout duration, daily steps, sleep, and numerical ratings. Qualitative responses include exercise type, gender identity, and participants' perceptions of their health and fitness habits.

Operationalization

The primary concepts in this study were operationalized using self-reported survey questions.

Exercise frequency was measured by asking participants how many times they typically exercise in a week. Physical activity was also measured through average daily steps and the number of minutes spent exercising during a typical workout session.

Health-related behaviors were measured through questions about daily water consumption, sleep duration, resting heart rate, sitting time, and participants' perceptions of their diets.

Exercise motivation was measured through numerical ratings on a scale of 1 to 10. Participants rated the importance of general health and fitness, weight management, stress relief, socialization, and performance or competition as motivations for exercising.

Additional lifestyle variables included daily screen time, time spent outdoors, wearable technology usage, and the perceived influence of social media on fitness and wellness goals.

These variables allow for the examination of relationships between exercise habits and other lifestyle and health behaviors.

Data Cleaning

The original dataset contains survey responses exported into a CSV file. The dataset includes both numerical and categorical responses.

Some questions contain missing responses because participants were instructed to leave certain questions blank if they did not know the answer or could not provide a response.

The dataset also contains columns with no recorded responses, including the survey score column and two additional questions with no recorded responses. These columns should be excluded from analyses where they are not relevant.

Before conducting statistical analyses, the dataset should be examined for missing values, inconsistent response formats, and variables that require numerical conversion.

Missing values should be handled according to the requirements of each statistical analysis rather than automatically replacing them with zero.

Instructions for Replication

To reproduce the statistical analyses conducted for this project:

Download the dataset (CSV file) and the R script (R file) from this repository.

Open the R script using RStudio.

Install and load the necessary R packages used in the analysis.

Import the CSV dataset into RStudio.

Set the working directory to the folder containing the downloaded files, if necessary.

Run the R script to reproduce the data preparation, statistical analyses, and results.

The R script contains the code used to analyze the survey data and generate the statistical results presented in the research project.

Repository Contents

Copy of Table Templates - Form Responses 1.csv: The original survey dataset containing 33 responses and 32 variables.

guerriero-final_project.R: The R code used to prepare and analyze the dataset and conduct the statistical analyses.

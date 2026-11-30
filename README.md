# STA145-Research-Project
Statistical analysis and replication package for my research project

Project Overview

This repository contains the dataset and R code used for my STA 145 research project at The College of New Jersey. The project examines exercise habits and lifestyle behaviors, including physical activity, sleep, screen time, diet, hydration, and exercise motivation.

The purpose of this project is to explore relationships between exercise habits and other health-related lifestyle factors using survey data and statistical analysis.

Data Description

The dataset was collected through a survey and contains 33 observations (responses) and 32 variables (columns).

The survey includes information about participants' exercise habits, physical activity, and general health and wellness behaviors.

The primary variables include:

Exercise frequency: How many times participants exercise during a typical week.

Daily steps: Participants' average number of steps per day.

Diet: Participants' agreement with the statement that they generally consider their diet healthy.

Water consumption: The typical number of ounces of water participants drink daily.

Sleep: The average number of hours participants sleep per night.

Workout duration: The average number of minutes participants spend exercising during a typical workout.

Screen time: The number of minutes participants spent using their devices on the previous day.

Exercise motivation: Participants' ratings of different motivations for exercising, including health and fitness, weight management, stress relief, socialization, and performance or competition.

Additional variables include exercise type, exercise location, resting heart rate, sitting time, outdoor activity, energy levels, wearable technology usage, and social media influence.

Operationalization

The study uses self-reported survey responses to measure exercise habits and lifestyle behaviors.

Exercise frequency is measured by the number of times participants exercise during a typical week. Workout duration is measured in minutes, while average daily steps are used to represent daily physical activity.

Sleep is operationalized as the average number of hours participants sleep per night. Screen time is measured in minutes based on participants' device usage from the previous day.

Diet and exercise motivation are measured through survey responses. Participants rate their agreement with statements about their diets and rate the importance of different factors influencing their motivation to exercise on a scale of 1 to 10.

Water consumption is measured in ounces per day. Other lifestyle factors, including sitting time, outdoor activity, and energy levels, are measured through additional survey questions.

Data Cleaning and Preparation

The original dataset was exported from a survey into a CSV file. It contains 33 responses and 32 variables.

The dataset was imported into RStudio using the readr package and the read_csv() function.

The initial data examination was conducted using the following R functions:

dim(data) to identify the number of observations and variables.

names(data) to examine the names of the variables.

summary(data) to generate descriptive summaries of the dataset.

table() to examine the relationship between screen time and sleep hours through a frequency table.

The initial R script does not perform additional data transformations or remove missing observations. The dataset is examined in its original survey-export format.

Statistical Analysis

RStudio was used to examine the survey dataset and conduct preliminary statistical analysis.

The analysis includes descriptive summaries of the dataset and a frequency table intended to compare participants' screen time and sleep hours.

The readr package was used to import the dataset, while base R functions were used to examine the data and generate the frequency table.

Instructions for Replication

To reproduce the initial data examination and statistical analysis:

Download the CSV dataset and R script from this repository.

Open the R script in RStudio.

Install the readr package if it is not already installed.

Ensure the CSV file is saved in the correct working directory and that its filename matches the one specified in the R script.

Run the R script to import the dataset, examine its dimensions and variable names, generate summary statistics, and create the frequency table.

Repository Contents

Copy of Table Templates - Form Responses 1.csv: The original survey dataset containing 33 observations and 32 variables.

guerriero-final_project.R: The R script used to import, examine, and analyze the survey dataset.

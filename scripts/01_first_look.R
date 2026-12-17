# First look at the course data.
# Run it line by line with Ctrl+Enter, or all at once with "Source".

library(tidyverse)        # reading, wrangling and plotting data
library(marginaleffects)  # interpreting regression models (used later)

covid <- read_csv("data/CovidDeaths.csv")

glimpse(covid)   # columns, their types and the first values
summary(covid)   # summaries of each column, including missing values (NA)

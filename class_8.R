#Tidyverse packages
# readr  >>   for importing data(.txt,   .csv) into R
#dplyr   >>  for manipulating data for analysis in R
# tidyr   >>  for reshaping data for improving analysis process or to make analysis easier 
# read_delim(path, delim='\t' or anyhting else)


# TIDYR
#the basic object in tidyr is called tibble which is simply a modern data.frame that is used across tidyverse collection of packages
#tribble stands for transposed tibble
library(tidyverse)

data <- tribble(
  ~name , ~ age, ~city,
  'Hamza', 27, 'peshawar',
  'bob', 25, 'paris'
)
data
class(data)


# tribble is created row wise
# while tibble can be created as column wise

#converting wider data into longer formate
wide_data <- tribble(
  ~ID, ~'2019', ~'2020', ~'2021',
  'A', 27, 15, 35,
  'B', 25, 35, 45
)
wide_data

long <- wide_data |> pivot_longer(cols = c('2019','2020', '2021'),
                             names_to = 'year',
                             values_to = 'values')
long


install.packages("gapminder")  # here is datasets
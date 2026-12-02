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

na <- c(1,2,3, NA, NaN, 5, 'Hamza', 0/0)
is.na(na)
sum(is.na(na))

complete.cases(na)   #tell us is this dataset contain missing values or not

na[complete.cases(long), ]  # it will filter it out row wise the 2d dataset

#na.omit   remove those rows which have missing values

colSums(is.na(long))

#na.rm   >> it will perform calculation is those case also if the rows or colms contains missing values we have to just put it (na.rm=TRUE)


#Task1 is how to import excel file in R   .xlx and .xlxs  on any excel dataset
#Task2 and also how to import data from database (Mysql)
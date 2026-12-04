library(tidyverse)

library(readr)
data <- read_csv('NewYork-C.csv')     # or read.csv()
data1 <- read_csv('SanFrancisco-C.csv')
data2 <- read_csv('Chicago-C.csv')
data3 <- read_csv('Houston-C.csv')

data

data3

view(data)
lapply(data, mean)
sapply(data, nchar)


mat <- matrix(1:20 , nrow = 4, ncol = 5)
mat

apply(mat, 1, mean)
apply(mat, 2, mean)


# Numeric columns select karein
numeric_data <- data3[, -1]

# Har column ka mean
apply(numeric_data, 2, mean)

apply(numeric_data, 1, mean)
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


#grepl told us that that pattern exist in it or not if exist then true if not then FALSE
#grep it told us if pattern exist then told there index number


install.packages('gapminder')



#practice on sub, gsub , grepl and  grep

#Sub
names <- c(
  "Hamza",
  "Ali Khan",
  "majid Khan",
  "Sara Ahmed",
  "Hamza Ali",
  "Usman Shah",
  "Haroon"
)

sub("Hamza", "Ahmad", names)

text <- "R is easy and R is powerful"

sub("R", "Python", text)

#Gsub
text <- c(
  "Hamza is learning R",
  "Hamza likes R",
  "R is easy"
)

gsub("R", "Python", text)


#Grep
grep("Hamza", names)
grep("Hamza", names, value = TRUE)

#grepl
grepl("Hamza", names)


# search about regex (regular expression ) which is a special characters used which is very important in this pattern finding
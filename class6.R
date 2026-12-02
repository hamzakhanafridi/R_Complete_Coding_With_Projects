# pipe operator (%>%)   allow to chain multiple dplyer operations together in readable sequence 
# select()    is used for renaming or selecting or reordering or removing(select(data, -col_name)) the column 
#filter()     is used for filtering rows   purpose is to extract rows that meet specific conditions  e.g filter(data, age>30)    or e.g filter(data, age>30 & city=='peshawar')
# mutate()     is used for adding new columns or modify existing ones  e.g  mutate(data, age_in_month= age*12, adult= age>=18) ye 2 columns data me add kar dega
# arrange()    ordering rows base on the values of one or more columns
# summarise()   purpose is to collapse multiple rows into a single row summary  e.g summarise(data, mean_age= mean(age), max_height=max(height))
#group_by()    ye grouping karta he columns ka take ham koch summary nekal sake es se 
# joining data frames     combining 2 data frames based on common columns(keys)    (inner_join, left_join, right_join, full_join, semi_join, anti_join)


# for installing tidyverse   install.packages("tidyverse", dependencies = TRUE)
library(tidyverse)

# shortcut for pipe operator  >>>   control+shift+m  (|>) ye or %>% both are same 

mtcars |> filter(mpg>30)
mtcars |> filter(mpg > 30 & hp> 52)

mtcars |> arrange(mpg) # in ascending order
mtcars |> arrange(desc(mpg))  # in descending order

new_mtcar <- mtcars |> mutate(kmpl= 0.425 * mpg)   #creating new column from mile per gallon to km per liter

mtcars |> summarise(mean_avg= mean (mpg))
new_mtcar |> summarise(mean_kmpl= mean(kmpl))

mtcars |> group_by(cyl) |> summarise(mean_mpg=mean(mpg))

inner_join(mtcars, new_mtcar, by =)



library(readr)
data <- read_csv('books_comma.csv')     # or read.csv()
data



library(readr)


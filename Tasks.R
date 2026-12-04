install.packages("readxl")

library(readxl)
data <- read_excel("students.xlsx")

data

View(data)

head(data)

str(data)

summary(data)


#packages for MYSQL from where we upload the data
install.packages("DBI")
install.packages("RMariaDB")

library(DBI)
library(RMariaDB)

con <- dbConnect(
  RMariaDB::MariaDB(),
  host = "localhost",
  port = 3306,
  user = "root",
  password = "Hamzakhan@123",
  dbname = "student_db"
)

dbListTables(con)

dbGetQuery(con, "SHOW DATABASES")
dbGetQuery(con, "SHOW TABLES FROM student_db")


data <- dbReadTable(con, "students")

View(data)
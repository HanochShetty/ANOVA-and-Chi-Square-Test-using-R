# Chi square test in R
# Does Gender influence choice of working Remotely?

library(readxl)
Salary <- read_excel("C:/Users/Hanoch/OneDrive/Desktop/College/sem 3/ds/Salary_Dataset_excel.xlsx")
View(Salary)

data <- table(Salary$Gender,Salary$Remote_Work)
print(chisq.test(data))

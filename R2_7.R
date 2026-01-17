# One way ANOVA using aov() in R

library(readxl)
flower <- read_excel("C:/Users/Hanoch/OneDrive/Desktop/College/sem 3/ds/flower_dataset_excel.xlsx")
View(flower)

flower$species<- as.factor(flower$species)
flower$height_cm<-as.integer(flower$height_cm)

res<-aov(flower$height_cm ~ flower$species, data = flower)
summary(res)

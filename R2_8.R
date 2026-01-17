# Two - way anova using aov()

library(readxl)
Delivery <- read_excel("C:/Users/Hanoch/OneDrive/Desktop/College/sem 3/ds/Delivery_Logistics_excel.xlsx")
View(Delivery)

Delivery$vehicle_type<-as.factor(Delivery$vehicle_type)
Delivery$delivery_mode <- as.factor(Delivery$delivery_mode)
Delivery$distance_km<- as.integer(Delivery$distance_km)

res<- aov(Delivery$distance_km ~ Delivery$delivery_cost * Delivery$vehicle_type, data = Delivery)
summary(res)

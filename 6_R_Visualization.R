# Practical 6 - Perform Data Visualization using R

library(ggplot2)

students <- data.frame(
  name = c("Harsh", "Anita", "Ravi", "Neha", "Raj"),
  marks = c(78, 85, 90, 66, 80)
)

ggplot(students, aes(x=name, y=marks, fill=name)) +
  geom_bar(stat="identity") +
  ggtitle("Students Marks Bar Chart") +
  xlab("Name") + ylab("Marks")

plot(students$marks, type='o', col='blue', main="Line Plot of Marks",
     xlab="Student Index", ylab="Marks", lwd=2)

hist(students$marks, col="green", main="Histogram of Marks",
     xlab="Marks", ylab="Frequency")

pie(students$marks, labels=students$name, main="Pie Chart of Marks")
install.packages("ggplot2")

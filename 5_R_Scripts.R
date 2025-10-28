# Practical 5 - Execute R Scripts

marks <- c(78, 85, 90, 66, 80)
print("Marks Vector:")
print(marks)

print(paste("Mean:", mean(marks)))
print(paste("Median:", median(marks)))
print(paste("Standard Deviation:", sd(marks)))

students <- data.frame(
  name = c("Harsh", "Anita", "Ravi", "Neha", "Raj"),
  marks = marks
)
print("Data Frame:")
print(students)

print("Students with marks > 80:")
print(subset(students, marks > 80))

write.csv(students, "students_data.csv", row.names=FALSE)
print("File written successfully.")

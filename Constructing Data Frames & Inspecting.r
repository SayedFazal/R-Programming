students <- data.frame(
  Roll_No = c(101, 102, 103, 104, 105),
  Name = c("Arun", "Bala", "Charan", "David", "Ezhil"),
  Age = c(20, 21, 20, 22, 21),
  Department = c("CSE", "IT", "CSE", "ECE", "IT"),
  Marks = c(85.5, 90, 78.5, 88, 92),
  Pass = c(TRUE, TRUE, TRUE, TRUE, TRUE)
)

print("Student Data Frame:")
print(students)

print("Structure of Data Frame:")
str(students)

print("Column Names:")
print(names(students))

print("Summary of Data Frame:")
summary(students)

print("Data Types:")
sapply(students, class)

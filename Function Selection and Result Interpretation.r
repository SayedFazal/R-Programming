# =====================================
# 1. STUDENT DATASET
# =====================================

marks <- c(85, 90, 78, 92, 65, 88, 75, 95)

print("Student Marks:")
print(marks)

print("Total Marks:")
print(sum(marks))

print("Average Marks:")
print(mean(marks))

print("Highest Marks:")
print(max(marks))

print("Lowest Marks:")
print(min(marks))

print("Median Marks:")
print(median(marks))

print("Sorted Marks:")
print(sort(marks))

print("Students Passed:")
print(sum(marks >= 50))


# =====================================
# 2. SALES DATASET USING MATRIX
# =====================================

sales <- matrix(c(100, 150, 200,
                  120, 180, 220,
                  140, 160, 240),
                nrow = 3, byrow = TRUE)

rownames(sales) <- c("North", "South", "East")
colnames(sales) <- c("Q1", "Q2", "Q3")

print("Sales Matrix:")
print(sales)

print("Region-wise Sales:")
print(rowSums(sales))

print("Quarter-wise Sales:")
print(colSums(sales))

print("Total Sales:")
print(sum(sales))

print("Highest Sales:")
print(max(sales))


# =====================================
# 3. SENSOR DATASET
# =====================================

sensor <- c(25, 28, 30, 27, 35, 32, 29, 40, 31, 33)

print("Sensor Readings:")
print(sensor)

print("Average Reading:")
print(mean(sensor))

print("Maximum Reading:")
print(max(sensor))

print("Minimum Reading:")
print(min(sensor))

print("Standard Deviation:")
print(sd(sensor))

print("Variance:")
print(var(sensor))


# =====================================
# 4. DATA FRAME OPERATIONS
# =====================================

students <- data.frame(
  Name = c("Arun", "Bala", "Charan", "David"),
  Marks = c(85, 90, 78, 92),
  Age = c(20, 21, 20, 22)
)

print("Student Data Frame:")
print(students)

print("Data Frame Structure:")
str(students)

print("Data Frame Summary:")
print(summary(students))

print("Average Marks:")
print(mean(students$Marks))

print("Top Scorer:")
print(students[which.max(students$Marks), ])

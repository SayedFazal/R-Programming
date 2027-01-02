# =====================================
# CAPSTONE PROJECT
# STUDENT ACADEMIC PERFORMANCE
# =====================================

roll_no <- c(101, 102, 103, 104)

name <- c("Arun", "Bala", "Charan", "David")

maths <- c(85, 75, 90, 80)

science <- c(90, 88, 85, 78)

english <- c(80, 92, 95, 85)

students_df <- data.frame(
  Roll_No = roll_no,
  Name = name,
  Maths = maths,
  Science = science,
  English = english
)

print("Student Data Frame:")
print(students_df)

marks_matrix <- matrix(
  c(maths, science, english),
  nrow = 4,
  ncol = 3
)

rownames(marks_matrix) <- name

colnames(marks_matrix) <- c(
  "Maths", "Science", "English"
)

print("Student Marks Matrix:")
print(marks_matrix)

students_df$Total <- rowSums(
  students_df[, c("Maths", "Science", "English")]
)

print("Student-wise Total:")
print(students_df[, c("Name", "Total")])

average <- mean(students_df$Total / 3)

print("Average Marks:")
print(average)

top_student <- students_df[
  which.max(students_df$Total), ]

print("Highest Scoring Student:")
print(top_student)

print("Data Frame Class:")
print(class(students_df))

print("Matrix Class:")
print(class(marks_matrix))

print("Data Frame Structure:")
str(students_df)

print("Matrix Structure:")
str(marks_matrix)

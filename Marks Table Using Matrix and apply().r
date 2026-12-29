marks <- matrix(c(85, 90, 80,
                  75, 88, 92,
                  90, 85, 95,
                  80, 78, 85),
                nrow=4, byrow=TRUE)

rownames(marks) <- c("Student1", "Student2",
                     "Student3", "Student4")
colnames(marks) <- c("Maths", "Science", "English")

print("Marks Table:")
print(marks)

student_total <- apply(marks, 1, sum)
print("Student-wise Total:")
print(student_total)

subject_total <- apply(marks, 2, sum)
print("Subject-wise Total:")
print(subject_total)

grades <- c("A", "B", "C", "A", "D", "B", "A", "C")

grade_factor <- factor(grades,
                       levels = c("D", "C", "B", "A"),
                       ordered = TRUE)

print("Ordered Factor:")
print(grade_factor)

print("Grade Frequency:")
print(table(grade_factor))

print("Factor Levels:")
print(levels(grade_factor))

sales <- array(c(100, 120, 150, 130, 110, 140,
                 160, 180, 170, 190, 150, 200),
               dim = c(2, 3, 2))

dimnames(sales) <- list(
  Region = c("North", "South"),
  Product = c("Laptop", "Mobile", "Tablet"),
  Quarter = c("Q1", "Q2")
)

print("Sales Array:")
print(sales)

print("Region-wise Sales:")
print(apply(sales, 1, sum))

print("Product-wise Sales:")
print(apply(sales, 2, sum))

print("Quarter-wise Sales:")
print(apply(sales, 3, sum))

print("Overall Sales:")
print(sum(sales))

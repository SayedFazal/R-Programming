A <- matrix(c(2, 1, 3,
              1, 2, 1,
              3, 1, 2), nrow=3, byrow=TRUE)

print("Original Matrix:")
print(A)

print("Transpose of Matrix:")
print(t(A))

A_inv <- solve(A)
print("Inverse of Matrix:")
print(A_inv)

result <- A %*% A_inv
print("Product of A and A inverse:")
print(result)

print("Identity Matrix:")
print(diag(3))

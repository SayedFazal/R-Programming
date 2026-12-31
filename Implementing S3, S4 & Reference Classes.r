# =====================================
# 1. S3 CLASS IMPLEMENTATION
# =====================================

account <- function(name, balance) {
  structure(
    list(name = name, balance = balance),
    class = "account"
  )
}

print.account <- function(x) {
  cat("Account Holder:", x$name, "\n")
  cat("Balance:", x$balance, "\n")
}

deposit <- function(x, amount) {
  x$balance <- x$balance + amount
  return(x)
}

acc <- account("Fazal", 5000)

print("S3 Account:")
print(acc)

acc <- deposit(acc, 2000)
print("After Deposit:")
print(acc)


# =====================================
# 2. S4 CLASS IMPLEMENTATION
# =====================================

setClass("BankAccount",
         slots = list(
           name = "character",
           balance = "numeric"
         ))

s4_acc <- new("BankAccount",
              name = "Fazal",
              balance = 5000)

print("S4 Account:")
show(s4_acc)

setGeneric("depositMoney",
           function(object, amount) {
             standardGeneric("depositMoney")
           })

setMethod("depositMoney",
          "BankAccount",
          function(object, amount) {
            object@balance <- object@balance + amount
            return(object)
          })

s4_acc <- depositMoney(s4_acc, 2000)

print("S4 After Deposit:")
show(s4_acc)


# =====================================
# 3. REFERENCE CLASS IMPLEMENTATION
# =====================================

BankReference <- setRefClass(
  "BankReference",
  fields = list(
    name = "character",
    balance = "numeric"
  ),
  methods = list(
    printAccount = function() {
      cat("Account Holder:", name, "\n")
      cat("Balance:", balance, "\n")
    },
    depositMoney = function(amount) {
      balance <<- balance + amount
    }
  )
)

ref_acc <- BankReference$new(
  name = "Fazal",
  balance = 5000
)

print("Reference Class Account:")
ref_acc$printAccount()
ref_acc$depositMoney(2000)
print("Reference Account After Deposit:")
ref_acc$printAccount()


# =====================================
# 4. DEBUGGING S3 METHOD DISPATCH
# =====================================

wrong_acc <- structure(
  list(name = "Fazal", balance = 3000),
  class = "bank"
)

class(wrong_acc) <- "account"

print("After Fixing S3 Class:")
print(wrong_acc)

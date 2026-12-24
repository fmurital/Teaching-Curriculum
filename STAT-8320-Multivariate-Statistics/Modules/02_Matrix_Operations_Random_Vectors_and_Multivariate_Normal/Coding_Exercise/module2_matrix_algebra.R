# Module 2: Matrix Algebra worked examples
#
# Extends the course's own "Matrix Manipulation Code.R" with the specific
# numeric examples shown in Lecture 2 (scalar multiplication, addition,
# matrix multiplication, non-commutativity, linear independence/dependence,
# solving a linear system, and eigen-decomposition). Run top to bottom to
# see the same numbers shown on the slides. Students may use R, Python, or
# SAS for this kind of calculation; this script shows the R version.

# ---- 1. Basic matrix operations (from the course's own example script) ----
a <- c(1, 2, 3) # a column vector
A <- matrix(c(4, 1, 1, 1, 6, 4, 1, 4, 9), nrow = 3, byrow = TRUE)
B <- matrix(c(10, 1, 0, 1, 3, -2, 0, -2, 5), nrow = 3, byrow = TRUE)

A * B   # element-wise multiplication
A %*% B # matrix multiplication
A %*% a # matrix times vector
t(A)    # transpose
sum(diag(A)) # trace
det(A)       # determinant
solve(A)     # inverse
qr(A)$rank   # rank
eigen(A)     # eigenvalues and eigenvectors

# ---- 2. Scalar multiplication and addition (Lecture 2, Examples 1-2) ----
A1 <- matrix(c(1, 2, 5, 1, 3, 5, 3, 0), nrow = 4, byrow = TRUE)
3 * A1 # scalar multiplication

B1 <- matrix(c(0, -6, 3, 1, 3, -2, 1, 0), nrow = 4, byrow = TRUE)
A1 + B1 # matrix addition

# ---- 3. Matrix multiplication and non-commutativity (Examples 3-4) ----
A2 <- matrix(c(1, 2, 3, 5, 1, 2), nrow = 2, byrow = TRUE)
B2 <- matrix(c(2, 0, 4, 3, -2, 1), nrow = 3, byrow = TRUE)
A2 %*% B2 # AB, a 2x2 result
B2 %*% A2 # BA, a 3x3 result: AB != BA

# ---- 4. Solving a system of linear equations ----
Asys <- matrix(c(1, 2, 6, 4), nrow = 2, byrow = TRUE)
b <- c(5, 14)
det(Asys)            # -8, non-zero: a unique solution exists
solve(Asys)          # matrix inverse
solve(Asys, b)       # x = A^-1 b, directly: should be (1, 2)

# ---- 5. Linear independence / dependence (Examples 5-6) ----
x1 <- c(1, -3, 5); x2 <- c(-2, 1, 4); x3 <- c(6, -2, 1)
X5 <- cbind(x1, x2, x3)
det(X5)              # non-zero: independent
qr(X5)$rank          # should be 3 (full rank)

y1 <- c(1, -1, 3); y2 <- c(-4, 1, -6); y3 <- c(2, -1, 4)
Y6 <- cbind(y1, y2, y3)
det(Y6)              # approximately zero: dependent
qr(Y6)$rank          # should be 2 (not full rank)
-2 * y1 + y2 + 3 * y3 # should be the zero vector

# ---- 6. Eigenvalues and eigenvectors (Examples 9-10) ----
A9 <- matrix(c(2, 7, -1, -6), nrow = 2, byrow = TRUE)
eigen(A9) # expect eigenvalues 1 and -5

A10 <- matrix(c(1, -1, 4 / 9, -1 / 3), nrow = 2, byrow = TRUE)
eigen(A10) # expect a repeated eigenvalue of 1/3 (a defective matrix)

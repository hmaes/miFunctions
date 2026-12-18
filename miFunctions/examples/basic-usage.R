# Run from the repository root, after loading the helpers.
if (!requireNamespace("OpenMx", quietly = TRUE)) stop("Install OpenMx first.")
library(OpenMx)
if (!exists("labDiag", mode = "function")) source("miFunctions.R")

print(labDiag("a", 3))
print(labLower("a", 3))
print(valDiagO(valD = 1, valOD = .3, dim = 3))

model <- mxModel("example",
  mxMatrix("Full", nrow = 2, ncol = 2, values = 1:4,
           free = TRUE, labels = labFull("b", 2, 2), name = "B"),
  mxAlgebra(B %*% t(B), name = "BBt"))
parameterSpecifications(model)
print(evalQuote("BBt", model, compute = TRUE))
print(formatMatrix(matrix(c(1.2345, .5678, .5678, 2.3456), 2),
                   dimnames = list(c("trait1", "trait2"), c("trait1", "trait2")),
                   digits = 2))

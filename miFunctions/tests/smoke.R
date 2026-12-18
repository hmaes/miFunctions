# Run with Rscript tests/smoke.R from the repository root.
if (!requireNamespace("OpenMx", quietly = TRUE)) stop("Install OpenMx before running tests.")
library(OpenMx)
# Restore the R print settings modified by the legacy source file.
oldOptions <- options()[c("width", "digits")]
source("miFunctions.R")
options(oldOptions)

stopifnot(
  identical(labDiag("a", 3), c("a11", "a22", "a33")),
  identical(labLower("a", 3), c("a11", "a21", "a31", "a22", "a32", "a33")),
  identical(labFull("b", 2, 3), c("b11", "b21", "b12", "b22", "b13", "b23")),
  identical(labTh("", c("x", "y"), 2), c("t1x", "t2x", "t1y", "t2y")),
  identical(labVars("mean_", c("x", "y")), c("mean_x", "mean_y")),
  identical(valDiag(2, 3), diag(2, 3)),
  myMean(c(1, NA, 3)) == 2
)
S <- valDiagO(1, .25, 3)
stopifnot(all(diag(S) == 1), all(S[lower.tri(S)] == .25), isSymmetric(S))
A <- valDiagLU(1, .2, .4, 3)
stopifnot(all(A[lower.tri(A)] == .2), all(A[upper.tri(A)] == .4))
x <- matrix(c(1.234, .567, .567, 2.345), 2)
formatted <- formatMatrix(x, list(c("x", "y"), c("x", "y")), 2)
stopifnot(identical(unname(formatted), round(x, 2)), identical(rownames(formatted), c("x", "y")))
model <- mxModel("test", mxMatrix("Full", 2, 2, values=1:4,
    labels=labFull("b",2,2), free=TRUE, name="B"),
    mxAlgebra(B %*% t(B), name="BBt"))
stopifnot(isTRUE(all.equal(evalQuote("BBt", model, compute=TRUE), model$B$values %*% t(model$B$values))))
printed <- capture.output(parameterSpecifications(mxModel("parent", model)))
stopifnot(any(grepl("model:test, matrix:B", printed, fixed=TRUE)),
          any(grepl("[b11]", printed, fixed=TRUE)))
cat("All miFunctions smoke tests passed.\n")

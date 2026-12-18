# miFunctions

R helper functions for OpenMx twin-methodology scripts, originally authored by
**Hermine Maes** (source header dated February 28, 2020).

This repository preserves the supplied `miFunctions.R` file unchanged and adds
examples, smoke tests, and a GitHub Actions workflow. It is a collection of
sourceable functions, not an installable R package.

## Getting started

Install OpenMx for your R version and platform, then run from this repository:

```r
install.packages("OpenMx") # once, if needed
library(OpenMx)
source("miFunctions.R")

labDiag("a", 3)
valDiagO(valD = 1, valOD = .3, dim = 3)
source("examples/basic-usage.R")
```

Clone or download a tagged version for reproducible analyses. Use a local file
rather than sourcing a moving remote URL in analysis scripts.

## Sourcing changes session options

The original file sets the OpenMx optimizer to SLSQP, checkpoint units to
iterations, and checkpoint count to one. It also sets R's display width to 120
and digits to eight, and prints OpenMx version information. Load OpenMx before
sourcing. These effects are intentionally retained for compatibility.

## Function groups

| Purpose | Functions |
| --- | --- |
| Parameter labels | `labLower`, `labSdiag`, `labOdiag`, `labFullSq`, `labDiag`, `labSymm`, `labFull`, `labFullR`, `labVect`, `labVars`, `labTh` |
| Matrix starting values | `valDiag`, `valDiagO`, `valDiagLU` |
| Descriptive helpers | `myMean`, `myCov`, `myCor` |
| Fit and parameter output | `fitGofs`, `fitGofS`, `fitGofT`, `fitEsts`, `fitEstCis`, `fitECIs`, `lrtSAT` |
| Model-specific expected values | `fitExpc`, `fitExpc2`, `fitExpb`, `fitExpo`, `fitExpm` |
| Parameter inspection | `parameterSpecifications` |
| Matrix formatting/evaluation | `formatOutputMatrices`, `formatOutputMatrix`, `formatMatrix`, `evalQuote` |

The expected-value printers assume particular MZ/DZ submodel and matrix names;
they are not generic extractors for arbitrary OpenMx models. Label helpers use
compact concatenated indices, which can become ambiguous for larger matrices.

## Validation

```sh
Rscript tests/smoke.R
```

The smoke tests cover representative labels, starting-value matrices, numeric
formatting, recursive parameter inspection, and evaluation of a named OpenMx
algebra. They do not certify every legacy output helper. GitHub Actions repeats
them on macOS with the release version of R and the available OpenMx package.

See [maintenance notes](docs/maintenance.md) for known legacy limitations.

## Contributions and attribution

Keep original authorship in the source header. Make proposed behavioral changes
in a branch and pull request, with a small reproducible example and relevant
tests. Avoid committing participant data, fitted models containing raw data,
credentials, or machine-specific paths.

## License status

The supplied file contains an author attribution but no explicit license.
No open-source license has been assigned by this repository setup. Confirm the
appropriate license with the copyright holder before offering licensed reuse.

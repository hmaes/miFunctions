# Maintenance notes

This first import preserves the supplied helper script, including its original
line endings and session-option changes. It does not include the separate
polycorMx project discussed elsewhere.

Potential follow-up changes should be reviewed and tested separately:

- Make session-option changes explicit in a setup function, rather than automatic
  when loading helpers.
- Replace partial field matching in fit-summary printers with documented exact
  OpenMx summary field names and add fitted-model regression tests.
- Clarify the intended input/output of `myCov` and `myCor`: both coerce their
  input to a numeric vector; `myCor` then calls `cor()` without a second vector
  or a matrix and is not a general correlation helper.
- Review `formatOutputMatrix`: its row and column naming loops assign after the
  loop expression, so they do not populate every label as intended.
- Cover one-variable label dimensions and multi-digit index ambiguity.
- Consider returning structured output invisibly from reporting helpers while
  retaining the existing printed presentation.
- Confirm the copyright holder's preferred license; none is supplied in the
  source file and none is inferred here.

The smoke suite checks representative working behavior only, not every helper.

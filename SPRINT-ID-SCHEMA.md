# Sprint Identifier Schema

New work uses `Sprint-NNNNNN` for integer sprint numbers 903 through 999999. Existing published three-digit records through Sprint 902 remain unchanged.

The shared generator validates `0 <= First <= Last <= 999999`, accepts integer inputs, discovers the plan containing the first requested sprint (or accepts `-PlanPath`), and formats new filenames, laboratory directories, and headings with six digits. Review/refinement publication gates continue at hundred-block suffixes `01` and `02`.

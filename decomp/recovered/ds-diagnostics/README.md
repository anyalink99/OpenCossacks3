# DS diagnostic messages

DsDiagnostics.Describe maps a TDiagnostic value to the shipped AnsiString format. The format expects a line and a column. The physical producer in decomp/experiments/ds-diagnostic-storage-20261126 emits the record header, declared text and terminator at each native use. The existing DS compiler owns formatting and dispatch. Same-size message edits require regeneration of the affected records and a whole-image edit build. Edited behavior has not been tested.

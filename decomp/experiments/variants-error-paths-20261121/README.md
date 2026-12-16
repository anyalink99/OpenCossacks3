# Delphi Variant Array and Conversion Error Paths

`VarArrayCreateError` raises the standard array-creation exception.
`HandleConversionException` distinguishes overflow, invalid value,
and exception re-raising. The two Pascal bodies occupy 216 bytes,
of which 132 lie outside the historical index.

Fresh MAP and full CFG are verified alongside the four exception classes,
the string resource, `AcquireExceptionObject`, and the matching `VarResultCheck`
overload. The bodies match byte-for-byte after binding. The runtime
retains ownership of exceptions and their resources.

From the repository root, run `python decomp/experiments/variants-error-paths-20261121/verify.py`.
[Proof](proof.json) stores boundaries, types, and verification data. Source-edit and
in-game behavior stages remain pending. The path to the EXE is described in
[CONTRIBUTING.md](../../../CONTRIBUTING.md).

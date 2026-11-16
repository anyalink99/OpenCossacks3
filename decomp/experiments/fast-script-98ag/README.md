# Variant SAFEARRAY clearing and dispatch

The original Delphi 7 Variant source in
`decomp/recovered/pascal-fast-script-98af/VariantView98af.pas` also yields the
SAFEARRAY coordinate walker, clear and deep clear, IDispatch conversion and
custom Variant dispatch error routines. This install layer uses that same
editable Pascal source.

Exact compiled and native control flow shows the nested coordinate walker
shares the parent array clear frame. The original SAFEARRAY APIs still resolve
through the PE import table, and allocation and deep clearing maintain their
original TVarData ownership. The dispatch conversion uses the published native
TObject.GetInterface body with the original register ABI and the original
IDispatch GUID. Existing Variant initialization and runtime ownership remain
native. Deep copy remains native because its original SAFEARRAY copy traversal
has a different code shape. No dependency is credited a second time.

Run `python decomp/experiments/fast-script-98ag/verify.py` through a shared claim.
Edit the shared Variant source and build the mixed EXE as described in
CONTRIBUTING.md to exercise a Variant SAFEARRAY clear or IDispatch conversion
with owned values. Full-image, edited EXE and runtime fixtures are pending.

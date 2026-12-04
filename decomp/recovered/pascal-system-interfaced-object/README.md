# Editable Delphi System for TInterfacedObject (source revision layer)

System.pas, SysInit.pas and getmem.inc are byte copies of pascal-system-source (= the pinned Delphi 7 reference
sources, decomp/reference/delphi7/Source/Rtl/Sys). D7SystemProbe.dpr is the compile harness of the
d7-system-unit-source-v1 producer; it retains TInterfacedObject (VMT, IInterface table, adjustor thunks) so the
compile links TInterfacedObject.QueryInterface/_AddRef/_Release, which
[delphi-system-interfaced-object-20261204](../../experiments/delphi-system-interfaced-object-20261204/README.md)
installs in place of three template stubs. The harness is not installed.

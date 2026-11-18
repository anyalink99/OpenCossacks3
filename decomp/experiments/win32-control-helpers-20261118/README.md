# Delphi Win32 value and common-control helpers

This layer installs 23 complete Pascal routines (369 indexed bytes). `Windows`
packs words, colours and ROP values and delegates memory operations to the RTL.
`Types` builds points and tests or offsets rectangles. `CommCtrl` wraps image
list masks, icon insertion and Windows messages for list-view items and columns.
The source entry point is `pascal-win32-control-helpers/Win32ControlProbe.dpr`.
It builds the same `Windows.pas`, `Types.pas` and `CommCtrl.pas` sources as the
separate Win32 value and ListView message layers.

The verifier checks each frozen native extent and its pinned IDR name, the
independent MAP bound, the complete CFG and every relocation. The two imported
entry points resolve to the same DLL exports in both images. `System.Move` and
`System.@FillChar` have exact reference-free CFGs from the pinned RTL catalog.
`Windows.MakeLong` is provided by the earlier accepted value layer. These five
boundaries carry zero new source credit. The new Pascal bodies replay to their
full native bytes.

Run `python decomp/experiments/win32-control-helpers-20261118/verify.py` to rebuild
the carrier and compare its proof. The [editable build instructions](../../recovered/README.md)
cover rebuilding the full EXE from the layer manifest. Changes to the shared
unit sources require refreshing the affected proofs in each layer that consumes
them. Intentional source edits and runtime behavior remain pending for this layer.

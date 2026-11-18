# Delphi ListView work-area painting and rectangle drawing

This layer installs three Pascal methods from `pascal-vcl-142/ComCtrls.pas`
and `pascal-vcl-142/Graphics.pas`. `WMPaint` uses the relocated DMT selector
15 and directly calls `DrawWorkAreas`. The drawing method uses the accepted
view-origin getter and `TCanvas.Rectangle(X1, Y1, X2, Y2: Integer)`.
Together the methods account for 65 indexed and 395 off-index bytes.

The proof checks the complete paint and drawing CFGs, the internal finally
entries, the rectangle overload at its call site, and the GDI import. The
native and compiled RTTI setter entries identify the four previously accepted
font, pen and brush methods. `TWorkAreas.GetItem` shares the accepted native
interval for the typed collection accessor and has its own exact dependency
proof. Those accepted intervals receive zero additional source credit.

Run `python decomp/experiments/vcl-listview-workarea-paint-20261118/verify.py`
to regenerate the MAP, validate ownership and replay the bodies. The
[editable build instructions](../../recovered/README.md) cover the complete
EXE path. Intentional source edits and runtime checks of work-area drawing
remain pending.

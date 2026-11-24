# Delphi 7 TControl.Hide

The recovery installs the 8-byte Delphi register-call body at `0x0048C05C`.
The carrier uses the pinned [Controls.pas](../../recovered/pascal-vcl-142/Controls.pas),
which matches the [stock Delphi 7 unit](../../reference/delphi7/Source/Vcl/Controls.pas)
byte for byte. The complete body clears the Boolean argument, calls the accepted
`Controls.TControl.SetVisible` entry, and returns. The probe keeps the body in
the detailed MAP. The probe exports and the Graphics overload receive no source credit.

Run `verify.py` with the recovery interpreter from the repository root. For a
source edit, change `TControl.Hide` in the carrier's Controls.pas, follow the
[editable build instructions](../../recovered/README.md), and exercise hiding
an existing control through the application. The method borrows `Self` and delegates visibility changes to
`SetVisible`. The installed layer replays its call to the game-image address
`0x0048BA54`. Source-edit and runtime stages are pending.

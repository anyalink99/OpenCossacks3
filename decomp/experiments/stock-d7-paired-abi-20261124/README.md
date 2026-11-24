# Stock Delphi 7 reader procedures and TRect overload

Three procedures nested in `TReader.ReadComponent` and the `TRect` overload of
`TCanvas.Rectangle` add 612 unique installed bytes. The 128 bytes outside the
historical chunks include exception cleanup paths. Both compiled units match
the stock Delphi 7 source snapshot byte for byte.

The reader proof identifies each source declaration and its enclosing routine
from the detailed MAP. Paired call sites establish the hidden EBP link, stack
cleanup and parent frame size. The fixed-slot exception proof checks the
complete control flow and address fields of each installed body. The enclosing
reader and exception runtime remain dependencies.

The canvas proof distinguishes both declarations by MAP lines, ABI and body
size, then freshly replays the previously accepted four-coordinate overload.
That existing entry provides the call binding for the 19-byte `TRect` body and
adds zero source bytes to this batch.

Run `verify.py` with the recovery interpreter from the repository root. For a
source edit, change the unit identified in `proof.json`, follow the
[editable build instructions](../../recovered/README.md), and exercise
component streaming or rectangle drawing through the owning application path.
The exception profile requires a fresh paired proof for changed code.
Source-edit and runtime stages are pending.

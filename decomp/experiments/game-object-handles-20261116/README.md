# Game object collision flag callbacks

Two complete Delphi 7 Pascal bodies at `00652534` and `00652574` add 127 unique
indexed bytes. The compiler MAP, complete source/native CFGs, native index bounds,
class cell, relocation identities, exact instruction replay, and exclusive interval
ownership are checked by `verify.py`. No source VMT, native helper, identity,
stub, or metadata receives source credit. The experiment imports the unchanged
stage 65 script runtime view and its native method bindings.

`TXSpaceChild` is identified independently by its native VMT name, 128-byte
owning extent, and relocated class cell at `0081EC58`. The new source borrowed
view has only a four-byte prefix; the game object view covers the collision
pointer at `Self+98`. The strict proof checks both actual pointer loads and
retained helper calls. The two source view VMTs are not installed.

The neighboring script callback `0064E3A8` was probed and deferred: its native
body consumes EBX without loading the stack argument, while normal Pascal
stdcall source yields 39 or 43 bytes instead of 40. `006509C0` uses an inherited
frame (`push ebp`) for its nested callee and remains deferred. Neither receives
source credit. Other adjacent collision flag callbacks are already accepted in
the remote ledger.

Run `python decomp/experiments/game-object-handles-20261116/verify.py` through
the shared claim guard to reproduce the source proof. The current full-image
checkpoint and behavior edit are tracked separately.

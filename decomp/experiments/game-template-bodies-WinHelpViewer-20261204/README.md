# Source revision: two WinHelp viewer template stubs as the stock TWinHelpViewer methods

No byte credit. The accepted template rows 0x46E75C (3 B, `GB0046E75C.TV0046E75C.sub_0046E75C`) and 0x46E930 (4 B,
`GB0046E930.TV0046E930.sub_0046E930`) of game-template-bodies-37 move into one revision layer that compiles the stock
unit WinHelpViewer (byte copy of reference/delphi7/Source/Vcl/WinHelpViewer.pas, the file pascal-vcl-142 also
carries; upstream.json). There they are TWinHelpViewer.CanShowTableOfContents (`Result := True`) and
TWinHelpViewer.NotifyID (`FViewerID := ViewerID`), the methods the TWinHelpViewer interface thunks jump to. The
builder is round 315's with the names changed; verify.py is the template revision verifier with COUNT/BYTES 2/7.
The other rows of game-template-bodies-37 stay.

Purpose: the thunk binding rule v1 (compiled-thunk-targets-20261130) binds a thunk operand only when the installed
target body carries the same unique MAP public as the thunk's compiled target. The template stubs carry stub names,
so TWinHelpViewer's thunk_8/thunk_11 operands (0x46E3D5, 0x46E3ED, 8 B) stay refused; after this revision a
compiled-thunk-targets batch binds them. The three TInterfacedObject operands of the same block (QI/_AddRef/_Release
template stubs 0x4076C8/0x4076F0/0x407704) need a System revision and are not covered here.

Owner decisions used: source revision v1 (2026-11-30). Behavior and source-edit tests: pending.

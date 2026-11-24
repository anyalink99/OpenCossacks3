# Updating window visibility

The stock Controls.pas routine derives a control's visibility from its state, creates a window handle when required and updates all child controls. Before sending CM_SHOWINGCHANGED it saves the new showing state. Its exception handler restores the old value and propagates the error.

The native index has the interval at 0048F91C without its method name. The previously accepted TWinControl.UpdateControlState calls this method at operand offset 55. The [verifier](verify.py) recompiles and replays the caller, checks the recursive call in UpdateShowing, and proves the complete exception graph, address bindings and replay using the versioned sparse exception checker. The complete 250-byte body includes 29 bytes outside the historical chunks.

The parent window and child control list retain their native ownership. Edit Controls.pas in the official-vcl-130 carrier and follow the [build guide](../../recovered/README.md). Exercise child visibility transitions and a showing-change handler that raises an exception. Source-edit and runtime testing remain pending.

# Delphi VCL edit, button and window callbacks

This layer installs 18 Pascal methods in `Mask`, `Buttons`, `Dialogs`,
`ExtCtrls` and `Graphics`. They cover masked-edit validation and focus,
speed-button keyboard and mouse handling, the dialog redirector window,
panel and timer callbacks, and graphics notification. The accepted bodies
add 157 indexed bytes and 1,187 bytes outside the frozen index.

Native and compiled VMT and DMT entries independently identify the methods.
The verifier checks compatible class sizes, complete control flow, exception
frames where present and exact imports or previously accepted boundaries.
All installed bodies replay to the full native intervals.

Run `python decomp/experiments/vcl-edit-button-and-window-events-20261118/verify.py`
to regenerate the carrier and proofs. The [editable build instructions](../../recovered/README.md)
cover the full EXE path. Intentional edits and runtime tests for input masks,
speed buttons, timer notification and the redirector window remain pending.

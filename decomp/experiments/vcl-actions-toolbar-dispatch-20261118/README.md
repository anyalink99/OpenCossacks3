# Delphi VCL action and control-message handlers

This layer installs six Pascal methods from `pascal-vcl-142/ComCtrls.pas`
and `pascal-vcl-142/Controls.pas`. It includes the `ActionChange` overrides
for ListView and ComboBoxEx, tab-caption updates, toolbar keyboard and button
dispatch, and the control mouse-wheel message handler.

The native and compiled DMT selectors identify the methods independently.
The verifier uses the existing Win32 dispatch checker to confirm class layout,
the complete ordinary and managed CFGs, named imports and accepted Pascal
boundaries. Each method replays to its complete native bytes.

Run `python decomp/experiments/vcl-actions-toolbar-dispatch-20261118/verify.py`
to regenerate and check the carrier. The [editable build instructions](../../recovered/README.md)
cover the full EXE path. Intentional source edits and runtime tests of toolbar,
mouse-wheel and action notifications remain pending.

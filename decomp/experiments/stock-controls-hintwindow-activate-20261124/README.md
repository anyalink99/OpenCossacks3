# Controls.THintWindow.ActivateHint

Wired the Delphi 7 body at `0x49399c` (487 unique bytes) into the main build. The historical index stopped at the first `ret`. The full graph includes 14 trailing bytes holding the `finally` handler entry, jump back to cleanup, and procedure return. The next declaration starts at `0x493b84`.

Fresh MAP, full CFG, and strict relocation/replay verify both exit paths. Verification recognizes D7 frame setup and teardown, four `DWORD` copies for the `TRect` parameter, and two indirect calls: the first bound to `AnimateWindowProc` and accepted `InitControls`, the second confirmed by the `Invalidate` slot in `THintWindow`'s VMT. Table `AnimationStyle` is matched against three named Win32 constants.

Editing starts in `decomp/recovered/pascal-vcl-142/Controls.pas`. Post-edit behavioral checks and window animation states remain pending.

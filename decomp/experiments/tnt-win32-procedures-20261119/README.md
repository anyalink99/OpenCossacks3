# TNT Win32 Window Procedures

`TWinControlTrap.Win32Proc`, `DefWin32Proc`, and `WMNotifyFormatResult` are installed totaling 468 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay confirm 420 bytes outside the fixed index. The constructor passes both addresses to `MakeObjectInstance` and stores the results in distinct fields. [Bounds](forecast.json) · [Proofs](proof.json)

The procedures use the existing `TMessage` and borrow references to the control and its prior window procedure. The code preserves IME routing and selects the notification format based on platform and window. `finally` restores the nested call counter. Ownership of the trap and handle stays with TNT and the control.

After editing, build the [full EXE](../../recovered/README.md). Test `WM_NOTIFYFORMAT`, Unicode IME input, nested window-procedure calls, and shutdown behavior. These checks remain pending.

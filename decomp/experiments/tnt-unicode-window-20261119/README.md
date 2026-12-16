# TNT Unicode Window Creation

`TntControls.CreateUnicodeHandle`, `TntComCtrls.CreateUnicodeHandle_ComCtl`, and six `CreateWindowHandle` overrides are installed totaling 567 unique bytes. Fresh Delphi MAP, full CFG, relocation, and byte-exact replay confirm 37 bytes outside the fixed index across two `finally` branches. [Bounds](forecast.json) · [Proofs](proof.json)

The wrappers pass the existing `TCreateParams` and wide class name. Creation selects the ANSI or Unicode Win32 path, and the common-control variant additionally sets the Unicode message format. The handle remains owned by the component. The temporary `UnicodeCreationControl` reference is cleared in `finally`. Class registration and subclass installation remain dependencies.

After editing, build the [full EXE](../../recovered/README.md). Test creating combo boxes, buttons, tabs, and hints with Unicode text, and verify clearing the temporary reference on both success and failure. These checks remain pending.

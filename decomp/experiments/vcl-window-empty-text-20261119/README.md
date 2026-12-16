# Empty Text Handling in VCL Controls

`TControl.DefaultHandler`, `TWinControl.DestroyWnd`, and `TCustomCombo.Clear` totaling 251 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. Returning or passing empty text references a null byte in the aligned literal area following the method body. [Bounds](forecast.json) · [Proof](proof.json)

The handler uses the message buffer, `DestroyWnd` saves the component text before freeing window resources, and `Clear` resets the text, list, and saved index. Buffer ownership stays with the component and caller per each API.

After editing, build the [full EXE](../../recovered/README.md). Test retrieving empty and non-empty text, preserving contents across window recreation, and clearing a combo box. These checks are pending.

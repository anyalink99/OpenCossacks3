# Editable Classes Procedures and IME Wrapper

Seven `Classes` procedures replace prior stock-DCU bodies at the same intervals. The batch includes list search, counter accessors, stream pointer setup, root component handling, and ownership checks. Accepted callers independently confirm owners including `OwnedBy`, `TList.IndexOf`, and `TFiler.SetRoot`.

`Controls.Imm32IsIME` uses the loaded library handle and the `ImmIsIME` function pointer slot. Accepted `InitIMM32` populates both slots, while `TScreen.GetImes` independently confirms the wrapper address. Both the dynamic call and the default zero-return branch are covered in the full proof.

[Verification](verify.py) recompiles two Delphi 7 carriers and reconciles MAP, full CFGs, ABI, and machine-code replay. Net gain is 109 unique bytes. Full build and edited-behavior testing remain for integration.

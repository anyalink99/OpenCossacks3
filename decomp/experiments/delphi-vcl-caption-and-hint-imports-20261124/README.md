# Buttons Caption Imports and Forms Hint Class

The `Buttons` table at `00448F70` contains ten entries for `BitBtnCaptions`. The destination array is located by its typical layout and the complete set of resource descriptors in writable data. The array itself is excluded from the import-slot search because it references the same descriptors.

The `Forms` table at `0047DE10` creates a reference to `THintWindow`. The MAP, the VMT with class name, and a previously accepted `SynEdit` consumer independently confirm the class and the address of the `HintWindowClass` slot at `008F3C14`. The installed slot is generated from a Pascal declaration with initial value `THintWindow`.

[Verification](verify.py) compiles both sources in the pinned carrier and reproduces the full initializer bodies and loader ABI. All 144 bytes are inverted simultaneously. The mixed build restores both tables and the single class slot from the new producers. Full EXE build and in-game execution remain at the integration stage.

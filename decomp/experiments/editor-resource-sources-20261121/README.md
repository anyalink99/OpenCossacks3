# Editable Forms and Windows String Tables

Sources in `decomp/recovered/source-editor-resources/` contain twelve Delphi text forms and 27 JSON Windows resource tables keyed by numeric ID and language. They assemble into 23,559 bytes of forms and 18,938 bytes of strings. Each entry binds its type, name or ID, language, and physical offset in the PE resource directory. Trailing padding of string tables is excluded from credit.

`verify.py` compiles the `ObjectTextToBinary` converter fresh with Delphi 7, verifies the stream structure of each form, assembles symbolic NASM representations, and compares every output against the native resource. Editing the caption of the argument editor changes exactly one expected byte. The map of installed ranges is recorded in `proof.json`; verifying that the modified form renders in the game window remains pending.

`check_data_build.py` runs an integrated test via the standard `decomp.py mixed build`. In a test copy of the original EXE, all 530,302 bytes across four new data groups are overwritten. Eighty standard blocks restore them and yield a byte-exact 5,768,048-byte image. All other bytes for this test come from the reference image. [Summary](mixed-check.json).

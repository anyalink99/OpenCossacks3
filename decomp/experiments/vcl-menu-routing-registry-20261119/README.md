# Delphi VCL Menu Routing, Registry, and Clipboard

16 bodies totaling 1,395 unique bytes are included in the local build. The group adds menu key and mnemonic handling, image updates and menu merging, access to registry string and integer values, and closing clipboard operations. [Body list](forecast.json)

A fresh build on carrier VCL129 confirmed MAP bindings to Pascal. Full CFG and ABI matching and relocation replay confirmed the original bytes. Items belong to the menu tree, registry keys are managed by the `TRegistry` instance, and the clipboard is owned by the existing `TClipboard`. [Proof](proof.json)

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy. Test the chosen edit in an isolated launch. For the registry use a temporary test key; for menus test mnemonics and reverting to the original menu after unmerging. Edit and GUI scenarios remain open.

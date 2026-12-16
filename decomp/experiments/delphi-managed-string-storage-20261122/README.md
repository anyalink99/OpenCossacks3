# Delphi Managed String Constants

The standard mixed builder reproduces 112 unique bytes of initial `AnsiString` slots: 84 bytes of `Variants.CText`, 12 bytes of `TypInfo.BooleanIdents` and `DotSep`, and 8 bytes each of `IniFiles.Values` and `Registry.Values`. The slots preserve existing Delphi HIGHLOW relocations. String headers and payloads remain at their original CODE addresses.

[Proof](proof.json) links all 28 slots to three fresh Delphi DLLs, exact MAP symbols, and already proven finalizers. Generated inputs are built from the strings, start addresses of the four pools, and Delphi alignment rules. XORing all 112 bytes in a private `opaque.bin` persists in a control build without producers; with the producers installed, the standard mixed builder restores the template exactly.

To reproduce, run `verify.py` under an active guarded run with the [four intervals](cases.json). For edits, use a separate clone, change the Pascal declaration, and update the pool binding before generating the layer. [Build a mixed EXE](../../recovered/README.md), then verify boolean serialization or Variant formatting in an owned process through shutdown. Source editing and in-game execution remain pending.

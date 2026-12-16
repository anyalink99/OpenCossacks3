# Additional Delphi Virtual Slots

4,453 additional method pointers across 743 classes are defined. For 3,708 slots, the matching slot of the immediate ancestor is used; its address must resolve to a previously confirmed Pascal symbol or a verified class method. Another 745 slots bind to a unique qualified method whose declaring class name matches the VMT name, named IDR map entry address, and native entry point (and unit name whenever available). Address matches without such links, along with all 5,253 fields from the first batch, are excluded.

The editable model `class-slots.json` specifies class, slot, and either inheritance or a qualified method. NASM receives symbol names and `equ` chains rather than a raw numeric table. `verify.py` checks class metadata, parent indirection, the PE relocation of every field, address and target pointer, previously installed ranges during selection, and an exact match after independently assembling a temporary NASM module with all 17,812 bytes inverted. Native methods carrying debug names remain external dependencies; no new instructions are installed in this batch.

For shared installation, `source_model(root)` returns the named fields and expression dictionary. Source, placement, and replay are verified in this standalone experiment; full main-EXE readiness is established by the shared checkpoint.

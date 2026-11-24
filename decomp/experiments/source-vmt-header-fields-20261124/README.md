# Source model for Delphi 7 VMT headers

Twenty-two thousand four hundred sixty-seven DWORDs are reconstructed from class identity, parent inheritance, named runtime methods, Delphi System.pas offsets, optional-table presence and fixed compiler layout. See proof.json for counts by field and construction rule. No byte is recovered by placing its original numeric value into an array of DWORDs. Class addresses and the remaining native method bindings are explicit fixed-image dependencies.

The semantic source rows are class-headers.json. Each identifies a class, a field and a construction operation. Only runtime method bindings carry a qualified external symbol. synthesize/verification uses a unique detailed IDR address with the correct segment translation, checks every value against the native field, and checks high/low PE relocation presence for pointer fields. For absent optional pointers, the separate relocation directory and null value must agree. Raw coincidences and unsupported fields remain opaque. System.pas native D7 VMTOFFSET definitions independently fix the field spans.

The installed assembly, challenge and edit workflow are documented in ../composed-vmt-storage-20261124/README.md.

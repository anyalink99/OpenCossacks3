# Steam callback record and fixed-array adapters

These 18 cdecl adapters belong to the table populated by TSteamCallbacksManager.Create. They present borrowed addresses to the script dispatcher. Delphi copies value-array arguments into stack storage before use. The declarations reproduce each observed copy extent and stack alignment. Slot 100 instead receives a by-value 9776-byte aggregate on the caller stack and takes the address of its first byte. The fields of that aggregate remain opaque.

The script declares slot 49 as OnUserAchievementStored. Its fixed 128-character achievement buffer is converted into an AnsiString before the script function receives its address. The remaining adapters are identified by table position. The manager, handler list, dispatcher and runtime remain borrowed dependencies. One other registered callback at slot 80 has a 491-byte body, including byte copies and stack probes, that remains outside this layer.

The verifier freshly compiles the C ABI adapters with Delphi 7 and verifies the whole instruction graph and typed relocation replay. The owner receipt checks all 145 serialized constructor assignments and each selected relocated function pointer. For each local dynamic array its RTTI receipt covers the source and native descriptors. The supported source-edit path is documented in CONTRIBUTING.md. Edited full-game behavior remains pending.

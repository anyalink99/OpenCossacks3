# Dialogs Resource Import Table

Delphi 7 emits a table at address `00440F9C` containing 15 entries for `ButtonCaptions` and `Captions`. Each entry has three fields: destination address pointing to a Pascal array element, source address pointing to a resource import slot, and a zero offset for a direct pointer.

Fresh compilation confirms order, values, and relocations. Accepted `Dialogs.CreateMessageDialog` independently binds both array bases. The initializer proves table entry, full CFG, and loader call. For source addresses, resource texts, shared descriptor shift, and independent import slots are verified. Search excludes the destination arrays themselves and inverts all bytes of the original table.

A boundary between two build blocks falls inside one entry; the generator uses the same address expression for both parts of the field. Mixed-build verification restores all 184 inverted bytes and compares both blocks in full. Full EXE verification and game launch remain for integration. [Reproducible check](verify.py)

# DLL and external routine names

1634 bytes of the PE import directory are emitted from the external declarations in the installed Pascal import-thunk layer. Each selected field records its declaration and linker offset. The detailed thunk proof binds the declaration to the original IAT cell. A fresh Delphi 7 link of the selected units checks every DLL and export in the resulting import directory. NASM reassembles the complete production chunk after all selected bytes in the template are inverted.

Run `python decomp/experiments/declared-import-names-20261128/verify.py` from a configured checkout. The existing descriptor order and image placement remain dependencies. Source edits that change the size or order of imports require relinking the directory. Edited loading and gameplay have not been exercised.

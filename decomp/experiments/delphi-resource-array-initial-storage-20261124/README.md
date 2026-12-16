# Initial Contents of Delphi Resource Arrays

The build now generates four arrays from typed Pascal declarations. Two `Dialogs` arrays hold references to resource descriptors; `Menus` and `Indy` arrays occupy initial PE slots of null managed strings prior to running the loader.

| Declaration | VA | Bytes |
| --- | ---: | ---: |
| Dialogs.Captions | 008F35F0 | 20 |
| Dialogs.ButtonCaptions | 008F3644 | 44 |
| Menus.MenuKeyCaps | 008F3D78 | 72 |
| IdComponent.IdStati | 008F78F8 | 36 |

[Verification](verify.py) compiles three Delphi 7 carriers. MAP, accepted init/finalization routines, and proven descriptors link source declarations to native addresses. Values, widths, bounds, and relocation types of every slot are checked. The mixed build restores all 172 tampered bytes from the new producers. Initial data are installed separately from loader tables. Full build and game launch remain for integration.

## Integration into main (2026-11-24)

During branch integration, other initial-data batches were installed after this batch, so their manifest rows follow its rows. The check was therefore updated to version `own-rows-v2` (`check` field in [proof.json](proof.json)). Instead of asserting equality of the entire project with "previous project plus own rows at the end", it separately compares this batch's rows against freshly derived rows and all other rows against the previous project. All other assertions remain unchanged.

The proof was re-pinned on the integration tree using option A: the batch's rows, its `.asm` files, and `proof.json` were removed, followed by `verify.py --install`. Freshly derived rows and `.asm` matched previous outputs byte-for-byte, and the rows returned to their exact position in the manifest so `project.json` stayed unchanged. In `proof.json`, only `verify.py` input hashes and the `check` field changed; tables and substitutions stayed identical.

# VCL Menu Streaming Load and Handle Rebuild

`TMenuItem.Loaded` and `RebuildHandle` totaling 266 unique bytes are installed. Fresh Delphi MAP, full CFG, relocations, and byte-for-byte replay are verified. [Bounds](forecast.json) · [Proof](proof.json)

`Loaded` flushes a deferred rebuild out of the reading state. `RebuildHandle` accounts for a merged menu, removes system items by position, and recreates the menu through its existing APIs when needed. The handle belongs to the menu item. `PopulateMenu`, `GetHandle`, and the Win32 system API remain dependencies.

After editing, build the [full EXE](../../recovered/README.md) and test loading, rebuilding a merged menu, and updating an empty main menu. These checks are pending.

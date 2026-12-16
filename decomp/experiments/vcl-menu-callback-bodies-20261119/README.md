# VCL Menu Callback Bodies

Nested `TMenu.FindItem.Find` and method `TMenuItem.SubItemChanged` totaling 237 unique bytes are installed. Fresh Delphi MAP, full CFG, and byte-for-byte replay confirm both addresses. The nested function address is verified via the line table and actual call operand. [Proof](proof.json)

The search preserves the link to the parent frame and stops on the first match. The child-item change method receives existing references and notifies the menu owner. `IterateMenus` and `TMainMenu.ItemChanged` remain dependencies.

After editing, build the [full EXE](../../recovered/README.md) and test traversing nested items, the change event, and main menu updates. These checks are pending.

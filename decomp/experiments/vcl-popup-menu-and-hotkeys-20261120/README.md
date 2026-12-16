# VCL Popup Menus and Hotkeys

Five bodies totaling 571 bytes from `Menus.pas`. [Bounds](forecast.json) · [Proof](proof.json)

`TPopupMenu.Popup` rebuilds the menu before calling Win32, accounting for
alignment, mouse button, and animation. The destructor removes the menu from
the list of registered windows. `InsertHotkeyFarEastFormat` formats access keys
in multibyte captions while preserving the dialog suffix. The batch includes
item addition and image list change notification.

The proof verifies `TPopupList` initialization, Win32 flag tables, relocatable
Delphi strings, and the reference to the `LeadBytes` set.
`TMenuItem.RebuildHandle` is already available from previously accepted source.

After editing, build the [full EXE](../../recovered/README.md) and verify in an
isolated windowed launch menu alignment, mouse button selection, East Asian text
captions, and closing and recreating the menu.
Edit and runtime checks are pending.

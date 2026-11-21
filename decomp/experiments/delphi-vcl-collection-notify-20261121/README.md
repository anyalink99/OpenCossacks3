# ComboBoxEx collection notification

TComboExItems.Notify now supplies 110 exact Pascal bytes at 0x45F4B8.
The carrier initializes added items and sends CBEM_DELETEITEM for the
native cnExtracting action while the owning control is live. The Delphi
declaration, notification ordinal, class hierarchy, item layout and virtual
slot are checked on both images. The existing Classes.Owner delegate,
Win32 SendMessageA and VCL handle/lifetime services retain their bindings.

The mixed project build entry is the source-edit route. An in-game test
should exercise adding, extracting, deleting and destroying ComboBoxEx
items. That test and source-edit validation are pending.

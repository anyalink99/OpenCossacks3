# TX64 mnemonic registration

The Delphi unit initialization builds the mnemonic library and registers 363 operand forms under 74 mnemonic names. The registry keeps its native global address. The paired finalizer releases the library. The library constructor and group lookup bind to previously accepted implementations; each AddForm appends an overload using the native description parser. The compiled declaration bodies retained to identify these calls contribute no source intervals.

Edit MnemonicRegistry.pas to change names, operand types or encoding descriptions. Follow CONTRIBUTING.md for the mixed build and source-edit path. Changes affecting string storage also require its producer to reflect the new spelling. The native format parser, architecture implementation and runtime behavior after an edit remain outside this proof.

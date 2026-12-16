# Delphi ScktComp Address Lookup and Error Routing

Eleven bodies from [ScktComp.pas](../../recovered/pascal-fast-vcl-120/ScktComp.pas) handle address-lookup completion, client/server mode configuration, service lookup, and forwarding exceptions to the application.

The batch is verified by fresh Delphi 7 compilation, MAP, full CFG, and byte-exact replay with relocations. Proofs confirm error resources, flag sets, class types, and method forwarding to `Synchronize`. The `TApplication` constructor and destructor confirm ownership of the `ApplicationShowException` pointer pair. For the remaining `AsyncInitSocket` call, argument passing in `Open` and `Listen` is verified.

Bodies are included in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). `AsyncInitSocket`, external calls, and global state remain native-image dependencies. Source-edit and in-game behavior tests remain pending.

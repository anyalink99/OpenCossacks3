# Delphi ScktComp Activation, Event Handlers, and Lifecycle

Wired 24 bodies from [ScktComp.pas](../../recovered/pascal-fast-vcl-120/ScktComp.pas). They handle client and server activation, read/write events, thread creation and destruction, and component shutdown.

Verification repeats Delphi 7 compilation, checks MAP and full CFGs, validates interval owners, and replays bytes with relocations. Fresh code preserves object, handler, and WinSock argument types.

The manifest includes these bodies in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Windows and WinSock calls and external state retain their prior owners. In-game behavior and source-edit tests remain pending.

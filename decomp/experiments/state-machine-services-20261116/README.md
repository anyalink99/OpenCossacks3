# Game state-machine file, parser and variable services

Twelve complete Pascal bodies add 687 unique indexed bytes. The pinned Delphi 7
compile, MAP, complete compiler/native CFG, index extents, borrowed class sizes,
strict relocation identities, exact replay and exclusive interval ownership are
checked by `verify.py`. Retained methods, runtime stubs and source VMTs receive
no source credit. The native target addresses and checksums are in
`targets.json` and `proof.json`.

The source views cover the live machine's current state at `Self+08`, owner tag
at `+10`, variables at `+18`, argument list at `+1C`, and file name at `+20`.
The runtime's library manager is at `+4C`. Managed string fields are borrowed;
the source views are never allocated or copied as owning objects. Parser
Boolean argument order is preserved exactly by the Delphi call proof. The
argument record has key/size/enabled/type fields at +04/+08/+0C/+10, and the
data setter calls the unchanged native `System.Move` through the real Pascal
intrinsic. File
loading saves/restores the owner tag on the normal path, as does the native
callback; exception unwinding is not claimed.

`StateMachineGetNameByIndex` at `006C3F0C` was probed and deferred: the native
body saves the machine object in EBX, while the bounded source uses EAX and is
six bytes shorter. Other neighboring source bodies are outside this claim.
The full-image checkpoint and behavior edit remain separate.

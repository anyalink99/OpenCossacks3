# Delphi socket status and error callback

ScktComp.CheckSocketResult installs the complete 183-byte Delphi body at
0x5AAD90. The source keeps the original WSAEWOULDBLOCK result and the
optional thread-local error notification. The carrier models the leading
TLS word explicitly so the callback is read at the original offset.

The verifier checks the two paired GetTls calls and four-byte reads at
offset 20, the integer callback argument in EAX, the ESocketError class
and the identical error resource. The TLS and resource storage remain
borrowed from the native image. Only the function body is installed.

To validate an edit, use the mixed project build entry and exercise
success, WSAEWOULDBLOCK, an installed per-thread callback and the default
error exception in an owned loopback fixture. Source-edit and in-game
testing are pending.

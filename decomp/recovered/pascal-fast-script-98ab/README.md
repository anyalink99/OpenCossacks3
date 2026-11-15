# Indy Windows sockets and UDP

The installed methods come from the original Delphi 7 Indy source. They
cover Windows socket and address conversions, descriptor sets, socket handle
state, peer and local binding, UDP component activation and packet callbacks.

The engine retains ownership of its Winsock procedure table and shared
stack object. The existing handle lifecycle and original constructors,
destructors and callbacks are called with the original Delphi ABI. Buffers
passed to the socket operations remain caller-owned. The installed scope
preserves the native WSA initialization and procedure lookup paths.

Edit the named Pascal methods and reproduce the original body proof by running
decomp/experiments/fast-script-98ab/verify.py through a shared claim. For a
behavior change, build the mixed EXE following CONTRIBUTING.md and use
an owned local socket fixture that exercises the selected state transition.
The source edit and runtime fixture remain pending.

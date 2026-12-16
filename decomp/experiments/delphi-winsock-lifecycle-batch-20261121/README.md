# Winsock Loading and IdWinSock2 Lifecycle

Six Pascal implementations reproduce 530 EXE bytes. Paired startup and shutdown tables confirm ownership of the load and unload procedures. Checking all 112 entries of the Winsock table establishes ownership of the dispatcher. A call from the verified virtual constructor of `TIdStackWindows` binds `WSAStartup` with its exact `stdcall` signature.

Full control-flow graphs, resource strings, the `WSAStartup` pointer type, named imports, all relocations, and exact replay are verified. Source edit and behavioral checks remain open.

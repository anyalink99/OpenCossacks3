# Initialized DATA globals, batch 15 (IG13 route + BSS-pointee import cells): the Indy WinSock function-pointer cells and four System BSS cells

Code: initialized-globals-13-20261204 with its own prefix `initialized_globals_15_01/` (cell-mode "both") and two changes:
* discover.py (as initialized-globals-14-20261204, coordinator decision D-DATA10-1): every target left without a
  non-`dep_` object by the first layer cover is covered again by the remaining layers, not only `dep_` DATA stand-ins
  (BSS `dep_` readers such as unit finalizations otherwise hid the declaring layers);
* plan.py (owner question Q-DATA10-1, recommended option): a linker import cell C (native DATA, relocated) that a pinned
  link_proof patch binds to a compiled import cell C' is owned when the compiled value of C' is a public, non-`dep_`
  BSS variable of the layer's detailed MAP (module blocks `C=BSS` of segment 0002), the native value of C lies in the
  native BSS section, and, as layout witness, for every declaring module native pointee - compiled pointee is one
  constant over at least two such cells. The cell is owned as a 4-byte pointer to its variable; the BSS variable
  itself (no initialized bytes) is not claimed.

| Cells | Pointee module | Count | Bytes | Layers |
| --- | --- | ---: | ---: | --- |
| accept, bind, closesocket, connect, getpeername, getsockname, getsockopt, gethostbyaddr, gethostbyname, gethostname, htonl, htons, inet_addr, listen, ntohl, ntohs, recv, recvfrom, select, send, sendto, setsockopt, shutdown, socket, WSAGetLastError | IdWinSock2 (BSS 0x904140..0x9042F3; delta native-compiled 0x4E48B8 in both layers) | 25 | 100 | pascal-fast-script-98ab |
| getservbyname, getservbyport, WSACleanup, TransmitFile | IdWinSock2 | 4 | 16 | pascal-network-indy-20261115 |
| DispCallByIDProc, SafeCallErrorProc | System (BSS 0x8FD000..) | 2 | 8 | pascal-com-activation-20261120 |
| CmdShow, MainThreadID | System | 2 | 8 | pascal-vcl-window-graphics |

Cells 0x8FBA74..0x8FCDDC (selection.json). Discover on guarded inventory v6 5,605,731 (main 3b78b3e4e) plus the
DATA9/DATA10 revisions and IG13/IG14/CLP-7 scratch-installed in the clone (work/data10-chain2):
`{"targets": 1139, "layers_compiled": 250, "pointer_bytes_by_rule": {"bss": 132}, "objects": 33, "fields": 33, "bytes": 132, "pointers": 132, "layers": 4, "mismatch_bytes": 0}`.
Install after initialized-globals-13/-14-20261204; independent of their bytes (disjoint cells).
Pending: owner answer Q-DATA10-1; source-edit/runtime stages; full-EXE checkpoint (integrator).

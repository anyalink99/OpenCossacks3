# Additional networking source

Two original Delphi 7 Pascal methods enter the main mixed EXE:
`TIdSocketHandle.Bind` (276 indexed bytes plus 12 cleanup bytes) and
`ScktComp.Startup` (137 indexed bytes plus 12 cleanup bytes). The full
inventory, source lines, MAP, CFG, named ABI, relocation and replay evidence
are in `../../experiments/network-more-20261117/proof.json`.

`Bind` acts on a native-owned socket handle and retains native socket and
exception services. `Startup` writes the native 400-byte `TWSAData` record and
retains WinSock and exception services. No socket, exception or data object
becomes owned by the carrier. The two selected implementations replace 437
opaque bytes in the mixed image; adjacent services and lifecycle stay native.

Reproduce the proof and whole image under an owned coordination claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/network-more-20261117/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

For an intentional edit, copy the project to an owned `.local` experiment and
use `python decomp/decomp.py mixed build --project .local/my-network --allow-changes`.
The fixed slot and ABI restrict supported edits. Source edit and network runtime
behavior for these two methods remain pending. Replacing the native socket
lifecycle and WinSock boundaries requires a separate checked increment.

# Delphi 7 PsAPI

The mixed build installs the stock Pascal loader, `GetProcessMemoryInfo` wrapper and paired unit initialization and finalization. The [carrier](../../recovered/pascal-psapi-20261122/PsAPI.pas) preserves the Delphi 7 reference source with LF line endings.

The [proof](proof.json) identifies the loader through its Win32 thunks, 24 ordered API-name operands and corresponding private BSS cells. The wrapper's two calls and the paired startup table identify the remaining native bodies. Fresh Delphi MAP ownership, complete control flow, register ABI, relocations and byte-exact replay cover all 547 bytes. The scoped MAP-bound mixed builder restored all 547 body bytes after they were inverted in the template. The API-name objects retain their native storage in this batch.

Run `verify.py` under the active batch claim. To edit the body, reproduce its fixed-slot proof and [build the mixed executable](../../recovered/README.md). Exercise loading and the memory-information path in an owned process. Source-edit and runtime stages are pending.

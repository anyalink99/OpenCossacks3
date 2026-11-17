# Exact serialized acceptance of the action family

The original fresh producer and all ownership/ABI/body checks passed, but its
default verifier compared in-memory interval tuples with the JSON arrays read
from the frozen proof. Python treats those types as unequal. The original
source, verifier, full proof and87 input pins remain unchanged.

This wrapper freshly executes the same producer, source audit, ownership/layout
contracts and installed-layer checks. It compares the canonical serialized report
byte-for-byte with the original frozen proof. No field is omitted or normalized
away; tuple/list representation is the only difference serialization resolves.
The additional pin inventory preserves every original input and pins this wrapper,
the original proof and original manifest. Tests require exact array/tuple equality
and reject modified interval bounds, body bytes, order or missing ABI evidence.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/action-family-acceptance-20261118/verify.py
```

This is the ledger's current acceptance route. The frozen original verifier is
historical evidence, not the reproduction command. Source credit remains exactly
15 bodies /718 bytes. The checkpoint performs this fresh proof once; no separate
build.py in this wrapper directory requests a duplicate producer call.

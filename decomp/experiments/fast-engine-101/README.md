# Fast engine 101 proof

Claim `0efd3e43-bd75-43b3-818c-ac23e435c0f8`, actor Niotid.
Eight selected group functions matched on the first source compile: 721 bytes,
all indexed. No discarded variants or unknown incoming ABI assumptions.

The ABI record cites inspected native callers, callees and layouts. `build.py`
uses the unchanged prior strict native/MAP/CFG/prove_body/replay implementation.
`verify.py` additionally checks source pins and interval ownership. No checker
relaxation or native-byte container is introduced. Only API-listed exact bodies
are installed; native anchor bodies remain outside the layer.

Run `python tools/recovery.py run --claim
0efd3e43-bd75-43b3-818c-ac23e435c0f8 -- python
decomp/experiments/fast-engine-101/verify.py` in an active authorized claim.
Proof creation used `verify.py --freeze --install`; reruns use the default path.
No repeated historical/full-image/game checks were performed here. Aggregate
full-image validation is handled by the parent; runtime and edited behavior are
pending and are not represented as passed stages.

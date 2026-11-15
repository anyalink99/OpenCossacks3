# Formation corner proof 102

Four complete Pascal corner bodies, 836 indexed bytes, exact after initial
source plus one evaluation-order correction. Claim:
`c9418fe3-eccc-4b48-853f-bc800b1972e2`, actor Niotid.
Two column-center candidates were deferred for frame/register layout and removed
from installed source; see abi.json. No deep variant search was performed.

Run `python decomp/experiments/fast-engine-102/verify.py` using the configured
Python under the recovery guarded run and current claim. Proof generation used
`verify.py --freeze --install`; subsequent runs use the default command.
The unchanged strict native/MAP/whole CFG/relocation replay implementation proves
all four bodies. Inputs, source hashes and interval ownership remain checked.
Fresh compiler archives live under `.local/engine102`. No historical full
validation, game execution or edit behavior test was run. The integrating parent
handles the aggregate whole EXE baseline; runtime/edit stages remain pending.

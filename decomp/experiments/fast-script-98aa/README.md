# Exact official JPEG Pascal adapters

Fresh pinned Delphi 7 compilation uses the original Pascal wrappers and
original IJG compiler inputs. The selected Pascal bodies have distinct native
index ownership, MAP and full CFG bounds, independently established ABI
bindings, strict relocation proof and linked replay. The C codec object
bodies, the inline ASM conversion adapter, and the constant-result flush
adapter earn zero source credit.

The indexed whitelist and its complete replay evidence are in proof.json.
Nonselected exception paths and decode internals remain native. Reproduce
under a shared claim with `python decomp/experiments/fast-script-98aa/verify.py`.
Source-edit and game behavior checks are pending.

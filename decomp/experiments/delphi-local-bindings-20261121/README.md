# Bindings to Classes and Existing Owners

The installed functions use Delphi VCL, SynEdit, and TNT sources.
The batch covers window and Unicode control creation, toolbar menu layout,
bitmap contexts, dock painting, image lists, and handling file drops
into the editor. Classes retain ownership of data, method tables, and window
resources. Addresses and dependency types are recorded separately in the verification plan.

Fresh DLLs and MAPs are reconciled against full CFGs, ABI, relocations, and replay.
Each class pointer is verified via relocation, VMT header, instance size,
and native metadata. Bindings from already accepted bodies are reused
after re-checking code on both sides and repeating replay.

From the root, run `python decomp/experiments/delphi-local-bindings-20261121/verify.py`.
For test edits, follow the [build guide](../../recovered/README.md).
Test edits and in-game behavior verification remain for the next stage.

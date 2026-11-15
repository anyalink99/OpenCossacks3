# Unicode UI source recovery — 16 November 2026

This increment installs **76 original Tnt Unicode 2.3.0 Pascal bodies** into
`decomp/recovered/project.json`: **5,192 unique indexed bytes**, plus **260
outside-index bytes**. The latter comprise 230 bytes of complete cleanup tails
and the separately bounded 30-byte component-helper comparison callback.
Aliases and unselected candidates receive no credit. The fixed index denominator
is unchanged. Sources and their original license/provenance remain in
`decomp/recovered/pascal-fast-tnt-112/` without modification or duplication.

## API and ownership

The selected API covers Unicode control text/hint retrieval, stored captions,
component-helper lookup, action caption/hint getters and link comparisons,
edit/combo selection positions and text, list-box string retrieval and insertion,
property-streaming helpers, menu labels, accelerator handling and wide string
name lookup. `selection.json` gives the exact methods and native owners.

The Pascal classes retain their original Delphi declarations and ABI. Managed
WideString results follow the compiler's reference/copy/cleanup conventions.
Control, action, collection, reader and helper pointers refer to existing native
objects. `WideControlHelpers` remains the native owning `TComponentList`, created
with `OwnsObjects=True`; the separate pending-window list is non-owning. The
complete independently named initialization routine distinguishes these stores.
`RuntimeUTFStreaming` is identified through its complete, independently named
Boolean initializer. Neither global is allocated or initialized by this layer.

The comparison callback reads the helper's component reference and compares it
with a borrowed target; it does not acquire ownership. Source-only layout views
are not substitutes for native construction or destruction. Constructor and
managed cleanup proofs establish the selected ABI and exact bytes, not a runtime
lifetime test.

## Dependencies removed and retained

The installed implementation of each selected body now comes from maintainable
Pascal, including the comparison callback omitted by the fixed native index.
Accepted source APIs and original named native methods provide explicit call
boundaries. RTL overload identities use complete bounded proofs; preserved
zero-credit runtime dependencies remain separately identified and are not
installed or counted as Pascal source.

Native VMT/RTTI, interface GUID storage, the owning helper-list initialization,
OS/window APIs, retained controls and unselected routines remain dependencies.
This task does not replace their lifetime or data ownership. Their next useful
increment is source-owned helper initialization and controlled Unicode input/
selection fixtures, followed by window-message and actual game-editor tests.
No standalone subsystem or independence from the original image is claimed.

## Evidence and reproduction

`build.py` uses the unchanged pinned Delphi compiler profile and existing strict
CFG, constructor, ABI and relocation checkers. `verify.py` checks the original
source hashes, MAP line ownership, complete native/compiler CFGs, exact replay,
all index owners, other installed layers and accepted intervals. The callback is
bounded by independent IDR entries at `008D692C` and `008D694C`; its actual return
ends at `008D694A`, so the two alignment bytes are excluded.

`proof.json` and `inputs-sha256.json` are immutable expected evidence. Preparation
uses the unchanged discovery carrier only to make the exact proposed manifest
reviewable; it does not claim a fresh final validation. The aggregate checkpoint
freshly compiles this batch once and compares the full report, then builds one
current full EXE through the authenticated cache, checks the whole baseline image,
ledger and historical input preservation. Unchanged historical suites are reused
by their protected inputs, not claimed to have been rerun.

From the repository root, using the configured recovery Python environment:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/unicode-ui-20261116/verify.py
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim CLAIM_UUID --storage SHORT_OWNED_STORAGE --cache CANONICAL_CACHE --workers 2
python tools/recovery.py publish --claim CLAIM_UUID
```

The existing networking checkpoint adapter handles the already documented JPEG
compiler sidecars; this increment changes no compiler, shared checker or cache
policy. Detailed deferred discovery reasons are in `deferred.json`; partial or
ambiguous matches are not installed. The unsuccessful historical-effects probe
remains local and contributes zero bytes.

## Supported editing path and pending stages

Edit the named Pascal methods in `pascal-fast-tnt-112`, preserve their class,
register/stack and managed-result ABI, and rebuild the recovered project:

```powershell
python decomp/decomp.py mixed build --project recovered
```

The exact-recovery verifier deliberately rejects changed behavior. An intentional
edit therefore needs its own owned project/proof refresh and corresponding
behavior fixtures. Useful first scenarios are Unicode selection clamping,
caption/hint precedence and wide string name lookup. Other installed methods
sharing an edited source unit are affected dependencies and must be reviewed.

**Source edit → changed full EXE → behavior verification is pending.** No game,
GUI interaction, rendering, profile changes or native allocation/destruction
fixture was performed for this byte-preserving increment. Baseline equality
is separate from those stages.

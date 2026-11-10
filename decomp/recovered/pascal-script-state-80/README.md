# Script state API, batch80

502 editable callbacks are installed by the `script-state-80` layer in
[`project.json`](../project.json): **50,560 indexed /50,965 complete native bytes**.
405 complete cleanup/continuation bytes are outside the fixed index and do not
increase its denominator. This is an increment of the Script API, not completion
of the game-object, GUI, player or scripting subsystems.

| Methods | Bodies | Indexed bytes | Complete bytes |
| --- | ---: | ---: | ---: |
| Game-object state, hierarchy, animation, movement and properties |201|21,288|21,425|
| Groups and formations |76|6,378|6,456|
| Player, army and brush state |91|11,782|11,861|
| GUI controls, fonts, lists, minimap and formatted text |79|8,494|8,605|
| Scalar/vector/string, stream and regex utilities |55|2,618|2,618|

`ScriptObjects80.pas` contains the recovered callback bodies. Native methods and
value operations are named explicitly in `ScriptNative80.pas` and
`ScriptGuiNative80.pas`. Their raising carrier implementations are linkage
boundaries: they are never installed, executed by the game, or credited as source.
`ScriptGlobals80.pas` declares references to retained native live storage.
`ScriptProbe80.dpr` preserves compiler metadata for proof and is not a game entry.

## Types, ownership and native boundaries

- `TVector3/4` are naturally aligned records, not packed records. Their widths
  remain12/16 bytes; real-source probes also check four-byte field alignment.
  True record results and explicit out-record parameters are distinguished at
  native calls. The complete body proof checks registers and call identities.
- Object/group/player/control classes are borrowed prefix views of native objects.
  Native VMTs, constructors, factories, collection membership and destruction
  remain native. Never call the source placeholder constructors or allocate, copy
  or free a borrowed prefix as an owning native object. Calls to the retained
  native progress-behavior/regex constructors allocate their original full native
  extents, not these source prefix extents.
- `PPresetNameView` is only a borrowed name prefix; it is not an owning movement
  preset117 or manager preset120 record. Flexible grid cells and GUI tabs are
  borrowed views too. Array bounds, reverse loops, nil behavior and original
  inclusive-loop quirks are preserved by the complete byte proof.
- Native AnsiString/WideString slots keep their native owner and lifetime. No
  source initializer, finalizer, BSS or VMT is copied into the game. The direct
  `LocalWideArguments` and indirect `WideArguments` access paths intentionally
  bind to the same native256-slot WideString array. They are not duplicate arrays
  installed in the EXE. Enum-name tables and default vectors remain native live
  globals, not replacement literals.
- The unused opaque callback-address pair describes storage only; it provides no
  authority to invoke an unknown method signature. Unmatched callback-clear
  methods are not installed.
- File-stream and regex wrappers preserve native allocation/free behavior and
  raw-handle preconditions. The stream reader preserves the original undefined
  result when no stream exists; it does not invent a default. Some object methods
  similarly require a valid native object despite another wrapper having a nil
  check. These are original API preconditions, not new guarantees.

Four original GroupExtPoints registration literals have an extra trailing `)`.
The verifier records those exact four exceptions when comparing ABI metadata;
the original declaration bytes and registrars are unchanged. Script signatures
are not used to guess the ABI of opaque VM/interpreter internals.

## Editing and verification

From the repository root, under the normal shared-claim guarded workflow:

```powershell
python decomp/experiments/script-state-80/verify.py
python decomp/experiments/script-state-80/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

The demonstrated edit changes the `ScriptMaxFloat` comparison from `A>B` to
`A<B`, producing a complete EXE and checking the resulting changed behavior.
Fixed native field widths, ABI, storage ownership and entry slots remain
constraints on further edits; new semantics require their own behavior checks.

The proof uses the existing strict whole-body/CFG/SEH/HIGHLOW, class and retained
global checkers. There are no register/ABI/opcode normalizations or new native
code analyzers. Two fresh qualification compiles agreed before integration.
The real-source layout executable checks163 widths, offsets, alignments and
prefix extents.2,285 corruption probes cover body truncation/opcodes, MAP bounds,
callee identities, SEH handlers, relocations, class/global identities, ownership,
declarations and assertion-disabled execution.

Owned complete-image CPU fixtures exercise12 installed scalar/state callbacks,
including nil handles, nil frame-animation properties, byte truncation and a
source-edited comparison. Context/Resolve are explicit models. This evidence
does not cover natural game frames, the script VM/compiler, GUI rendering, native
managed-data lifetime, filesystem failures or exception unwinding. The game,
PE entry, Steam, installed assets, mods and profiles are not executed or changed.

Complex rotation setup, castle/group-delay and selected GUI font/list methods
remain native after code-generation/managed-lifetime mismatches. Captured-frame
helpers and unresolved callback ABIs remain deferred. SynEdit79 is a separate
deferred task and adds no source credit here. See the [experiment evidence](../../experiments/script-state-80/README.md).

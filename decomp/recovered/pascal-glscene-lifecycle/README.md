# GLScene Lifecycle and Texture Boundaries

New scope: **22 complete Pascal bodies / 2,126 bytes**, of which **2,083 are inside
the pinned index and 43 are outside the index**. All 22 candidates of this stage were
accepted; the previous 93 bodies remain unchanged in their separate earlier carriers.
Full list of overloads, addresses, and source lines: [API.md](API.md).

## Supported Scope

13 constructors: affine/texpoint/byte lists, silhouette/base connectivity/connectivity,
direct scene object, fog, color/default-initialized color, texture image, shader, and
material library. Nine more methods: scene `ReadState`, image class lookup, color
`DefineProperties`, lazy `GetPicture`, `SetImage`/`SetImageClassName`,
`PushModelViewMatrix`, and `Apply`/`UnApply` of the extended texture item.

These are original methods using the original Win32 Delphi register ABI. The hidden
constructor `DL` parameter distinguishes an external factory call from an `inherited`
call; `@ClassCreate` and `@AfterConstruction` remain original runtime routines. The
carrier type itself must not be treated as the owning layout of all native classes. A
selected constructor is safe as a replacement at its original engine call site with the
original native VMT/allocator; native objects must not be allocated using
`SizeOf`/`InstanceSize` of historical `TGL` views.

## Types, Ownership, and Boundaries

`TAffineVector` is 12 bytes, `TTexPoint` is 8, `Byte` is 1; growth delta in the
verified constructors is 16. Constructors preserve initialization order and `inherited`
calls, nested list allocations, and original runtime cleanup branches.
Silhouette/connectivity own their lists within the original object context; do not pass
borrowed lists into owning releases and do not `memcpy` native objects. Having a
constructor's source does not prove the class's full lifecycle.

`TGLColor` stores a 16-byte RGBA vector. Native stream callbacks `Read`/`Write` have
verified full bodies but remain native identities with no source credit. Managed
`AnsiString` and `var`-string parameters preserve D7 widths and reference lifetimes.
`GetPicture` returns a borrowed cached picture owned by the image object. `SetImage`
and `SetImageClassName` preserve original freeing/replacing of `FImage` and setting of
the `Code`/`Data` callback. Do not transfer deallocation responsibility across owners.

A method pointer is 8 bytes (`Code`/`Data`). `NativeCallbacks.pas` in the proof
experiment describes two partial borrowed ABI views: native picture `Invalidate` uses
virtual slot `+$34` instead of historical dynamic dispatch; texture event `Code`/`Data`
uses `+$48/4C` instead of `+$40/44`. Their full callback bodies are proved separately;
views/adapter DLLs are not installed and do not count as additional source. Do not
create/copy/free native objects through these views. Fixtures instantiate only their
own Pascal instances.

`FindGLTextureImageClass` reads the original engine-owned `TList` registry. Its BSS
storage is established via a named MAP and an independently located native writer:
seven named image classes are registered in it; the writer, `TObject.Create`,
`TList.Add`, and the native `TList` VMT are verified by full strict identities. Zeroed
neighboring BSS slots are not accepted. Registration and registry storage remain native.
`TGL` names in carriers do not rename native `TOSW` RTTI.

`PushModelViewMatrix` preserves native dynamic array ownership. Checked `kind=17`,
`element size=64`, `elementType=0`, `variantType=-1`, `elementType2=0`, and
`GLScene`/`OSWScene` unit identities of the full RTTI descriptor. An anonymous ordinal
is a name, not behavior. The OpenGL procedure slot is proved by its own
`wglGetProcAddress("glActiveTextureARB")` loader assignment, IAT import identity,
Win32 `stdcall` ABI, and intermediate pointer cell. The DLL loader export serves to
retain the proof and is not installed into the game.

## Body Completeness and Verification

Three old index intervals stopped short before their `finally` handler: `ReadState`,
`FindGLTextureImageClass`, and `SetImageClassName`. New independent
frame/relocation/continuation proofs add their tails (12+17+14 = 43 bytes); the index
and denominator 2,997,258 do not change. The new EDX-zeroed `finally` and constructor
cleanup are accepted only via dedicated narrow proof helpers. General graph/address/SEH
checkers were not altered. Passing arbitrary `FS` instructions under the earlier
recovery profile remains forbidden.

6,728 owned CPU checks exercise container sizes/initial values, storage, triangle
geometry, color/fog/shader/material/direct-object constructors, image
registry/setters/lazy picture, normal scene streaming `ReadState`, and borrowed
callback ABI views. 64 deliberate failures after the inherited affine constructor
confirm single destructor unwind. This is not a mid-constructor OOM test, not proof of
leak freedom, and not a native renderer/context-loss check. 11 test methods with
negative mutations check `FS`/stack/runtime/relocations, RTTI fields, procedure
name/import, and neighboring registry slots. The game was not launched; the exact full
EXE baseline is preserved.

## Build and Edits

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/glscene-lifecycle-20261025/verify.py
python tools/recovery.py ledger --check
python decomp/decomp.py batch init --source recovered --project .local/my-lifecycle
python decomp/decomp.py mixed build --project .local/my-lifecycle --allow-changes
```

Edit an installed overload from `API.md`. The fixed-slot backend requires preserving
ABI, compiler root addresses, instruction sizes/boundaries, and proved references.
Changing default literals is possible only within these limits with fresh verification;
body growth, altered allocation flows, or callback/layout changes require a separate
backend/proof. Editing an uninstalled helper or carrier startup does not change the
game. In-engine behavior of arbitrary edits was not tested here. Stage status for this
scope: recovered and integrated with CPU fixtures; GLScene as a whole is not declared
complete.

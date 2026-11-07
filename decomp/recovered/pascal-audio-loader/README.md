# FMOD named loader increment

FMOD_Load and FMOD_Unload are actual installed Pascal:2 bodies/3921 indexed bytes.
The226 decorated export names and destination slots are independently identified,
including exact null terminators, disjoint slots and zero initial state. Every
name is a full hashed dependency of the installed source proof.

FMOD_Load first unloads the previous module, selects fmod.dll for a nil name,
loads a library and resolves all226 pointers. A failed load returns False and
performs no lookups. A successful load returns True. FMOD_Unload releases an
existing handle and resets it to zero; repeated unload performs no second free.
Export slots remain unchanged on unload and must never be called afterward.
The original native module-handle and export storage are retained; carrier DLL
initialization/finalization and support helper bodies are not installed/credited.

The historical Firelight interface/types/license remain in fmod.pas. Twelve
additional native exports have unknown call signatures and stay explicit opaque
Pointer variables. Exact name/slot loading does not verify those signatures or
an external FMOD implementation. Real audio/device behavior and missing-export
assertion behavior remain untested. Native GetAddress (including its assertion
and failure handling), Windows LoadLibraryA and FreeLibrary are retained ABI
boundaries. The compile-only GetAddress support body is not their replacement.

Use a live shared claim and the local sealed cache launcher to run:

```
python tools/recovery.py run --claim <claim> -- python decomp/experiments/audio-loader-62/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/audio-loader-62/edit_demo.py
```

The source fixture models all DLL services and checks every export/slot, failure,
default/custom names, reload and idempotent unload. No external DLL is loaded.
The edit witness deliberately inverts the nil-name fallback as a regression
witness, rebuilds the complete EXE and checks the changed routing in owned mapped
code. This counterfactual policy is not recommended for deployment. Three native
boundary entries redirect to explicit owned callbacks; the two installed bodies
are unpatched after PE HIGHLOW relocation. No PE entry, game, installed assets,
Steam, audio library or device is accessed.

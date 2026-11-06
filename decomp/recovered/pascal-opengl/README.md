# Editable OpenGL loader and context helpers57

117 complete new Pascal bodies are installed in `recovered/project.json`:
30,091 full native bytes =28,891 indexed +1,200 outside the fixed index.
They cover the GL/WGL export registry, cached vendor/version/renderer queries,
249 implementation flags, texture-coordinate routing, guarded context properties,
context registration/notifications and selected handle/shader/program operations.
This is an integrated partial module; GPU context creation/rendering is not complete.

## APIs and ownership

- `C3GLProcedures`: named GL/WGL proc slots, `ReadExtensions`,
  `ReadImplementationProperties`, `ReadWGLImplementationProperties` and version tests.
  The registry makes1,142 lookups into1,140 distinct slots, including the original
  primitive-restart NV fallback. Relevant callable slots have Win32 stdcall types;
  the remaining unused extension slots stay raw pointers.
- `C3GLInfo`: cached vendor, concatenated GL version digits and first four renderer
  digits. Unknown vendor and failed numeric parses are retried, as in the original.
- `C3XOpenGL`: main/second/dual/arbitrary texture-coordinate routes. The two original
  overloads have distinct MAP names: enum-array `xglMapTexCoordToArbitrary` and bitmask
  `xglMapTexCoordMask`. Array arguments are actual GL_TEXTUREn_ARB enums, not ordinals.
- `C3GLContext`: the native68-byte context prefix,12-byte base handles,36-byte virtual
  handles, shader/program helpers and20-byte manager. Notification records are16
  bytes with an8-aligned TMethod. Source VMTs are never installed into engine objects.
- `C3GLContextState`: borrowed68-byte view for the four game-specific capability
  bytes and acceleration setter. Reserved fields are opaque. Engine objects must
  retain their original allocator, VMT, lists and destruction lifecycle.
- `C3GLNative` and `C3GLImports`: explicit owned CPU callback models for retained
  native services. Their bodies and unit initialization earn no source credit.
  Engine callers bind to original services/import thunks and original global data.

Only the entries enumerated by the production manifest are installed. Other source
methods remain CPU models, including activation/window/device lifecycle, native
allocation orchestration, switch-based update/pop mapping and extra VBO methods.
Their presence does not claim byte recovery or support engine ownership changes.
The original version-string splitter remains a native boundary; its CPU model is
only exercised on the stated valid fixture inputs. No engine GPU/DC behavior,
real-driver result, rendered frame or natural asset execution is claimed.

## Reproduce and edit

From repository root with the pinned recovery environment:

```powershell
python decomp/experiments/opengl-loader-57/verify.py
python decomp/experiments/opengl-loader-57/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

Use the normal batch working-copy workflow for edits. The executable demonstration
changes `Length(Digits)<4` to `<3` in `C3GLInfo.GetRendererDigits`: the complete EXE
changes exactly one CMP immediate and the revised renderer expectation passes
alongside all other owned CPU checks. Changes that alter native ABI, globals,
VMT layout or body size require new integration evidence rather than this edit path.

The fixture exercises export order/final slots/missing restart fallback, four
vendor identities and unknown retry, numeric overflow/cache behavior,249 flags
at four versions with/without extensions, anisotropy, absent WGL lookup, routing,
active-context guards and registration, shader source/status/log/link/validate/
uniform callbacks. Retained activation and arbitrary mapping with forbidden units
are not covered by that CPU behavior claim. Disabled no-op callbacks are retained
native identities, never new recovered-source credit.

Historical seeds: GLScene Project, Eric Grange and contributors, local1000714
snapshot GLContext/XOpenGL; original attribution/history retained. Complete proof,
not historical version identification, determines the accepted source interval.

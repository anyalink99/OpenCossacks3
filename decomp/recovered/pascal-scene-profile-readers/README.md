# Typed value-map profile readers

Eight complete native bodies, 2,975 unique indexed bytes plus 60 independently
bounded cleanup/epilogue bytes, are installed through `recovered/project.json`.
The five Pascal units expose `LoadFromValues(TOpaqueValueMap)` on typed views.

| View | Native reader | Borrowed prefix / source extent |
| --- | --- | --- |
| Seasonal texture names | `005DF3FC` | 24 |
| Camera configuration | `007AB704` | 980 |
| Named spatial motion | `00620D38` | 75 accessed / 76 aligned |
| Movement animation | `00871B70` | 96 |
| Shader distance policy | `005466C0` | 18 accessed / 20 aligned |
| Particle trace | `00884570` | 48 |
| Joint limits | `006142E4` | 40 |
| Named extent | `00754BB0` | 28 |

All views borrow engine-owned objects. Their source VMTs are compile-time layout
evidence and are never installed. Do not construct, destroy, copy, or serialize a
whole view as an owning object. Preserve opaque gaps. Managed fields require the
Delphi AnsiString ABI. `Values` and child sections are borrowed native parser
handles, valid only within their existing owner lifetime; these units do not
create or release them. The camera height-angle record is a 32-byte embedded
value; this camera view does not change the existing 117-byte borrowed motion
preset / 120-byte manager allocation distinction.

`ReaderNative64` names retained parser, scalar/vector conversion and clamp
boundaries. The apparent exception bodies are uninstalled carrier facades with
zero source credit; installed callers bind to the native addresses recorded in
the proof. They are not standalone parser implementations. Camera mode/focal
setters, animation setters and shader distance setters likewise remain native.
`TNamedSpatialProfileView.SetNativeName` dispatches through native VMT slot `+0C`;
the three preceding slots are opaque, not permission to invoke abstract methods.

The particle colour default is a retained **live global** at `008FAF60`.
Named-extent position reads the retained HIGHLOW reference cell `008FC308` and
its live target. Source zero storage is never installed over either value or
cell. Neither default is an immutable constant to inline or snapshot.

Nil input leaves fields unchanged. Boolean readers for named spatial, particle
trace, joint limit and named extent return False for nil / True for nonnil.
The historical seasonal reader has an **unspecified nonnil Boolean result**;
ignore that return value. This preserves the native behavior rather than adding
a success guarantee absent in the original.

Supported development includes editing reader defaults, key-to-field assignments
and conditionals within the typed layouts, followed by fresh proof/build checks.
Size-changing edits require the existing builder's explicit supported mechanism;
the demonstrated edit changes one branch opcode without changing any body size.

See [proof and reproduction commands](../../experiments/scene-profile-readers-64/README.md).
The source CPU fixture covers all eight readers with explicit service models.
The full-EXE mapped behavior demonstration covers the seasonal reader only.
Native parser/setter internals, asset loading, gameplay/rendering, native object
construction/destruction and native exception unwinding remain unverified.

# Delphi 7 Classes, SysUtils and TypInfo continuation

This layer installs 91 original Pascal bodies covering string and MBCS
operations, list and registry primitives, stream and component persistence,
value conversion, and RTTI property access. Official archive paths and hashes
are preserved in upstream.json.

Use the published Delphi signatures. String, interface and stream data follow
the original Delphi lifetimes. Component and RTTI pointers are borrowed from
the native image. This layer also uses the original initialized TSysLocale
record and LeadBytes set with verified sizes and offsets. It preserves the
native ownership of these globals, VMTs, RTTI, resources and other state. The
proof carrier and its startup code stay outside the mixed image.

Reproduce static proof and the complete build:

```powershell
python decomp/experiments/fast-rtl-123/verify.py
python decomp/decomp.py mixed build --project recovered
```

Edit selected methods in a separate proof experiment that preserves their
argument and result contracts, ownership and native bindings. Build the
edited image and exercise the corresponding string conversion, component
stream or RTTI method in an owned test environment. Source-edit and runtime
demonstrations are pending. Larger conversion and registry bodies still
depend on unresolved call or state bindings.

The [streaming/string/property continuation](../../experiments/rtl-streaming-20261116/README.md)
adds 67 complete Pascal bodies from these same retained units. It extends the
installed source and exact native code intervals, while native VMT, RTTI,
global state, stream buffers and OS boundaries remain owned by the mixed
image. Source-edit and live stream/interface behavior for this continuation
remain pending.

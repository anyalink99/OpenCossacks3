# SynEdit Pascal highlighter construction and settings

The pinned SynEdit 2.0.6 carrier reproduces the `TSynPasSyn` constructor,
three typed keyword handlers, the default attribute dispatch and the public
settings orchestration. The compiler-generated dispatch in `GetDefaultAttribute`
is checked with the installed dense-case linker profile. The constructor
retains native ownership of object allocation, method tables and the registry
helpers on their original ABI. This layer contains Pascal bodies only.

To edit, copy the pinned carrier, keep the existing public signatures and
class layout, rebuild the affected proofs and use the mixed EXE build in
CONTRIBUTING.md. Exercise lexer construction, token recognition and loading
settings in an owned editor fixture. Source-edit and runtime checks are pending.

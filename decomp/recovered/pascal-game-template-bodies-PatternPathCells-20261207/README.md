# Resource constructor 0x74E67C (source revision, no byte credit)

Round 75's `GB0074E67C.pas`/`GC0074E67C.pas` with the companion stand-ins `dep_008FA524`/`dep_008FA528` replaced by
the real identifiers PatternDirectory ('.\data\pattern\') and PatternFileExt ('.pattern'), the values of the owned
objects 0x8FA524/0x8FA528 (initialized-globals-14-20261204, declared by the XPatternPaths revision). The constructor
reads them through the linker's import cells 0x8FC5D4/0x8FC028; with the real names the compiled cells point to public
DATA objects named like the owner records (IG25 rule, COORDINATOR Q-MAP2-1). Eliminated dependencies:
`dep_008FA524`, `dep_008FA528` (in this unit). Behavior and source-edit tests: pending.

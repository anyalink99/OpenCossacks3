# Tnt Unicode125: UTF7 conversion and typed tables

8 original Pascal bodies / 1974 indexed bytes plus 27 owned
finally bytes. The mixed-build layer compiles the unchanged TntUnicode2.3.0 package
in pascal-fast-tnt-112 and installs the complete bidirectional UTF7 algorithms,
their table/pointer initializers and ANSI/WideString codepage dispatch wrappers.

The original pointer-based conversion APIs advance borrowed source/destination
buffer cursors within caller-owned bounds. Managed wrappers preserve original
AnsiString/WideString allocation and exception contracts. Four immutable literal
values, exact initializer stores and the complete 128-element initialization loop
identify retained native UTF7 tables: two128-byte byte tables and a256-byte SmallInt
table. The needtables flag and exception classes retain native storage/metadata.
These identities and runtime helpers carry no extra source credit.

Run python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-tnt-125/verify.py.
For editing, change original TntSystem conversion sources, regenerate exact ABI
links and build the recovered project through the aggregate CONTRIBUTING route.
Intentional encoding changes require round-trip/malformed-input and buffer-boundary
fixtures; those source-edit/runtime stages remain pending. Native startup still
owns table lifetime, RTL strings and exception metadata; standalone initialization
is deferred until those dependencies are recovered. This is a source-code increment.

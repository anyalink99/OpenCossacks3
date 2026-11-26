# Template round 96: out-of-index game routines (wave 22) and TypeInfo cells

74 game routines (31,711 bytes) written by hand on 2026-11-26: wave-21 leftovers among the routines discovered outside
every index (relocated addresses and call targets into unowned executable bytes), and three routines whose only blocker
was a TypeInfo cell of a dynamic array or record. Out-of-index rows are claimed as explicit ranges with an ownership
note; their extent is fixed by the exact compiled body.

`build.py` is round 95's plus one rule: relocated operands that address PPTypeInfo cells (a cell in a code section holding
its own address + 4) are bound compiled-to-native by [d7_typeinfo_objects](../../toolchain/c3/d7_typeinfo_objects.py)
only when the two TypeInfo records are structurally identical (kind, name, sizes, counts, ordinal ranges, enumeration
names, nested element and field types compared recursively; the compiler's numbering of anonymous types and a dynamic
array's DynUnitName are not compared). The bindings are listed in `typeinfo_object_bindings`. Every body is compiled
fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.

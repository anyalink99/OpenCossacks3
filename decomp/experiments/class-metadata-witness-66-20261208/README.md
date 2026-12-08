# Class metadata from compiled class witnesses, sixty-sixth route (track nodes, shader LOD)

Versioned follow-up of ANON17's [class-metadata-witness-65-20261208](../class-metadata-witness-65-20261208/README.md):
the same witness compile, gates, rules (including route 65's library block alignment and named dynamic arrays),
bindings, emitter and replay; chunk prefix `class_metadata_witness_66a/`, measurement variables `CW66_*`. The route
contains the declarations of routes 61-65 and must be installed after them. Every gate, rule and test is unchanged;
the route adds declarations only. Skeleton and declarations: ANON17 lab scripts (C:/Temp/w14-ANON17-lab)
`w66/mkw66.py`, `w66/lib66.py`, `w66/mkdecl66a.py`, `w66/mkdecl66b.py`, `w66/pins66.py`.

## Declarations

* **XTrackNode.TXTrackNode** ($68, IDR method prefix, parent TObject): the track graph node.
  * Descriptive names (identifier not evidenced; role from code): FIndex (the node list's renumbering 0x7E4AFC and
    add routine 0x7E4B18), FName (the add routine names nodes prefix + index; first string of the stream record),
    FPosition (position setter 0x7E4758), FLinkNames (TStringList) and FLinks (TList) (unlink routine 0x7E4954),
    FPassable, FDistance, FVisited, FPrevious (TXTrackNode) (the Dijkstra-like path search 0x7E52A4).
  * FUnknownC (String), FUnknown1C (Single 1.0), FUnknown20 (Integer -1), FUnknown2C (Byte), FUnknown30 / FUnknown3C
    / FUnknown50 (TAffineVector), FUnknown48 (Single 180.0): accessed, role not evidenced (FUnknown<OFFSET>, type from
    the constructor store).
  * All cited by the constructor 0x7E4634 stores (esi = Self).
* **XTrackNode.TXDecalTrackNode** ($74, parent TXTrackNode): FUnknown68 / FUnknown6C (Integer), FUnknown70 (Byte),
  only written (zero) by the constructor 0x7E6064 (COORDINATOR 2026-12-08 zero-store ruling).
* **XShaderLOD.TXRenderShaderLOD** ($14, unit from the TypeInfo records of its unnamed IDR segment, Q-META12-1; new
  declaration unit): FUnknown4 .. FUnknown10 (Integer), the constructor 0x546FE0 stores 0; role not evidenced. META19's
  TXRenderShaderLODList lives in the same native unit: whichever route installs second merges XShaderLOD.pas.

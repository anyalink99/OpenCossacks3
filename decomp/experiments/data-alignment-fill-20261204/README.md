# DCC32 alignment fill between typed constants in DATA (data-alignment-fill-20261204)

Owner decision Q-DATA9-2 (coordinator relay 2026-12-04): YES, a versioned fill rule for DATA with a DCC32 witness.

Rule: DCC32 starts typed constants / initialized variables of four bytes or more on a four-byte boundary in DATA and
fills the gap after a shorter item with its code fill: 1 byte `90`, 2 bytes `8B C0`, 3 bytes `8D 40 00`.
Witness (verify.py, fresh DCC32 compile of [FillWitness.dpr](FillWitness.dpr) with a detailed MAP): Byte, Word and
array[0..2] of Byte typed constants, each followed by an Integer typed constant; the compiled gaps are `8D4000`,
`8BC0`, `90` and every Integer starts on a four-byte boundary. The game itself shows the same: the OSWScreenModes
revision's compile reproduces the `90` after GLScene's 75-byte LowResModes (0x8F706F).

Selection (generate.py on a guarded inventory): unowned 1-3 byte DATA rows that end on a four-byte boundary between
two source-owned rows whose native bytes equal the rule's fill. The fill is generated from the rule (chunk rows
`data_alignment_fill_01/<va>.asm`), never copied; the neighbours' owner records are kept in selection.json and
re-checked against the inventory. Zero gaps (linked C objects, e.g. zlib) are not covered.
Not covered: source-edit and runtime stages (pending); full-EXE checkpoint (integrator).

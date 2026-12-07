# frmDWSDebugger: the IDSDebugger implementations in their real unit (source revision, no byte credit)

`frmDWSDebugger.pas` declares TFormDWSDebugger = class(TForm, IDSDebugger) on the real VCL, with the 39 published
components of its FieldTable, the private fields typed by their accesses (unit header) and the three IDSDebugger
methods revised: LeaveProgram 0x8CC754 (63 B, round 151), SourcePoint 0x8CC794 (518 B, round 73), EnterProgram
0x8CC9F4 (23 B, round 37). FormCreate carries round 273's body (not selected: with the real SynEdit classes its
class-reference operands have no checked binding, which needs TC<slot> names); the published handlers are boundaries
with empty bodies as in round 273; the form's other methods used by SourcePoint are `dep_<VA>` boundaries.

Owner decision 2026-12-07 filler (listed for the post-100% naturalness audit): `FUnknown3AC: Integer` (0x3AC..0x3AF:
no access in any build; 0x398 is the highlighter, 0x39C the program depth, both accessed).

Copies: the SynEdit 2.0.3 units of the SynEdit revision (byte copies), `dsDebugger.pas`/`DsLocations.pas` of the
dsDebugger revision (DsLocations: TProgramView's slot 7 declared as the name function the caption reads).
`GC008CC794.pas`: Forms.Application through its imported-data cell (round 73's companion name). The state view
TXBaseState/TXDWSState (TC008625E4, the checked class-reference name) follows the form in the unit.

Owner rule (b) extension 2026-12-07 (coordinator decision; listed for the naturalness audit): `TUnused = record S:
string; end;` before the form, unused and dropped by the linker. Every native build lays out the form's interface block
with one int3 after the thunks, the IMT at 3 mod 4 and one 0x90 before the VMT; the DCC32 7.0/7.1 oracle shows that
this needs one more DCU item of size 1 mod 4 before the form (no build keeps a trace of it). With it both compilers
give run 1 / IMT 3 mod 4 / fill 1 and the unit starts at the same address as without it.

Behavior and source-edit tests: pending.

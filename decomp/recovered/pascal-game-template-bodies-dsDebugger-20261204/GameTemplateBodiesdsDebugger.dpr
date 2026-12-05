library GameTemplateBodiesdsDebugger;
uses
  dsDebugger;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @dsDebugger.SetDebugger;
  Keep[1] := @dsDebugger.GetDebugger;
  { the native unit emits IDSDebugger's TypeInfo for its users' FinalizeArray calls (0x51D010/0x51D0C4/0x51D174);
    the harness retains it, as ScriptDiagnosticsProbe.dpr does with TypeInfo(IDSDebugger) }
  Keep[2] := TypeInfo(dsDebugger.IDSDebugger);
end.

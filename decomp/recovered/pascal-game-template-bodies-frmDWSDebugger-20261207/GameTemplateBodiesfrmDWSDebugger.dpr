library GameTemplateBodiesfrmDWSDebugger;
uses
  frmDWSDebugger;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := Pointer(frmDWSDebugger.TFormDWSDebugger);
  Keep[1] := @frmDWSDebugger.TFormDWSDebugger.FormCreate;
  Keep[2] := Pointer(frmDWSDebugger.TXDWSState);
end.

unit GB008F00B0;
interface
type
TQ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Pointer;
end;
TH = class(TObject)
  function dep_00710070: TQ;
  procedure dep_00716CE0(A: Integer; B: Byte; C: Byte; D, E: Integer);
end;
TMainForm = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TH;
  procedure MouseUp(A: Integer; B: Byte; C: Byte; D, E: Integer);
end;
implementation
function TH.dep_00710070: TQ; begin Result := nil; end;
procedure TH.dep_00716CE0(A: Integer; B: Byte; C: Byte; D, E: Integer); begin end;
procedure TMainForm.MouseUp(A: Integer; B: Byte; C: Byte; D, E: Integer);
begin
  if (F2FC <> nil) and (F2FC.dep_00710070.F50 <> nil) then
    F2FC.dep_00716CE0(A, B, C, D, E);
end;
end.

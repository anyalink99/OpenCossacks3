unit GB005406C0;
interface
type
TW005406C0_0 = class;
TW005406C0_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  F20: Integer;
end;
TV005406C0 = class(TObject) function sub_005406C0(A: TW005406C0_0): Boolean; end;
implementation
function TV005406C0.sub_005406C0(A: TW005406C0_0): Boolean;
begin
  if (A.F20 > 255) or (A.F1C > 255) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.

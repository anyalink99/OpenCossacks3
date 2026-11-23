unit GB006190CC;
interface
type
TW006190CC_0 = class;
TV006190CC = class;
TW006190CC_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006190CC = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  F1D: Byte;
  function sub_006190CC(A: TW006190CC_0): Byte;
end;
implementation
function TW006190CC_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV006190CC.sub_006190CC(A: TW006190CC_0): Byte;
begin
  if A.dep_0040BE30('Enabled') then begin
Result := F1D;
Exit;
end;
  if A.dep_0040BE30('Static') then begin
Result := F1C;
end else begin
Result := 0;
end;
end;
end.

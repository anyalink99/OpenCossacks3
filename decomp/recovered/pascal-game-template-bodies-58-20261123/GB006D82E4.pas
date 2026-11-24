unit GB006D82E4;
interface
type
TW006D82E4_0 = class;
TV006D82E4 = class;
TW006D82E4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006D82E4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  function sub_006D82E4(A: TW006D82E4_0): Byte;
end;
implementation
function TW006D82E4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV006D82E4.sub_006D82E4(A: TW006D82E4_0): Byte;
begin
  if A.dep_0040BE30('Visible') then begin
Result := F18;
Exit;
end;
  Result := 0;
end;
end.

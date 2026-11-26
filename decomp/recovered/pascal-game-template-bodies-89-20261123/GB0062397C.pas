unit GB0062397C;
interface
type
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
  F2C: Single;
  F30: Single;
  Pad34: array[0..$5C-$34-1] of Byte;
  F5C: Single;
  F60: Single;
  F64: Single;
  procedure dep_00620CD4(const Name: AnsiString; var X, Y, Z: Single);
  procedure sub_0062397C(const Name: AnsiString; var X, Y, Z: Single);
end;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_00620CD4(const Name: AnsiString; var X, Y, Z: Single); begin end;
procedure TX.sub_0062397C(const Name: AnsiString; var X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'Direction') then begin
    X := F28; Y := F2C; Z := F30;
  end else if dep_0040BE30(Name, 'TargetPosition') then begin
    X := F5C; Y := F60; Z := F64;
  end else
    dep_00620CD4(Name, X, Y, Z);
end;
end.
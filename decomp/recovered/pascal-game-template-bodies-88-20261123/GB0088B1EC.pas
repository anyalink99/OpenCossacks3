unit GB0088B1EC;
//sym TX.sub_0088B1EC
interface
type
TF = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C, F20, F24: Single;
end;
TX = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C: TF;
  F20: TF;
  procedure sub_0088B1EC(const Name: AnsiString; var X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0088B1EC(const Name: AnsiString; var X, Y, Z: Single);
begin
  if dep_0040BE30(Name, 'InitialPosition') then begin
    X := F1C.F1C; Y := F1C.F20; Z := F1C.F24;
  end else if dep_0040BE30(Name, 'PositionDispersionRange') then begin
    X := F20.F1C; Y := F20.F20; Z := F20.F24;
  end else begin
    X := 0; Y := 0; Z := 0;
  end;
end;
end.

unit GB006238D8;
//sym TX.slot24
interface
type
TX = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28, F2C, F30: Single;
  Pad2: array[0..$5C-$34-1] of Byte;
  F5C, F60, F64: Single;
  procedure dep_004CC748(const Name: AnsiString; var X, Y, Z: Single; P: Integer);
  procedure slot24(const Name: AnsiString; var X, Y, Z: Single; P: Integer);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TX.dep_004CC748(const Name: AnsiString; var X, Y, Z: Single; P: Integer); begin end;
procedure TX.slot24(const Name: AnsiString; var X, Y, Z: Single; P: Integer);
begin
  if dep_0040BE30(Name, 'Direction') then begin
    X := F28; Y := F2C; Z := F30;
  end else if dep_0040BE30(Name, 'TargetPosition') then begin
    X := F5C; Y := F60; Z := F64;
  end else
    dep_004CC748(Name, X, Y, Z, P);
end;
end.

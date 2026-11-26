unit GB006278A8;
//sym TX.slot19
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10, F14, F18: Single;
  Pad2: array[0..$2C-$1C-1] of Byte;
  F2C, F30, F34: Single;
  Pad3: array[0..$48-$38-1] of Byte;
  F48, F4C, F50: Single;
  procedure slot19(const Name: AnsiString; X, Y, Z: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_004A2144(X, Y, Z: Single): TVec3;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure TX.slot19(const Name: AnsiString; X, Y, Z: Single);
var V: TVec3;
begin
  if dep_0040BE30(Name, 'StartScale') then begin
    V := dep_004A2144(X, Y, Z);
    F10 := V.X; F14 := V.Y; F18 := V.Z;
  end else if dep_0040BE30(Name, 'LifeScale') then begin
    V := dep_004A2144(X, Y, Z);
    F2C := V.X; F30 := V.Y; F34 := V.Z;
  end else if dep_0040BE30(Name, 'EndScale') then begin
    V := dep_004A2144(X, Y, Z);
    F48 := V.X; F4C := V.Y; F50 := V.Z;
  end;
end;
end.

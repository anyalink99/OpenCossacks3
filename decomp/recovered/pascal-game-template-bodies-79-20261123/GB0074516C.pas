unit GB0074516C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TD0074A230 = class(TObject)
  constructor dep_0074A230;
end;
TD0074A230C = class of TD0074A230;
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
{$A1}
TX = class(TObject)
  F4: Integer;
  Pad0: array[0..$2C-$8-1] of Byte;
  F2C: TD0074A230;
  F30: TD0074A230;
  Pad1: array[0..$44-$34-1] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  Pad2: array[0..$58-$54-1] of Byte;
  F58: Integer;
  F5C: TVec3;
  Pad3: array[0..$69-$68-1] of Byte;
  F69: Boolean;
  F6A: Boolean;
  Pad4: array[0..$6C-$6B-1] of Byte;
  F6C: Integer;
  Pad5: array[0..$7C-$70-1] of Byte;
  F7C: TD0089DD0C;
  procedure dep_00746AD8;
  constructor Create;
end;
{$A8}
function dep_004A2188(X, Y, Z: Single): TVec3;
var dep_00748EFC: TD0074A230C;
var dep_0089D1DC: TD0089DD0CC;
implementation
constructor TD0074A230.dep_0074A230; begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure TX.dep_00746AD8; begin end;
constructor TX.Create;
begin
  F2C := dep_00748EFC.dep_0074A230;
  F30 := dep_00748EFC.dep_0074A230;
  F4 := 0;
  dep_00746AD8;
  F58 := 0;
  F44 := 0;
  F48 := 0;
  F4C := 0;
  F50 := 0;
  F5C := dep_004A2188(0, 0, 0);
  F69 := True;
  F6A := False;
  F6C := 0;
  F7C := dep_0089D1DC.dep_0089DD0C;
end;
end.

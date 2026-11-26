unit GB00789BE4;
interface
type
TVec3 = record X, Y, Z: Single; end;
{$A1}
TD0089DD0C = class(TObject)
  Pad: array[0..$18-$4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
{$A8}
TD0089DD0CC = class of TD0089DD0C;
TD008652A4 = class(TObject)
  constructor dep_008652A4;
end;
TD008652A4C = class of TD008652A4;
{$A1}
TX = class(TObject)
  F4: AnsiString;
  F8: TD0089DD0C;
  FC: array[0..3] of TVec3;
  F3C: array[0..3] of TVec3;
  F6C: TVec3;
  Pad0: array[0..$9C-$78-1] of Byte;
  F9C: TD008652A4;
  FA0: Integer;
  FA4: AnsiString;
  constructor Create;
end;
{$A8}
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
var dep_0089D1DC: TD0089DD0CC;
var dep_00862314: TD008652A4C;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD008652A4.dep_008652A4; begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
constructor TX.Create;
var I: Integer;
begin
  inherited Create;
  FA0 := 0;
  F4 := '';
  F8 := dep_0089D1DC.dep_0089DD0C;
  F8.F18 := False;
  F9C := dep_00862314.dep_008652A4;
  FA4 := '';
  for I := 0 to 3 do
  begin
    dep_004A2188(FC[I], 0, 0, 0);
    dep_004A2188(F3C[I], 0, 0, 0);
  end;
  dep_004A2188(F6C, 0, 0, 1);
end;
end.

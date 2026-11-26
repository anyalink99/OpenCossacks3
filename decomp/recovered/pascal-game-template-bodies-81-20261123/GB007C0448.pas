unit GB007C0448;
interface
type
TD = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TDC = class of TD;
{$A1}
TX = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F10: Integer;
  F14: Integer;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: Byte;
  F1D: Byte;
  Pad2: array[0..$30-$1E-1] of Byte;
  F30: Integer;
  F34: Integer;
  F38: Boolean;
  F39: Boolean;
  Pad3: array[0..$5C-$3A-1] of Byte;
  F5C: TD;
  F60: Boolean;
  procedure dep_007C04F0;
  constructor Create;
end;
{$A8}
var dep_0089D1DC: TDC;
implementation
constructor TD.dep_0089DD0C; begin end;
procedure TX.dep_007C04F0; begin end;
constructor TX.Create;
begin
  F5C := dep_0089D1DC.dep_0089DD0C;
  F5C.F18 := False;
  dep_007C04F0;
  F39 := True;
  F30 := 1;
  F34 := 100;
  F1D := 2;
  F1C := F1D;
  F10 := F14;
  F38 := True;
  F60 := False;
end;
end.

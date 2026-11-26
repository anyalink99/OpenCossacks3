unit GB008358B4;
interface
type
TEv = procedure of object;
TD00834EF4 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TEv;
  F20: TEv;
  constructor dep_00834EF4;
end;
TD00834EF4C = class of TD00834EF4;
TX = class;
TG = class(TObject)
  procedure dep_0089DD90(X: TX);
end;
TOw = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TG;
end;
{$A1}
TX = class(TObject)
  F4: AnsiString;
  F8: TD00834EF4;
  FC: Integer;
  F10: Boolean;
  F11: Boolean;
  F12: Boolean;
  F13: Boolean;
  F14: Integer;
  F18: Boolean;
  Pad0: array[0..$20-$19-1] of Byte;
  F20: Double;
  F28: Integer;
  F2C: TOw;
  F30: Single;
  F34: Single;
  F38: Byte;
  F39: Byte;
  F3A: Byte;
  Pad1: array[0..$3C-$3B-1] of Byte;
  F3C: Integer;
  F40: Boolean;
  procedure dep_00835F60;
  procedure dep_008364AC;
  constructor Create(AOwner: TOw);
end;
{$A8}
var
  dep_00833358: TD00834EF4C;
implementation
constructor TD00834EF4.dep_00834EF4; begin end;
procedure TG.dep_0089DD90(X: TX); begin end;
procedure TX.dep_00835F60; begin end;
procedure TX.dep_008364AC; begin end;
constructor TX.Create(AOwner: TOw);
begin
  inherited Create;
  F2C := AOwner;
  if F2C <> nil then F2C.FC.dep_0089DD90(Self);
  F8 := dep_00833358.dep_00834EF4;
  F8.F18 := dep_00835F60;
  F8.F20 := dep_008364AC;
  FC := 0;
  F28 := 0;
  F10 := False;
  F11 := False;
  F12 := False;
  F18 := False;
  F13 := True;
  F14 := 0;
  F20 := -1;
  F4 := '<noname>';
  F40 := False;
  F30 := -100;
  F34 := 100;
  F38 := 0;
  F39 := $FF;
  F3A := 0;
  F3C := 0;
end;
end.

unit GB00754F54;
interface
type
TR24 = record A: array[0..23] of Byte; end;
TR16 = record A: array[0..15] of Byte; end;
TR13 = packed record A: array[0..12] of Byte; end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TL;
  FC: TL;
  F10: TL;
  Pad14: array[0..$24-$14-1] of Byte;
  F24: array of array of Boolean;
  F28: array of array of Single;
  F2C: array of array of TR24;
  F30: array of array of TR16;
  F34: array of array of TR13;
  Pad38: array[0..$89-$38-1] of Byte;
  F89: Boolean;
  F8A: Boolean;
  F8B: Boolean;
  F8C: Boolean;
  procedure dep_00754EC4(I: Integer);
  procedure dep_00754EF4(I: Integer);
  procedure dep_00754F24(I: Integer);
  procedure sub_00754F54;
end;
implementation
procedure TX.dep_00754EC4(I: Integer); begin end;
procedure TX.dep_00754EF4(I: Integer); begin end;
procedure TX.dep_00754F24(I: Integer); begin end;
procedure TX.sub_00754F54;
var I: Integer;
begin
  F24 := nil;
  F28 := nil;
  F2C := nil;
  F30 := nil;
  F34 := nil;
  for I := F8.FC - 1 downto 0 do
    dep_00754EC4(I);
  for I := FC.FC - 1 downto 0 do
    dep_00754EF4(I);
  for I := F10.FC - 1 downto 0 do
    dep_00754F24(I);
  F89 := False;
  F8A := False;
  F8B := False;
  F8C := False;
end;
end.

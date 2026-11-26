unit GB005BAF0C;
interface
type
TL = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B47F4(const S: AnsiString);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B3D2C;
end;
T8 = class(TObject)
  Pad0: array[0..$90-4-1] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$88-$C-1] of Byte;
  F88: AnsiString;
  F8C: AnsiString;
  F90: AnsiString;
  F94: AnsiString;
  Pad1: array[0..$A4-$98-1] of Byte;
  FA4: AnsiString;
  procedure sub_005BAF0C;
end;
function dep_005B3D08: TL;
implementation
procedure TL.dep_005B4544(A: Integer); begin end;
procedure TL.dep_005B47F4(const S: AnsiString); begin end;
procedure TL.dep_005B41B8(A, B, C: Integer); begin end;
procedure TL.dep_005B3D2C; begin end;
function dep_005B3D08: TL; begin end;
procedure TX.sub_005BAF0C;
var L: TL;
begin
  L := nil;
  try
    L := dep_005B3D08;
    L.dep_005B4544($19A);
    L.dep_005B47F4('1.0.0.7');
    L.dep_005B47F4(FA4);
    L.dep_005B47F4(F88);
    L.dep_005B47F4(F8C);
    L.dep_005B47F4(F94);
    L.dep_005B41B8(0, 0, F8.F90);
  finally
    L.dep_005B3D2C;
  end;
end;
end.

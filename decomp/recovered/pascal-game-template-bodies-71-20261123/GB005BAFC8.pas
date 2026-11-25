unit GB005BAFC8;
interface
type
TL = class(TObject)
  procedure dep_005B4544(I: Integer);
  procedure dep_005B47F4(const S: AnsiString);
  procedure dep_005B41B8(const S: AnsiString; I: Integer; P: Integer);
  procedure dep_005B3D2C;
end;
TW8 = class(TObject)
  Pad0: array[0..$8B] of Byte;
  F90: Integer;
end;
TV005BAFC8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW8;
  Pad1: array[0..$73] of Byte;
  F80: AnsiString;
  F84: AnsiString;
  F88: AnsiString;
  F8C: AnsiString;
  F90: AnsiString;
  F94: AnsiString;
  Pad2: array[0..$B] of Byte;
  FA4: AnsiString;
  Pad3: array[0..$17] of Byte;
  FC0: AnsiString;
  procedure sub_005BAFC8;
end;
function dep_005B3D08: TL;
implementation
procedure TL.dep_005B4544(I: Integer); begin end;
procedure TL.dep_005B47F4(const S: AnsiString); begin end;
procedure TL.dep_005B41B8(const S: AnsiString; I: Integer; P: Integer); begin end;
procedure TL.dep_005B3D2C; begin end;
function dep_005B3D08: TL; begin Result := nil; end;
procedure TV005BAFC8.sub_005BAFC8;
var L: TL;
begin
  L := nil;
  try
    L := dep_005B3D08;
    if F80 = '' then begin
      L.dep_005B4544($198);
      L.dep_005B47F4('1.0.0.7');
      L.dep_005B47F4(FA4);
      L.dep_005B47F4(F88);
      L.dep_005B47F4(F8C);
      L.dep_005B47F4(F94);
      L.dep_005B47F4(F84);
      L.dep_005B47F4(F90);
      L.dep_005B47F4(FC0);
      L.dep_005B41B8('', 0, F8.F90);
    end else begin
      L.dep_005B4544($1B3);
      L.dep_005B47F4(F8C);
      L.dep_005B47F4(F84);
      L.dep_005B47F4(F90);
      L.dep_005B47F4(FC0);
      L.dep_005B41B8(F80, 0, F8.F90);
    end;
  finally
    L.dep_005B3D2C;
  end;
end;
end.

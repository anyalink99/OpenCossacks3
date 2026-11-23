unit GB005B5F08;
interface
type
TV005B5F08 = class;
TW005B5F08_1 = class;
TW005B5F08_3 = class;
TV005B5F08 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005B5F08_3;
  Pad1: array[0..115] of Byte;
  F80: Integer;
  function dep_005B72C0: Boolean;
  procedure sub_005B5F08(A: Integer; B: Integer);
end;
TW005B5F08_1 = class(TObject)

end;
TW005B5F08_3 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
end;
function dep_005B3D08: TW005B5F08_1;
procedure dep_005B4544(P0: TObject; P1: Integer);
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
procedure dep_005B3D2C(P0: TObject);
implementation
function TV005B5F08.dep_005B72C0: Boolean;
begin Result := False; end;
function dep_005B3D08: TW005B5F08_1;
begin Result := nil; end;
procedure dep_005B4544(P0: TObject; P1: Integer);
begin end;
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure dep_005B3D2C(P0: TObject);
begin end;
procedure TV005B5F08.sub_005B5F08(A: Integer; B: Integer);
var L4: TW005B5F08_1;
begin
  if not dep_005B72C0 then Exit;
  L4 := nil;
  try
L4 := dep_005B3D08;
dep_005B4544(L4, 442);
dep_005B41B8(L4, F80, 0, F8.F90);
finally
dep_005B3D2C(L4);
end;
end;
end.

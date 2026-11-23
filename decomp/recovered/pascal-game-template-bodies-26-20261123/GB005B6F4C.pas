unit GB005B6F4C;
interface
type
TW005B6F4C_0 = class;
TV005B6F4C = class;
TW005B6F4C_3 = class;
TW005B6F4C_0 = class(TObject)

end;
TV005B6F4C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005B6F4C_3;
  Pad1: array[0..115] of Byte;
  F80: Integer;
  procedure sub_005B6F4C(A: Integer; B: Integer);
end;
TW005B6F4C_3 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
end;
function dep_005B3D08: TW005B6F4C_0;
procedure dep_005B4544(P0: TObject; P1: Integer);
procedure dep_005B4774(P0: TObject; P1: Integer);
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
procedure dep_005B3D2C(P0: TObject);
implementation
function dep_005B3D08: TW005B6F4C_0;
begin Result := nil; end;
procedure dep_005B4544(P0: TObject; P1: Integer);
begin end;
procedure dep_005B4774(P0: TObject; P1: Integer);
begin end;
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure dep_005B3D2C(P0: TObject);
begin end;
procedure TV005B6F4C.sub_005B6F4C(A: Integer; B: Integer);
var L4: TW005B6F4C_0;
begin
  L4 := nil;
  try
L4 := dep_005B3D08;
dep_005B4544(L4, 472);
dep_005B4774(L4, A);
dep_005B4774(L4, B);
dep_005B41B8(L4, F80, 0, F8.F90);
finally
dep_005B3D2C(L4);
end;
end;
end.

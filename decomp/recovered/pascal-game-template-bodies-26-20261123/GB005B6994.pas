unit GB005B6994;
interface
type
TW005B6994_0 = class;
TV005B6994 = class;
TW005B6994_3 = class;
TW005B6994_0 = class(TObject)

end;
TV005B6994 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005B6994_3;
  Pad1: array[0..115] of Byte;
  F80: Integer;
  procedure sub_005B6994(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW005B6994_3 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
end;
function dep_005B3D08: TW005B6994_0;
procedure dep_005B4544(P0: TObject; P1: Integer);
procedure dep_005B4774(P0: TObject; P1: Integer);
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
procedure dep_005B3D2C(P0: TObject);
implementation
function dep_005B3D08: TW005B6994_0;
begin Result := nil; end;
procedure dep_005B4544(P0: TObject; P1: Integer);
begin end;
procedure dep_005B4774(P0: TObject; P1: Integer);
begin end;
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure dep_005B3D2C(P0: TObject);
begin end;
procedure TV005B6994.sub_005B6994(A: Integer; B: Integer; S0: Integer; S1: Integer);
var L4: TW005B6994_0;
begin
  L4 := nil;
  try
L4 := dep_005B3D08;
dep_005B4544(L4, 459);
dep_005B4774(L4, A);
dep_005B4774(L4, B);
dep_005B4774(L4, S0);
dep_005B4774(L4, S1);
dep_005B41B8(L4, F80, 0, F8.F90);
finally
dep_005B3D2C(L4);
end;
end;
end.

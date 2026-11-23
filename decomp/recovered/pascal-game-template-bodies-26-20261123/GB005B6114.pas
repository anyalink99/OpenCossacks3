unit GB005B6114;
interface
type
TV005B6114 = class;
TW005B6114_1 = class;
TW005B6114_3 = class;
TV005B6114 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005B6114_3;
  Pad1: array[0..115] of Byte;
  F80: Integer;
  Pad2: array[0..19] of Byte;
  F98: Integer;
  F9C: Integer;
  FA0: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8(P0: Byte); virtual;
  procedure sub_005B6114(A: Integer; const B: AnsiString);
end;
TW005B6114_1 = class(TObject)

end;
TW005B6114_3 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
end;
function dep_005B3D08: TW005B6114_1;
procedure dep_005B4544(P0: TObject; P1: Integer);
procedure dep_005B47F4(P0: TObject; const P1: AnsiString);
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
procedure dep_005B3D2C(P0: TObject);
implementation
procedure TV005B6114.V0;
begin end;
procedure TV005B6114.V1;
begin end;
procedure TV005B6114.V2;
begin end;
procedure TV005B6114.V3;
begin end;
procedure TV005B6114.V4;
begin end;
procedure TV005B6114.V5;
begin end;
procedure TV005B6114.V6;
begin end;
procedure TV005B6114.V7;
begin end;
procedure TV005B6114.V8(P0: Byte);
begin end;
function dep_005B3D08: TW005B6114_1;
begin Result := nil; end;
procedure dep_005B4544(P0: TObject; P1: Integer);
begin end;
procedure dep_005B47F4(P0: TObject; const P1: AnsiString);
begin end;
procedure dep_005B41B8(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure dep_005B3D2C(P0: TObject);
begin end;
procedure TV005B6114.sub_005B6114(A: Integer; const B: AnsiString);
var L4: TW005B6114_1;
begin
  L4 := nil;
  F98 := F80;
  F9C := A;
  FA0 := B;
  V8(24);
  try
L4 := dep_005B3D08;
dep_005B4544(L4, 404);
dep_005B47F4(L4, B);
dep_005B41B8(L4, F80, A, F8.F90);
finally
dep_005B3D2C(L4);
end;
end;
end.

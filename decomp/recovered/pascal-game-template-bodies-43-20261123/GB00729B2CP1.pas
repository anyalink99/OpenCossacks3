unit GB00729B2CP1;
interface
type
TW00729B2C_0 = class;
TV00729B2C = class;
TW00729B2C_2 = class;
TW00729B2C_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV00729B2C = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  function dep_00729A54: Integer;
  procedure sub_00729B2C(A: TW00729B2C_0);
end;
TW00729B2C_2 = class(TObject)

end;
procedure dep_00729924(P0: TObject; P1: Integer);
implementation
function TW00729B2C_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW00729B2C_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00729B2C.V0;
begin end;
procedure TV00729B2C.V1;
begin end;
procedure TV00729B2C.V2;
begin end;
procedure TV00729B2C.V3;
begin end;
procedure TV00729B2C.V4;
begin end;
procedure TV00729B2C.V5;
begin end;
procedure TV00729B2C.V6;
begin end;
procedure TV00729B2C.V7;
begin end;
procedure TV00729B2C.V8;
begin end;
procedure TV00729B2C.V9;
begin end;
procedure TV00729B2C.V10;
begin end;
procedure TV00729B2C.V11;
begin end;
procedure TV00729B2C.V12;
begin end;
procedure TV00729B2C.V13;
begin end;
procedure TV00729B2C.V14;
begin end;
procedure TV00729B2C.V15;
begin end;
procedure TV00729B2C.V16;
begin end;
procedure TV00729B2C.V17;
begin end;
procedure TV00729B2C.V18;
begin end;
procedure TV00729B2C.V19;
begin end;
function TV00729B2C.dep_00729A54: Integer;
begin Result := 0; end;
procedure dep_00729924(P0: TObject; P1: Integer);
begin end;
procedure TV00729B2C.sub_00729B2C(A: TW00729B2C_0);
var L0: Integer; L2: TW00729B2C_2; I1: Integer;
begin
  if A = nil then Exit;
  V19;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW00729B2C_2(dep_00729A54);
dep_00729924(L2, A.dep_00895D5C(I1));
end;
end;
end.

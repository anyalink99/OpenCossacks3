unit GB00731028P1;
interface
type
TW00731028_0 = class;
TV00731028 = class;
TW00731028_2 = class;
TW00731028_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV00731028 = class(TObject)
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
  function dep_00731008: Integer;
  procedure sub_00731028(A: TW00731028_0);
end;
TW00731028_2 = class(TObject)

end;
procedure dep_00730F28(P0: TObject; P1: Integer);
implementation
function TW00731028_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW00731028_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00731028.V0;
begin end;
procedure TV00731028.V1;
begin end;
procedure TV00731028.V2;
begin end;
procedure TV00731028.V3;
begin end;
procedure TV00731028.V4;
begin end;
procedure TV00731028.V5;
begin end;
procedure TV00731028.V6;
begin end;
procedure TV00731028.V7;
begin end;
procedure TV00731028.V8;
begin end;
procedure TV00731028.V9;
begin end;
procedure TV00731028.V10;
begin end;
procedure TV00731028.V11;
begin end;
procedure TV00731028.V12;
begin end;
procedure TV00731028.V13;
begin end;
procedure TV00731028.V14;
begin end;
procedure TV00731028.V15;
begin end;
procedure TV00731028.V16;
begin end;
procedure TV00731028.V17;
begin end;
procedure TV00731028.V18;
begin end;
procedure TV00731028.V19;
begin end;
function TV00731028.dep_00731008: Integer;
begin Result := 0; end;
procedure dep_00730F28(P0: TObject; P1: Integer);
begin end;
procedure TV00731028.sub_00731028(A: TW00731028_0);
var L0: Integer; L2: TW00731028_2; I1: Integer;
begin
  if A = nil then Exit;
  V19;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW00731028_2(dep_00731008);
dep_00730F28(L2, A.dep_00895D5C(I1));
end;
end;
end.

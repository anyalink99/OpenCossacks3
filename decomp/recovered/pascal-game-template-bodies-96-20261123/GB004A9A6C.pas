unit GB004A9A6C;
interface
type
TV3 = record X, Y, Z: Single; end;
PV3 = ^TV3;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure vAssign(S: TL); virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure vSetCap(N: Integer); virtual; abstract;
  function dep_004A9B78(I: Integer): PV3;
  procedure sub_004A9A6C(L1, L2: TL; T: Single);
end;
function dep_004A2E78(const A, B: TV3; T: Single): TV3;
implementation
function dep_004A2E78(const A, B: TV3; T: Single): TV3; begin end;
function TL.dep_004A9B78(I: Integer): PV3; begin Result := nil; end;
procedure TL.sub_004A9A6C(L1, L2: TL; T: Single);
var I: Integer;
begin
  if L1 <> L2 then
  begin
    if T = 0 then
      vAssign(L1)
    else if T = 1 then
      vAssign(L2)
    else
    begin
      vSetCap(L1.F8);
      F8 := L1.F8;
      for I := 0 to L1.F8 - 1 do
        dep_004A9B78(I)^ := dep_004A2E78(L1.dep_004A9B78(I)^, L2.dep_004A9B78(I)^, T);
    end;
  end
  else
    vAssign(L1);
end;
end.

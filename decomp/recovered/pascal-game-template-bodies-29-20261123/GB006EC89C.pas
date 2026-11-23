unit GB006EC89C;
interface
type
TW006EC89C_0 = class;
TW006EC89C_1 = class;
TW006EC89C_0 = class(TObject)

end;
TW006EC89C_1 = class(TObject)

end;
TV006EC89C = class(TObject) procedure sub_006EC89C(A: Integer; B: Integer; S0: Integer); end;
var dep_008FA4E0: TW006EC89C_0;
function dep_004C9D90(P0: TObject): Integer;
function dep_004C9D70(P0: TObject; P1: Integer): TW006EC89C_1;
implementation
function dep_004C9D90(P0: TObject): Integer;
begin Result := 0; end;
function dep_004C9D70(P0: TObject; P1: Integer): TW006EC89C_1;
begin Result := nil; end;
procedure TV006EC89C.sub_006EC89C(A: Integer; B: Integer; S0: Integer);
begin
  if Pointer(dep_008FA4E0) = nil then Exit;
  if S0 < 0 then Exit;
  if S0 >= dep_004C9D90(dep_008FA4E0) then Exit;
  dep_004C9D70(dep_008FA4E0, S0).Destroy;
end;
end.

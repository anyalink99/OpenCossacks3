unit GB006EC824;
interface
type
TW006EC824_0 = class;
TW006EC824_1 = class;
TW006EC824_2 = class;
TW006EC824_0 = class(TObject)

end;
TW006EC824_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW006EC824_2;
end;
TW006EC824_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
TV006EC824 = class(TObject) procedure sub_006EC824(A: Integer; B: Integer; S0: Integer); end;
var dep_008FA4E0: TW006EC824_0;
function dep_004C9D90(P0: TObject): Integer;
function dep_004C9D70(P0: TObject; P1: Integer): TW006EC824_1;
implementation
function TW006EC824_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function dep_004C9D90(P0: TObject): Integer;
begin Result := 0; end;
function dep_004C9D70(P0: TObject; P1: Integer): TW006EC824_1;
begin Result := nil; end;
procedure TV006EC824.sub_006EC824(A: Integer; B: Integer; S0: Integer);
var L0: Integer; I1: Integer;
begin
  if Pointer(dep_008FA4E0) = nil then Exit;
  L0 := dep_004C9D90(dep_008FA4E0);
  for I1 := (L0 - 1) downto 0 do begin
if (S0 = 0) or (dep_004C9D70(dep_008FA4E0, I1).F8.dep_0040BE30(S0)) then begin
dep_004C9D70(dep_008FA4E0, I1).Destroy;
end;
end;
end;
end.

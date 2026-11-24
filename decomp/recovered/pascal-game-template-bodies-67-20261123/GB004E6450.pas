unit GB004E6450;
interface
type
TW004E6450_0 = class;
TW004E6450_1 = class;
TW004E6450_2 = class;
TW004E6450_0 = class(TObject)

end;
TW004E6450_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TW004E6450_2;
end;
TW004E6450_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
TV004E6450 = class(TObject) function sub_004E6450(A: Integer): Integer; end;
var dep_00902EB0: TW004E6450_0;
function dep_00425DDC(P0: TObject): Integer;
function dep_00425DE4(P0: TObject; P1: Integer): TW004E6450_1;
implementation
function TW004E6450_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function dep_00425DDC(P0: TObject): Integer;
begin Result := 0; end;
function dep_00425DE4(P0: TObject; P1: Integer): TW004E6450_1;
begin Result := nil; end;
function TV004E6450.sub_004E6450(A: Integer): Integer;
var I1: Integer; L2: TW004E6450_1;
begin
  for I1 := (dep_00425DDC(dep_00902EB0) - 1) downto 0 do begin
L2 := dep_00425DE4(dep_00902EB0, I1);
if L2.F10.dep_0040BE30(A) then begin
Result := L2.FC;
Exit;
end;
end;
  Result := 0;
end;
end.

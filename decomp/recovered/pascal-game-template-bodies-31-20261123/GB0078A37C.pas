unit GB0078A37C;
interface
type
TV0078A37C = class;
TW0078A37C_1 = class;
TW0078A37C_2 = class;
TV0078A37C = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(P0: Integer): TW0078A37C_1;
  function sub_0078A37C(A: Integer): Integer;
end;
TW0078A37C_1 = class(TObject)
  F4: TW0078A37C_2;
end;
TW0078A37C_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV0078A37C.dep_0078A374: Integer;
begin Result := 0; end;
function TV0078A37C.dep_0078A03C(P0: Integer): TW0078A37C_1;
begin Result := nil; end;
function TW0078A37C_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV0078A37C.sub_0078A37C(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_0078A374;
  for I1 := 0 to (L0 - 1) do begin
if dep_0078A03C(I1).F4.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.

unit GB0075D298;
interface
type
TW0075D298_0 = class;
TW0075D298_1 = class;
TW0075D298_2 = class;
TW0075D298_0 = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(P0: Integer): Integer;
end;
TW0075D298_1 = class(TObject)

end;
TW0075D298_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0075D298 = class(TObject) function sub_0075D298(A: TW0075D298_0; B: TW0075D298_2): Integer; end;
function dep_00896BAC(P0: TObject; const P1: AnsiString; P2: Integer): AnsiString;
implementation
function TW0075D298_0.dep_0089909C: Integer;
begin Result := 0; end;
function TW0075D298_0.dep_008990A4(P0: Integer): Integer;
begin Result := 0; end;
function TW0075D298_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_00896BAC(P0: TObject; const P1: AnsiString; P2: Integer): AnsiString;
begin Result := ''; end;
function TV0075D298.sub_0075D298(A: TW0075D298_0; B: TW0075D298_2): Integer;
var L0: Integer; I1: Integer; L2: TW0075D298_1;
begin
  Result := 0;
  L0 := A.dep_0089909C;
  for I1 := 0 to (L0 - 1) do begin
L2 := TW0075D298_1(A.dep_008990A4(I1));
if B.dep_0040BE30(dep_00896BAC(L2, 'Name', 0)) then begin
Result := Integer(L2);
Break;
end;
end;
end;
end.

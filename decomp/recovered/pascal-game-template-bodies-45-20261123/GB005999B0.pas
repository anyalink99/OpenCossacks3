unit GB005999B0;
interface
type
TV005999B0 = class;
TW005999B0_1 = class;
TW005999B0_2 = class;
TV005999B0 = class(TObject)
  function dep_00599B04: Integer;
  function dep_00599988(P0: Integer): TW005999B0_1;
  function sub_005999B0(A: AnsiString; B: Integer): Integer;
end;
TW005999B0_1 = class(TObject)
  F4: TW005999B0_2;
end;
TW005999B0_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV005999B0.dep_00599B04: Integer;
begin Result := 0; end;
function TV005999B0.dep_00599988(P0: Integer): TW005999B0_1;
begin Result := nil; end;
function TW005999B0_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV005999B0.sub_005999B0(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00599B04;
  for I1 := 0 to (L0 - 1) do begin
if dep_00599988(I1).F4.dep_0040BE30(A) then begin
Result := Integer(dep_00599988(I1));
Break;
end;
end;
end;
end.

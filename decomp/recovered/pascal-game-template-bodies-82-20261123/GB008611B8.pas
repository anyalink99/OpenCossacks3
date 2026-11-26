unit GB008611B8;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TX = class(TObject)
  function dep_0086122C: Integer;
  function dep_00860FB4(I: Integer): TI;
  function sub_008611B8(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_0086122C: Integer; begin Result := 0; end;
function TX.dep_00860FB4(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_008611B8(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := dep_0086122C - 1 downto 0 do
    if dep_0040BE30(dep_00860FB4(I).F8, S) then begin
      Result := dep_00860FB4(I);
      Break;
    end;
end;
end.

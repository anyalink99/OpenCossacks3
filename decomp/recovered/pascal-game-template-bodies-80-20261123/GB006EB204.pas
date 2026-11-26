unit GB006EB204;
//M sub_006EB204
interface
type
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
end;
TG = class(TObject)
  Pad0: array[0..$74-$4-1] of Byte;
  F74: TN;
end;
function dep_00705944: TG;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_006EB204(const A, B: AnsiString): Integer; stdcall;
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_006EB204(const A, B: AnsiString): Integer; stdcall;
var I: Integer;
begin
  if dep_00705944.F74 <> nil then
    for I := dep_00705944.F74.dep_008959B0 - 1 downto 0 do
      if dep_0040BE30(dep_00705944.F74.dep_00895D5C(I).dep_00896BAC(A, ''), B) then begin
        Result := I;
        Exit;
      end;
  Result := -1;
end;
end.

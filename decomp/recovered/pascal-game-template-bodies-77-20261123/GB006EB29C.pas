unit GB006EB29C;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TW = class(TObject)
  Pad: array[0..$74-4-1] of Byte;
  F74: TN;
end;
function dep_00705944: TW;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_006EB29C(const Name, Value: AnsiString): Integer; stdcall;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function dep_00705944: TW; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_006EB29C(const Name, Value: AnsiString): Integer; stdcall;
var S1, S2: AnsiString;
begin
  if dep_00705944.F74 <> nil then
    if Value = '' then
    begin
      for Result := dep_00705944.F74.dep_008959B0 - 1 downto 0 do
      begin
        S2 := dep_00705944.F74.dep_00895D5C(Result).dep_00896BAC(Name, '');
        if S2 <> '' then Exit;
      end;
    end
    else
      for Result := dep_00705944.F74.dep_008959B0 - 1 downto 0 do
      begin
        S1 := dep_00705944.F74.dep_00895D5C(Result).dep_00896BAC(Name, '');
        if (S1 <> '') and not dep_0040BE30(S1, Value) then Exit;
      end;
  Result := -1;
end;
end.

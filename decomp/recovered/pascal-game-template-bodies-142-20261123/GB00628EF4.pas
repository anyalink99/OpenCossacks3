unit GB00628EF4;
interface
type
TC0080973C = class(TObject) end;
TI = class(TObject)
  F4: Integer;
end;
TL = class(TObject)
  function dep_00629F00: Integer;
  function dep_00629E8C(I: Integer): TI;
  function dep_00629DB8(O: TObject): Integer;
  function sub_00628EF4(const S: AnsiString): Integer;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function TL.dep_00629F00: Integer; begin Result := 0; end;
function TL.dep_00629E8C(I: Integer): TI; begin Result := nil; end;
function TL.dep_00629DB8(O: TObject): Integer; begin Result := 0; end;
function TL.sub_00628EF4(const S: AnsiString): Integer;
var
  A, B: AnsiString;
  V: Integer;
begin
  Result := -1;
  if dep_0040BE30(S, 'Count') or dep_0040BE30(S, 'GetCount') then
    Result := dep_00629F00
  else
  begin
    V := dep_0089B208(S, A, B);
    if (V >= 0) and (V < dep_00629F00) then
    begin
      V := Integer(dep_00629E8C(V));
      if TI(V) <> nil then
        if dep_0040BE30(A, 'Get') or dep_0040BE30(A, 'Decal') then
          Result := TI(V).F4;
    end
    else if TObject(V) is TC0080973C then
      if dep_0040BE30(A, 'IndexOf') then
        Result := dep_00629DB8(TObject(V));
  end;
end;
end.

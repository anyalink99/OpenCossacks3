unit GB004A1708;
interface
var
  dep_008F4A5C: AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0040CD2C(const S: AnsiString; A: Integer): Cardinal;
procedure dep_0040CE40;
function sub_004A1708(const S: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0040CD2C(const S: AnsiString; A: Integer): Cardinal; begin Result := 0; end;
procedure dep_0040CE40; begin end;
function sub_004A1708(const S: AnsiString): Boolean;
begin
  if (S <> '') and dep_0040BE30(dep_008F4A5C, S) then
    Result := True
  else begin
    Result := dep_0040CD2C(S, 0) <> $FFFFFFFF;
    dep_0040CE40;
    if Result then dep_008F4A5C := S;
  end;
end;
end.

unit GB004C322C;
interface
function sub_004C322C(Dir: AnsiString): Boolean;
function dep_004A17E8(const S: AnsiString): AnsiString;
function dep_00411B58(const S: AnsiString): AnsiString;
function dep_0040D0A4(const S: AnsiString): AnsiString;
function dep_004C3188(const S: AnsiString): Boolean;
function dep_004C3190(const S: AnsiString): Boolean;
implementation
function dep_004A17E8(const S: AnsiString): AnsiString; begin end;
function dep_00411B58(const S: AnsiString): AnsiString; begin end;
function dep_0040D0A4(const S: AnsiString): AnsiString; begin end;
function dep_004C3188(const S: AnsiString): Boolean; begin Result := False; end;
function dep_004C3190(const S: AnsiString): Boolean; begin Result := False; end;
function sub_004C322C(Dir: AnsiString): Boolean;
begin
  Result := True;
  if Dir <> '' then
  begin
    Dir := dep_00411B58(dep_004A17E8(Dir));
    if (Length(Dir) < 3) or dep_004C3188(Dir) or (dep_0040D0A4(Dir) = Dir) then Exit;
    if not (sub_004C322C(dep_0040D0A4(Dir)) and dep_004C3190(Dir)) then
      Result := False
    else
      Result := True;
  end;
end;
end.

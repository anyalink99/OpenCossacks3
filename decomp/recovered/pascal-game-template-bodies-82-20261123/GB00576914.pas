unit GB00576914;
interface
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_00576914(const S: AnsiString): Byte;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00576914(const S: AnsiString): Byte;
begin
  if dep_0040BE30(S, 'Summer') then begin Result := 0; Exit; end;
  if dep_0040BE30(S, 'Autumn') then Result := 1
  else if dep_0040BE30(S, 'Winter') then Result := 2
  else if dep_0040BE30(S, 'Spring') then Result := 3
  else Result := 0;
end;
end.

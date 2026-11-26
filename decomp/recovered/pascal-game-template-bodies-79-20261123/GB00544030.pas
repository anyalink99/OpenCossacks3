unit GB00544030;
interface
function sub_00544030(const S: AnsiString; D: Byte): Byte;
function dep_0040BD3C(const S: AnsiString): AnsiString;
implementation
function dep_0040BD3C(const S: AnsiString): AnsiString; begin end;
function sub_00544030(const S: AnsiString; D: Byte): Byte;
begin
  if dep_0040BD3C(S) = 'tssingle' then D := 0
  else if dep_0040BD3C(S) = 'tsdouble' then D := 1
  else if dep_0040BD3C(S) = 'tstriple' then D := 2
  else if dep_0040BD3C(S) = 'tstetris' then D := 3
  else if dep_0040BD3C(S) = 'tsquinque' then D := 4;
  Result := D;
end;
end.

unit GB005CFBE4;
interface
type
TV005CFBE4 = class;
TV005CFBE4 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: Integer;
  function dep_005BEC44: AnsiString;
  function dep_005C4CF0: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFBE4(A: Integer; B: Integer);
end;
implementation
function TV005CFBE4.dep_005BEC44: AnsiString;
begin Result := ''; end;
function TV005CFBE4.dep_005C4CF0: AnsiString;
begin Result := ''; end;
procedure TV005CFBE4.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFBE4.sub_005CFBE4(A: Integer; B: Integer);
begin
  if F78 <> 0 then Exit;
  dep_005CF578(F78, dep_005BEC44, dep_005C4CF0);
end;
end.

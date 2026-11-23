unit GB005CFCD4;
interface
type
TV005CFCD4 = class;
TV005CFCD4 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: Integer;
  function dep_005BEE4C: AnsiString;
  function dep_005C6A70: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFCD4(A: Integer; B: Integer);
end;
implementation
function TV005CFCD4.dep_005BEE4C: AnsiString;
begin Result := ''; end;
function TV005CFCD4.dep_005C6A70: AnsiString;
begin Result := ''; end;
procedure TV005CFCD4.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFCD4.sub_005CFCD4(A: Integer; B: Integer);
begin
  if F80 <> 0 then Exit;
  dep_005CF578(F80, dep_005BEE4C, dep_005C6A70);
end;
end.

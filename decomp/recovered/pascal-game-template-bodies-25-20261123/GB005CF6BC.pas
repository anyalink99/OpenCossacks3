unit GB005CF6BC;
interface
type
TV005CF6BC = class;
TV005CF6BC = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
  function dep_005BE1A8: AnsiString;
  function dep_005BF568: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF6BC(A: Integer; B: Integer);
end;
implementation
function TV005CF6BC.dep_005BE1A8: AnsiString;
begin Result := ''; end;
function TV005CF6BC.dep_005BF568: AnsiString;
begin Result := ''; end;
procedure TV005CF6BC.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF6BC.sub_005CF6BC(A: Integer; B: Integer);
begin
  if F4C <> 0 then Exit;
  dep_005CF578(F4C, dep_005BE1A8, dep_005BF568);
end;
end.

unit GB005CF89C;
interface
type
TV005CF89C = class;
TV005CF89C = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
  function dep_005BE528: AnsiString;
  function dep_005C09D8: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF89C(A: Integer; B: Integer);
end;
implementation
function TV005CF89C.dep_005BE528: AnsiString;
begin Result := ''; end;
function TV005CF89C.dep_005C09D8: AnsiString;
begin Result := ''; end;
procedure TV005CF89C.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF89C.sub_005CF89C(A: Integer; B: Integer);
begin
  if F5C <> 0 then Exit;
  dep_005CF578(F5C, dep_005BE528, dep_005C09D8);
end;
end.

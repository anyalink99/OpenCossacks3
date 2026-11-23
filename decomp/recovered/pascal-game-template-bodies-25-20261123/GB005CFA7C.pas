unit GB005CFA7C;
interface
type
TV005CFA7C = class;
TV005CFA7C = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: Integer;
  function dep_005BE938: AnsiString;
  function dep_005C255C: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFA7C(A: Integer; B: Integer);
end;
implementation
function TV005CFA7C.dep_005BE938: AnsiString;
begin Result := ''; end;
function TV005CFA7C.dep_005C255C: AnsiString;
begin Result := ''; end;
procedure TV005CFA7C.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFA7C.sub_005CFA7C(A: Integer; B: Integer);
begin
  if F6C <> 0 then Exit;
  dep_005CF578(F6C, dep_005BE938, dep_005C255C);
end;
end.

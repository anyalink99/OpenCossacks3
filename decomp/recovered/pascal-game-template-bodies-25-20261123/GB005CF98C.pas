unit GB005CF98C;
interface
type
TV005CF98C = class;
TV005CF98C = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Integer;
  function dep_005BE730: AnsiString;
  function dep_005C1630: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF98C(A: Integer; B: Integer);
end;
implementation
function TV005CF98C.dep_005BE730: AnsiString;
begin Result := ''; end;
function TV005CF98C.dep_005C1630: AnsiString;
begin Result := ''; end;
procedure TV005CF98C.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF98C.sub_005CF98C(A: Integer; B: Integer);
begin
  if F64 <> 0 then Exit;
  dep_005CF578(F64, dep_005BE730, dep_005C1630);
end;
end.

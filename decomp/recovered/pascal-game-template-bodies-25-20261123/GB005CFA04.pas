unit GB005CFA04;
interface
type
TV005CFA04 = class;
TV005CFA04 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  function dep_005BE834: AnsiString;
  function dep_005C1BBC: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFA04(A: Integer; B: Integer);
end;
implementation
function TV005CFA04.dep_005BE834: AnsiString;
begin Result := ''; end;
function TV005CFA04.dep_005C1BBC: AnsiString;
begin Result := ''; end;
procedure TV005CFA04.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFA04.sub_005CFA04(A: Integer; B: Integer);
begin
  if F68 <> 0 then Exit;
  dep_005CF578(F68, dep_005BE834, dep_005C1BBC);
end;
end.

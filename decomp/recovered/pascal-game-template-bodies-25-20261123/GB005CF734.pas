unit GB005CF734;
interface
type
TV005CF734 = class;
TV005CF734 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Integer;
  function dep_005BE288: AnsiString;
  function dep_005BF7C4: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF734(A: Integer; B: Integer);
end;
implementation
function TV005CF734.dep_005BE288: AnsiString;
begin Result := ''; end;
function TV005CF734.dep_005BF7C4: AnsiString;
begin Result := ''; end;
procedure TV005CF734.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF734.sub_005CF734(A: Integer; B: Integer);
begin
  if F50 <> 0 then Exit;
  dep_005CF578(F50, dep_005BE288, dep_005BF7C4);
end;
end.

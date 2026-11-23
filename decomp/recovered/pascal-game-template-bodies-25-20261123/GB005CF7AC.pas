unit GB005CF7AC;
interface
type
TV005CF7AC = class;
TV005CF7AC = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  function dep_005BE368: AnsiString;
  function dep_005BFE34: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF7AC(A: Integer; B: Integer);
end;
implementation
function TV005CF7AC.dep_005BE368: AnsiString;
begin Result := ''; end;
function TV005CF7AC.dep_005BFE34: AnsiString;
begin Result := ''; end;
procedure TV005CF7AC.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF7AC.sub_005CF7AC(A: Integer; B: Integer);
begin
  if F54 <> 0 then Exit;
  dep_005CF578(F54, dep_005BE368, dep_005BFE34);
end;
end.

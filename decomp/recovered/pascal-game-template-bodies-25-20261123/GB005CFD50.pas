unit GB005CFD50;
interface
type
TV005CFD50 = class;
TV005CFD50 = class(TObject)
  Pad0: array[0..127] of Byte;
  F84: Integer;
  function dep_005BEF50: AnsiString;
  function dep_005C7B28: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFD50(A: Integer; B: Integer);
end;
implementation
function TV005CFD50.dep_005BEF50: AnsiString;
begin Result := ''; end;
function TV005CFD50.dep_005C7B28: AnsiString;
begin Result := ''; end;
procedure TV005CFD50.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFD50.sub_005CFD50(A: Integer; B: Integer);
begin
  if F84 <> 0 then Exit;
  dep_005CF578(F84, dep_005BEF50, dep_005C7B28);
end;
end.

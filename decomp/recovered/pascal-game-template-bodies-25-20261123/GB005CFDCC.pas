unit GB005CFDCC;
interface
type
TV005CFDCC = class;
TV005CFDCC = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: Integer;
  function dep_005BF054: AnsiString;
  function dep_005C8938: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFDCC(A: Integer; B: Integer);
end;
implementation
function TV005CFDCC.dep_005BF054: AnsiString;
begin Result := ''; end;
function TV005CFDCC.dep_005C8938: AnsiString;
begin Result := ''; end;
procedure TV005CFDCC.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFDCC.sub_005CFDCC(A: Integer; B: Integer);
begin
  if F88 <> 0 then Exit;
  dep_005CF578(F88, dep_005BF054, dep_005C8938);
end;
end.

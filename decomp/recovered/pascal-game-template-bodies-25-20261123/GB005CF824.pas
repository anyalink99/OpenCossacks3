unit GB005CF824;
interface
type
TV005CF824 = class;
TV005CF824 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
  function dep_005BE448: AnsiString;
  function dep_005C01FC: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF824(A: Integer; B: Integer);
end;
implementation
function TV005CF824.dep_005BE448: AnsiString;
begin Result := ''; end;
function TV005CF824.dep_005C01FC: AnsiString;
begin Result := ''; end;
procedure TV005CF824.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF824.sub_005CF824(A: Integer; B: Integer);
begin
  if F58 <> 0 then Exit;
  dep_005CF578(F58, dep_005BE448, dep_005C01FC);
end;
end.

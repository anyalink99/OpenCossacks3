unit GB005CFEC4;
interface
type
TV005CFEC4 = class;
TV005CFEC4 = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: Integer;
  function dep_005BF25C: AnsiString;
  function dep_005CAF24: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFEC4(A: Integer; B: Integer);
end;
implementation
function TV005CFEC4.dep_005BF25C: AnsiString;
begin Result := ''; end;
function TV005CFEC4.dep_005CAF24: AnsiString;
begin Result := ''; end;
procedure TV005CFEC4.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFEC4.sub_005CFEC4(A: Integer; B: Integer);
begin
  if F90 <> 0 then Exit;
  dep_005CF578(F90, dep_005BF25C, dep_005CAF24);
end;
end.

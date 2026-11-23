unit GB005CFC5C;
interface
type
TV005CFC5C = class;
TV005CFC5C = class(TObject)
  Pad0: array[0..119] of Byte;
  F7C: Integer;
  function dep_005BED48: AnsiString;
  function dep_005C5DCC: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFC5C(A: Integer; B: Integer);
end;
implementation
function TV005CFC5C.dep_005BED48: AnsiString;
begin Result := ''; end;
function TV005CFC5C.dep_005C5DCC: AnsiString;
begin Result := ''; end;
procedure TV005CFC5C.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFC5C.sub_005CFC5C(A: Integer; B: Integer);
begin
  if F7C <> 0 then Exit;
  dep_005CF578(F7C, dep_005BED48, dep_005C5DCC);
end;
end.

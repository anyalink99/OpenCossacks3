unit GB005CF914;
interface
type
TV005CF914 = class;
TV005CF914 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
  function dep_005BE62C: AnsiString;
  function dep_005C0DFC: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CF914(A: Integer; B: Integer);
end;
implementation
function TV005CF914.dep_005BE62C: AnsiString;
begin Result := ''; end;
function TV005CF914.dep_005C0DFC: AnsiString;
begin Result := ''; end;
procedure TV005CF914.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CF914.sub_005CF914(A: Integer; B: Integer);
begin
  if F60 <> 0 then Exit;
  dep_005CF578(F60, dep_005BE62C, dep_005C0DFC);
end;
end.

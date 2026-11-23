unit GB005CFF40;
interface
type
TV005CFF40 = class;
TV005CFF40 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: Integer;
  function dep_005BF360: AnsiString;
  function dep_005CC700: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFF40(A: Integer; B: Integer);
end;
implementation
function TV005CFF40.dep_005BF360: AnsiString;
begin Result := ''; end;
function TV005CFF40.dep_005CC700: AnsiString;
begin Result := ''; end;
procedure TV005CFF40.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFF40.sub_005CFF40(A: Integer; B: Integer);
begin
  if F94 <> 0 then Exit;
  dep_005CF578(F94, dep_005BF360, dep_005CC700);
end;
end.

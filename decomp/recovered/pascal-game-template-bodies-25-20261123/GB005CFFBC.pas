unit GB005CFFBC;
interface
type
TV005CFFBC = class;
TV005CFFBC = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: Integer;
  function dep_005BF464: AnsiString;
  function dep_005CDC34: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFFBC(A: Integer; B: Integer);
end;
implementation
function TV005CFFBC.dep_005BF464: AnsiString;
begin Result := ''; end;
function TV005CFFBC.dep_005CDC34: AnsiString;
begin Result := ''; end;
procedure TV005CFFBC.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFFBC.sub_005CFFBC(A: Integer; B: Integer);
begin
  if F98 <> 0 then Exit;
  dep_005CF578(F98, dep_005BF464, dep_005CDC34);
end;
end.

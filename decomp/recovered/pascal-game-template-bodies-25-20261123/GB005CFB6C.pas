unit GB005CFB6C;
interface
type
TV005CFB6C = class;
TV005CFB6C = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: Integer;
  function dep_005BEB40: AnsiString;
  function dep_005C4028: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFB6C(A: Integer; B: Integer);
end;
implementation
function TV005CFB6C.dep_005BEB40: AnsiString;
begin Result := ''; end;
function TV005CFB6C.dep_005C4028: AnsiString;
begin Result := ''; end;
procedure TV005CFB6C.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFB6C.sub_005CFB6C(A: Integer; B: Integer);
begin
  if F74 <> 0 then Exit;
  dep_005CF578(F74, dep_005BEB40, dep_005C4028);
end;
end.

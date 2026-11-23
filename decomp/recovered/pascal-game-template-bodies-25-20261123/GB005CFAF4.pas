unit GB005CFAF4;
interface
type
TV005CFAF4 = class;
TV005CFAF4 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: Integer;
  function dep_005BEA3C: AnsiString;
  function dep_005C30B8: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFAF4(A: Integer; B: Integer);
end;
implementation
function TV005CFAF4.dep_005BEA3C: AnsiString;
begin Result := ''; end;
function TV005CFAF4.dep_005C30B8: AnsiString;
begin Result := ''; end;
procedure TV005CFAF4.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFAF4.sub_005CFAF4(A: Integer; B: Integer);
begin
  if F70 <> 0 then Exit;
  dep_005CF578(F70, dep_005BEA3C, dep_005C30B8);
end;
end.

unit GB005CFE48;
interface
type
TV005CFE48 = class;
TV005CFE48 = class(TObject)
  Pad0: array[0..135] of Byte;
  F8C: Integer;
  function dep_005BF158: AnsiString;
  function dep_005C9B5C: AnsiString;
  procedure dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
  procedure sub_005CFE48(A: Integer; B: Integer);
end;
implementation
function TV005CFE48.dep_005BF158: AnsiString;
begin Result := ''; end;
function TV005CFE48.dep_005C9B5C: AnsiString;
begin Result := ''; end;
procedure TV005CFE48.dep_005CF578(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
procedure TV005CFE48.sub_005CFE48(A: Integer; B: Integer);
begin
  if F8C <> 0 then Exit;
  dep_005CF578(F8C, dep_005BF158, dep_005C9B5C);
end;
end.

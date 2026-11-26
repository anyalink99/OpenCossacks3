unit GB007CFDA0;
interface
type
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: Boolean;
  function dep_007CFD08: TX;
  function dep_007CFD4C: Boolean;
  procedure dep_004C9E38(B: Boolean);
  procedure dep_004C9E30;
  procedure sub_007CFDA0;
end;
implementation
function TX.dep_007CFD08: TX; begin Result := nil; end;
function TX.dep_007CFD4C: Boolean; begin Result := False; end;
procedure TX.dep_004C9E38(B: Boolean); begin end;
procedure TX.dep_004C9E30; begin end;
procedure TX.sub_007CFDA0;
var O: TX;
begin
  if FA0 then O := Self else O := dep_007CFD08;
  if O.dep_007CFD4C then O.dep_004C9E38(True) else O.dep_004C9E38(False);
  O.dep_004C9E30;
end;
end.

unit GB007A29C4;
interface
type
TX = class;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TX;
  procedure dep_008638E0(const S: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
  function dep_007A270C: TR;
  procedure sub_007A29C4;
end;
implementation
procedure TR.dep_008638E0(const S: AnsiString); begin end;
function TX.dep_007A270C: TR; begin Result := nil; end;
procedure TX.sub_007A29C4;
begin
  if (dep_007A270C <> nil) and (Length(F14) > 0) then begin
    dep_007A270C.F10 := Self;
    dep_007A270C.dep_008638E0(F14);
  end;
end;
end.

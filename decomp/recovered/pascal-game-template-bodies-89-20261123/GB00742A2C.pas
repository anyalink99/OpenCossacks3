unit GB00742A2C;
interface
type
TR = class(TObject)
  Pad0: array[0..$F7-5] of Byte;
  FF7: Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$134-5] of Byte;
  F134: Boolean;
  function dep_00742070: TR;
  procedure sub_00742A2C(V: Boolean);
end;
implementation
function TX.dep_00742070: TR; begin Result := nil; end;
procedure TX.sub_00742A2C(V: Boolean);
begin
  F134 := V;
  dep_00742070.FF7 := V;
end;
end.

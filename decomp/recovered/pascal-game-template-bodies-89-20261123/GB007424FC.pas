unit GB007424FC;
interface
type
TR = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Pointer;
  function dep_00740868: TR;
  procedure sub_007424FC(V: Pointer);
end;
implementation
function TX.dep_00740868: TR; begin Result := nil; end;
procedure TX.sub_007424FC(V: Pointer);
begin
  if V = nil then V := dep_00740868.F74;
  F120 := V;
end;
end.

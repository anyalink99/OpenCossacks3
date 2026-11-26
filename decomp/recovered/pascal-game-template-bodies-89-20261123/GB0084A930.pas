unit GB0084A930;
interface
type
TR = record A, B: Integer; end;
TL = class(TObject)
  function dep_007D9374(P: Pointer): TR;
end;
TX = class(TObject)
  F4: TL;
  procedure dep_0084A7D8(A, B: Integer);
  procedure sub_0084A930(P: Pointer);
end;
implementation
function TL.dep_007D9374(P: Pointer): TR; begin end;
procedure TX.dep_0084A7D8(A, B: Integer); begin end;
procedure TX.sub_0084A930(P: Pointer);
var L: TR;
begin
  L := F4.dep_007D9374(P);
  dep_0084A7D8(L.A, L.B);
end;
end.

//@TS.sub_007C7E30
unit GB007C7E30;
interface
type
TR = class(TObject)
  function dep_0078F90C: Pointer;
end;
TA = class(TObject)
  F4: TR;
end;
TS = class(TObject)
  Pad: array[0..$A8-5] of Byte;
  FA8: TA;
  procedure dep_007C7300(P: Pointer);
  procedure sub_007C7E30;
end;
implementation
function TR.dep_0078F90C: Pointer; begin Result := nil; end;
procedure TS.dep_007C7300(P: Pointer); begin end;
procedure TS.sub_007C7E30;
var P: Pointer;
begin
  if FA8 <> nil then P := FA8.F4.dep_0078F90C else P := nil;
  if P <> nil then dep_007C7300(P);
end;
end.

unit GB00879B74;
interface
type
PNode = ^TNode;
TNode = record Data: Pointer; Next: PNode; end;
TX = class(TObject)
  F4: PNode;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  procedure sub_00879B74;
end;
implementation
procedure TX.sub_00879B74;
var P: PNode;
begin
  if F4 <> nil then
    while F4 <> nil do begin
      P := F4;
      F4 := P^.Next;
      FreeMem(P^.Data, F14);
      FreeMem(P);
    end;
  F4 := nil;
  F8 := 0;
  FC := 0;
  F10 := 0;
end;
end.

unit GB00879BE8;
interface
type
PNode = ^TNode;
TNode = record Data: Pointer; Next: PNode; end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: PNode;
  F10: Cardinal;
  F14: Integer;
  function sub_00879BE8(P: Pointer): Boolean;
end;
implementation
function TX.sub_00879BE8(P: Pointer): Boolean;
begin
  Result := (F10 > 0) and (FC^.Next <> nil) and (P <> nil);
  if Result then begin
    Move(FC^.Next^.Data^, P^, F14);
    FC := FC^.Next;
  end;
end;
end.

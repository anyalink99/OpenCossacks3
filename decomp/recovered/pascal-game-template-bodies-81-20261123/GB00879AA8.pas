unit GB00879AA8;
//sym TX.sub_00879AA8
interface
type
PNode = ^TNode;
TNode = record Data: Pointer; Next: PNode; end;
TX = class(TObject)
  F4: PNode;
  F8: Integer;
  FC: PNode;
  F10: Cardinal;
  F14: Integer;
  function sub_00879AA8: Boolean;
end;
implementation
function TX.sub_00879AA8: Boolean;
var N, P: PNode;
begin
  if (FC = nil) or not (F10 > 0) then Result := False else Result := True;
  if Result then begin
    N := FC;
    P := F4;
    if P = N then begin
      F4 := N^.Next;
      FC := FC^.Next;
      FreeMem(N^.Data, F14);
      FreeMem(N);
      Dec(F10);
    end else begin
      while (P <> nil) and (N <> P^.Next) do P := P^.Next;
      if P <> nil then begin
        P^.Next := N^.Next;
        FC := FC^.Next;
        FreeMem(N^.Data, F14);
        FreeMem(N);
        Dec(F10);
      end;
    end;
  end;
end;
end.

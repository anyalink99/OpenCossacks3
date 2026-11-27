unit GB00879A0C;
interface
type
PNode = ^TNode;
TNode = record F0: Pointer; F4: PNode; end;
TS = class(TObject) public
  F4: PNode; F8: Integer; FC: PNode; F10: Integer; F14: Integer;
  function sub_00879A0C(Src: Pointer): Boolean;
end;
implementation
function TS.sub_00879A0C(Src: Pointer): Boolean;
var P: PNode;
begin
  GetMem(P, 8);
  FillChar(P^, 8, 0);
  Result := P <> nil;
  if Result then begin
    GetMem(P^.F0, F14);
    FillChar(P^.F0^, F14, 0);
    Result := P^.F0 <> nil;
    if Result then begin
      P^.F4 := F4;
      F4 := P;
      FC := P;
      Move(Src^, P^.F0^, F14);
      Inc(F10);
    end;
  end;
end;
end.


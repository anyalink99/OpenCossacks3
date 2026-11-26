unit GB005691D4;
interface
type
TQ = class(TObject)
  procedure dep_00562470(P: TObject);
end;
TE = class(TObject)
  function dep_005658F4(A: Integer): TQ;
end;
TP = class(TObject)
  procedure M21(P: TObject);
end;
TXLODProxyActor = class(TP)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TE;
  FA4: Integer;
  procedure M21(P: TObject);
end;
implementation
procedure TQ.dep_00562470(P: TObject); begin end;
function TE.dep_005658F4(A: Integer): TQ; begin Result := nil; end;
procedure TP.M21(P: TObject); begin end;
procedure TXLODProxyActor.M21(P: TObject);
var E: TE;
begin
  P := P;
  E := FA0;
  if E <> nil then
    E.dep_005658F4(FA4).dep_00562470(P)
  else
    inherited M21(P);
end;
end.

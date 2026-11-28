unit GB0084DC04;
interface
type
TN = procedure(Sender: TObject) of object;
TQ = class(TObject)
  procedure dep_0084A20C(N: TN);
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TQ;
  procedure dep_0084A5A0(Sender: TObject);
  procedure SetMask(V: TQ);
end;
implementation
procedure TQ.dep_0084A20C(N: TN); begin end;
procedure TX.dep_0084A5A0(Sender: TObject); begin end;
procedure TX.SetMask(V: TQ);
begin
  F8 := V;
  if F8 <> nil then F8.dep_0084A20C(dep_0084A5A0);
end;
end.

unit GB0086EDE0;
interface
type
TEv = procedure(Sender: TObject) of object;
TT = class(TObject)
  Pad0: array[0..$118-5] of Byte;
  F118: TEv;
end;
TX = class(TObject)
  F4: Integer;
  F8: TT;
  Pad0: array[0..$38-$C-1] of Byte;
  F38: TEv;
  procedure dep_0086EF20(Sender: TObject);
  procedure dep_0086EF48(Sender: TObject);
  procedure sub_0086EDE0(Value: TEv);
end;
implementation
procedure TX.dep_0086EF20(Sender: TObject); begin end;
procedure TX.dep_0086EF48(Sender: TObject); begin end;
procedure TX.sub_0086EDE0(Value: TEv);
begin
  F38 := Value;
  if F8 <> nil then
    if Assigned(F38) then F8.F118 := dep_0086EF20
    else F8.F118 := dep_0086EF48;
end;
end.

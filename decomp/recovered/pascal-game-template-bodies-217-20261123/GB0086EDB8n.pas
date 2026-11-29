unit GB0086EDB8n;
interface
type
  TOb = class;
  TEv = procedure(Sender: TObject) of object;
  THandledEv = procedure(Sender: TObject; var Handled: Boolean) of object;
  TOb = class(TObject)
    Pad: array[0..$118-5] of Byte;
    F118: TEv;
  end;
  TX = class(TObject)
    F4: Integer;
    F8: TOb;
    Pad: array[0..$38-$C-1] of Byte;
    F38: THandledEv;
    procedure dep_0086EDE0(Value: THandledEv);
    procedure sub_0086EDB8(V: TOb);
  end;
implementation
procedure TX.dep_0086EDE0(Value: THandledEv); begin end;
procedure TX.sub_0086EDB8(V: TOb);
begin
  if F8 <> nil then F8.F118 := nil;
  F8 := V;
  dep_0086EDE0(F38);
end;
end.

unit GB005BAD74;
interface
type
TNE = procedure(Sender: TObject) of object;
TQ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TNE;
  Pad1: array[0..7] of Byte;
  F60: TNE;
  Pad2: array[0..$78-$68-1] of Byte;
  F78: TNE;
end;
TL = class(TObject)
  procedure dep_005AD678(I: Integer; E: TNE);
end;
TXLan = class(TObject)
  F4: TL;
  F8: TQ;
  procedure dep_005B73E4(Sender: TObject);
  procedure dep_005B7528(Sender: TObject);
  procedure dep_005B7674(Sender: TObject);
  procedure M10;
end;
implementation
procedure TL.dep_005AD678(I: Integer; E: TNE); begin end;
procedure TXLan.dep_005B73E4(Sender: TObject); begin end;
procedure TXLan.dep_005B7528(Sender: TObject); begin end;
procedure TXLan.dep_005B7674(Sender: TObject); begin end;
procedure TXLan.M10;
begin
  with F8 do begin
    F50 := dep_005B73E4;
    F60 := dep_005B7528;
    F78 := dep_005B7674;
  end;
  F4.dep_005AD678(2, dep_005B73E4);
  F4.dep_005AD678(3, dep_005B7528);
  F4.dep_005AD678(0, dep_005B7674);
end;
end.

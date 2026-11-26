unit GB00855EC4;
interface
type TQ = class(TObject)
  procedure dep_004C0710;
end;
TX = class(TObject)
  Pad: array[0..$4C-5] of Byte;
  F4C: TQ;
  procedure sub_00855EC4;
end;
implementation
procedure TQ.dep_004C0710; begin end;
procedure TX.sub_00855EC4;
begin
  try
    if F4C <> nil then F4C.dep_004C0710;
  except
  end;
end;
end.

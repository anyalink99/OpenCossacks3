unit GB00855F00;
interface
type TQ = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure dep_004C0710;
end;
TX = class(TObject)
  Pad: array[0..$48-5] of Byte;
  F48: TQ;
  procedure sub_00855F00;
end;
implementation
procedure TQ.dep_004C0710; begin end;
procedure TX.sub_00855F00;
begin
  try
    if (F48 <> nil) and (F48.F8 <> 0) then F48.dep_004C0710;
  except
  end;
end;
end.

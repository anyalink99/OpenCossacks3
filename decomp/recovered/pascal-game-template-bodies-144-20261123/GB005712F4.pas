unit GB005712F4;
interface
type
TX = class(TObject)
  Pad: array[0..127] of Byte;
  F84: Boolean;
  procedure sub_005712F4;
end;
procedure dep_0056F4BC;
procedure dep_00570790;
implementation
procedure dep_0056F4BC; begin end;
procedure dep_00570790; begin end;
procedure TX.sub_005712F4;
begin
  try
    F84 := False;
    dep_0056F4BC;
    dep_00570790;
  except
  end;
end;
end.

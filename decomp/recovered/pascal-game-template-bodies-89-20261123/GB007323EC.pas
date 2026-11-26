unit GB007323EC;
interface
type
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$F1-$1D-1] of Byte;
  FF1: Byte;
  Pad2: array[0..$130-$F2-1] of Byte;
  F130: Boolean;
  function sub_007323EC: Boolean;
end;
implementation
function TX.sub_007323EC: Boolean;
begin
  case FF1 of
    3: Result := F1C in [2..3];
    1: Result := not F130;
  else Result := True;
  end;
end;
end.

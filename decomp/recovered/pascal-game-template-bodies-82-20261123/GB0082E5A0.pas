unit GB0082E5A0;
interface
type
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
end;
TD0082E1CC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  F1C: Integer;
  constructor dep_0082E1CC;
end;
TD0082E1CCC = class of TD0082E1CC;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TA;
  F20: TA;
  F24: Integer;
  F28: TD0082E1CC;
  procedure sub_0082E5A0;
end;
var dep_0082D480: TD0082E1CCC;
implementation
constructor TD0082E1CC.dep_0082E1CC; begin end;
procedure TX.sub_0082E5A0;
begin
  if (F28 = nil) and (F1C <> nil) and (F20 <> nil) then begin
    F28 := dep_0082D480.dep_0082E1CC;
    F28.F18 := F1C.F1C;
    F28.F1C := F20.F24;
  end;
end;
end.

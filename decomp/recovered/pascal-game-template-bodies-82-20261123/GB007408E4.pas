unit GB007408E4;
interface
type
TD0079AD10 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  Pad1: array[0..$40-$14-1] of Byte;
  F40: Boolean;
  constructor dep_0079AD10(A: Integer);
end;
TD0079AD10C = class of TD0079AD10;
TG = class(TObject)
  Pad0: array[0..$330-5] of Byte;
  F330: Integer;
end;
TF = class(TObject)
  function dep_00710280: TG;
end;
TX = class(TObject)
  F4: TF;
  Pad0: array[0..$108-9] of Byte;
  F108: Integer;
  Pad1: array[0..$130-$10C-1] of Byte;
  F130: TD0079AD10;
  procedure sub_007408E4(Value: Integer);
end;
var
  dep_0079135C: TD0079AD10C;
implementation
constructor TD0079AD10.dep_0079AD10(A: Integer); begin end;
function TF.dep_00710280: TG; begin Result := nil; end;
procedure TX.sub_007408E4(Value: Integer);
begin
  F108 := Value;
  if (F130 = nil) or (F130.F10 <> F108) then begin
    F130.Free;
    F130 := dep_0079135C.dep_0079AD10(F108);
    F130.F40 := True;
  end;
  F4.dep_00710280.F330 := Value;
end;
end.

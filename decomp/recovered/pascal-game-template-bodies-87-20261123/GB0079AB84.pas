unit GB0079AB84;
interface
type
TD0079AD10 = class(TObject)
  constructor dep_0079AD10(A: TObject);
end;
TD0079AD10C = class of TD0079AD10;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Integer;
  F44: TL;
  procedure sub_0079AB84(P: Integer);
end;
var dep_0079135C: TD0079AD10C;
implementation
constructor TD0079AD10.dep_0079AD10(A: TObject); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
procedure TX.sub_0079AB84(P: Integer);
var I: Integer;
begin
  if P > 32 then P := 32;
  for I := F44.FC to P - 1 do
    F44.dep_0089DD90(dep_0079135C.dep_0079AD10(nil));
  F40 := P;
end;
end.

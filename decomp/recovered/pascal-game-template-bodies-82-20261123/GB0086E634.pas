unit GB0086E634;
interface
type
TD0086E05C = class(TObject)
  constructor dep_0086E05C(A: TObject);
end;
TD0086E05CC = class of TD0086E05C;
TL = class(TObject)
  procedure dep_0089DF80(I: Integer; O: TObject);
  procedure dep_0089DD90(O: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Integer;
  Pad1: array[0..$4C-$44-1] of Byte;
  F4C: TL;
  function dep_0086E5E4: Integer;
  function sub_0086E634(I: Integer): TD0086E05C;
end;
var
  dep_0086D900: TD0086E05CC;
implementation
constructor TD0086E05C.dep_0086E05C(A: TObject); begin end;
procedure TL.dep_0089DF80(I: Integer; O: TObject); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.dep_0086E5E4: Integer; begin Result := 0; end;
function TX.sub_0086E634(I: Integer): TD0086E05C;
begin
  F40 := -1;
  Result := dep_0086D900.dep_0086E05C(Self);
  if (I >= 0) and (I <= dep_0086E5E4) then
    F4C.dep_0089DF80(I, Result)
  else
    F4C.dep_0089DD90(Result);
end;
end.

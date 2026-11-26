unit GB00883ED4;
interface
type
TD0088443C = class(TObject)
  constructor dep_0088443C;
end;
TD0088443CC = class of TD0088443C;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DD90(P: TObject): Integer;
  procedure dep_0089DF80(I: Integer; P: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
  function sub_00883ED4(I: Integer): TD0088443C;
end;
var
  dep_00881648: TD0088443CC;
implementation
constructor TD0088443C.dep_0088443C; begin end;
function TL.dep_0089DD90(P: TObject): Integer; begin Result := 0; end;
procedure TL.dep_0089DF80(I: Integer; P: TObject); begin end;
function TX.sub_00883ED4(I: Integer): TD0088443C;
var T: TD0088443C;
begin
  Self := Self; Self := Self;
  I := I;
  T := dep_00881648.dep_0088443C;
  if (I < 0) or (I >= F4C.FC) then F4C.dep_0089DD90(T)
  else F4C.dep_0089DF80(I, T);
  Result := T;
end;
end.

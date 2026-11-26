unit GB0055B8F4;
interface
type
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TObject;
  procedure dep_0089DD90(P: TObject);
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TL;
  function sub_0055B8F4(X: TObject): Boolean;
end;
implementation
function TL.dep_0089DF30(I: Integer): TObject; begin Result := nil; end;
procedure TL.dep_0089DD90(P: TObject); begin end;
function TX.sub_0055B8F4(X: TObject): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to FC.FC - 1 do
    if FC.dep_0089DF30(I).ClassType = X.ClassType then Exit;
  FC.dep_0089DD90(X);
  Result := True;
end;
end.

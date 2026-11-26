unit GB007EF8AC;
interface
type
TIt = class(TObject) public
  FPad: array[0..$27] of Byte; F2C: Integer; F30: Single;
end;
TL = class(TObject) public
  F4, F8, FC: Integer;
  function dep_004C49A8(I: Integer): TIt;
end;
TML = class(TObject)
  procedure dep_00890844(O: TObject);
  procedure dep_0042E490(O: TObject);
end;
TOSWAnimatedSprite = class(TObject) public
  FPad: array[0..$9B] of Byte; FA0: TL; FA4: TML;
  procedure SetMaterialLibrary(const Value: TML);
end;
implementation
function TL.dep_004C49A8(I: Integer): TIt; begin Result := nil; end;
procedure TML.dep_00890844(O: TObject); begin end;
procedure TML.dep_0042E490(O: TObject); begin end;
procedure TOSWAnimatedSprite.SetMaterialLibrary(const Value: TML);
var I: Integer;
begin
  if FA4 <> Value then begin
    if FA4 <> nil then FA4.dep_00890844(Self);
    FA4 := Value;
    if FA4 <> nil then FA4.dep_0042E490(Self);
    for I := 0 to FA0.FC - 1 do begin
      FA0.dep_004C49A8(I).F2C := -1;
      FA0.dep_004C49A8(I).F30 := 0;
    end;
  end;
end;
end.

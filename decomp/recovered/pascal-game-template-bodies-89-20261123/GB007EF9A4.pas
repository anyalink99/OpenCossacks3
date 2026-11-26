//@TOSWAnimatedSprite.GetAnimationIndMaterial
unit GB007EF9A4;
interface
type
TM = class(TObject)
  function dep_007ED740: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
  function dep_004C49A8(I: Integer): TM;
end;
TOSWAnimatedSprite = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: TL;
  FA4: Integer;
  FA8: Integer;
  function GetAnimationIndMaterial: Integer;
end;
implementation
function TM.dep_007ED740: Integer; begin Result := 0; end;
function TL.dep_004C49A8(I: Integer): TM; begin Result := nil; end;
function TOSWAnimatedSprite.GetAnimationIndMaterial: Integer;
var I: Integer;
begin
  I := FA8;
  if (I <> -1) and (I < FA0.FC) then
    Result := FA0.dep_004C49A8(I).dep_007ED740
  else
    Result := -1;
end;
end.

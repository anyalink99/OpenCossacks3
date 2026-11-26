//@TOSWCamera.SetSceneScaleX
unit GB004CE9F4;
interface
type
TOSWCamera = class(TObject)
  Pad: array[0..$CC-5] of Byte;
  FCC: Single;
  procedure SetSceneScaleX(Value: Single);
end;
implementation
procedure TOSWCamera.SetSceneScaleX(Value: Single);
begin
  if Value = 0 then Value := 1;
  if FCC <> Value then FCC := Value;
end;
end.

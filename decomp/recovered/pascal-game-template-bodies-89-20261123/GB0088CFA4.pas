//@TOSWBaseSpritePFXManager.SetShareMaterialLibrary
unit GB0088CFA4;
interface
type
TOSWBaseSpritePFXManager = class(TObject)
  Pad: array[0..$F4-5] of Byte;
  FF4: Pointer;
  FF8: Pointer;
  procedure dep_0088CFCC(P: Pointer);
  procedure SetShareMaterialLibrary(Value: Pointer);
end;
implementation
procedure TOSWBaseSpritePFXManager.dep_0088CFCC(P: Pointer); begin end;
procedure TOSWBaseSpritePFXManager.SetShareMaterialLibrary(Value: Pointer);
begin
  if FF4 <> Value then begin
    FF4 := nil;
    if Value <> FF4 then FF4 := Value;
    dep_0088CFCC(FF8);
  end;
end;
end.

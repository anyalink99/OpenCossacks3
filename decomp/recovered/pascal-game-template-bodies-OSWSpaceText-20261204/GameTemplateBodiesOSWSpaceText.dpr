library GameTemplateBodiesOSWSpaceText;
uses
  OSWSpaceText;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @OSWSpaceText.TFontManager.Destroy;
end.

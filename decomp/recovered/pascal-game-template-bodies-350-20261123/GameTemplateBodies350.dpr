library GameTemplateBodies350;
uses
  GB00420784_IXC;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00420784_IXC.TCustomVariantType.ClassName;
  Keep[1] := Pointer(GB00420784_IXC.TCustomVariantType);
end.

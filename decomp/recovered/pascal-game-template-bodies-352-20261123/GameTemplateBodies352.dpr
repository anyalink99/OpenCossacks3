library GameTemplateBodies352;
uses
  GB00416C38_FC,
  GB004D30A4_JPG;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00416C38_FC.StrIComp_IA32;
  Keep[1] := @GB004D30A4_JPG.EmitMessage;
end.

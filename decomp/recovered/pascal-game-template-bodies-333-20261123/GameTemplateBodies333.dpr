library GameTemplateBodies333;
uses
  GB004053F8_V1,
  GB0040C6F8_W8A;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB004053F8_V1.EndThread;
  Keep[1] := @GB0040C6F8_W8A.CvtIntW;
end.

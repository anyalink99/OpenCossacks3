library GameTemplateBodies274;
uses
  GB00571128_G2,
  GB008C5618_G3;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00571128_G2.TOSWSMOpenAL.Create;
  Keep[1] := @GB008C5618_G3.TAIXEditor.Create;
end.

library GameTemplateBodies282;
uses
  GB00404F58_U71,
  GB00404F78_U71,
  GB0040537C_U71,
  GB00407D4C_R2;
var Keep: array[0..3] of Pointer;
begin
  Keep[0] := @GB00404F58_U71.SetExceptionHandler;
  Keep[1] := @GB00404F78_U71.UnsetExceptionHandler;
  Keep[2] := @GB0040537C_U71.ThreadWrapper;
  Keep[3] := @GB00407D4C_R2._GetTls;
end.

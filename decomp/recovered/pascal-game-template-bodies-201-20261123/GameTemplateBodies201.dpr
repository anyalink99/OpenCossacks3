library GameTemplateBodies201;
uses
  GB00411154,
  GB004211F4,
  GB004210EC,
  GB00421130,
  GB00420E40,
  GB00421234;
var Keep: array[0..5] of Pointer;
begin
  Keep[0] := @GB00411154.RaiseAssertException;
  Keep[1] := @GB004211F4.GetLongStrProp;
  Keep[2] := @GB004210EC.GetShortStrProp;
  Keep[3] := @GB00421130.SetShortStrProp;
  Keep[4] := @GB00420E40.GetEnumNameValue;
  Keep[5] := @GB00421234.SetLongStrProp;
end.

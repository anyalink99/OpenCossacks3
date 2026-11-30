library GameTemplateBodies252;
uses
  GB00405264_V1,
  GB00405BA8_V1,
  GB00406FD8_V1,
  GB0040C928_V1,
  GB004126B8_V1;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB00405264_V1._Halt0;
  Keep[1] := @GB00405BA8_V1._WStrLAsg;
  Keep[2] := @GB00406FD8_V1.LoadResourceModule;
  Keep[3] := @GB0040C928_V1.IntToStr;
  Keep[4] := @GB004126B8_V1.InterlockedExchange;
end.

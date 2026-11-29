library GameTemplateBodies217;
uses
  GB007F0244n,
  GW0088EF90,
  GB0086EDB8n,
  NCN1,
  GB00521DA8U;
var Keep: array[0..4] of Pointer;
begin
  Keep[0] := @GB007F0244n.TS.sub_007F0244;
  Keep[1] := @GW0088EF90.TOSWStateCache.SetGLState;
  Keep[2] := @GB0086EDB8n.TX.sub_0086EDB8;
  Keep[3] := @NCN1.TOSWCoordinates.Rotate;
  Keep[4] := @GB00521DA8U.TX64_Token.Assign;
end.

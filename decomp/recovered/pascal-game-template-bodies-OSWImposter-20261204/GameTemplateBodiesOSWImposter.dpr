library GameTemplateBodiesOSWImposter;
uses
  OSWImposter;
type
  TCoronasKeep = class(TOSWStaticImposterBuilderCoronas);
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @TCoronasKeep.PrepareCoronaTangentLookup;
end.

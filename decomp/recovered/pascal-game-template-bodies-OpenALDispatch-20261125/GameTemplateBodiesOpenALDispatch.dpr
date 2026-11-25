library GameTemplateBodiesOpenALDispatch;
uses OpenALDispatch;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @OpenALDispatch.ResolveExport;
  Keep[1] := @OpenALDispatch.LoadOpenAL;
end.

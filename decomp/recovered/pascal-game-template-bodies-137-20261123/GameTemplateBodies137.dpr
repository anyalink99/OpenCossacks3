library GameTemplateBodies137;
uses
  GB00706270,
  GB0040752C;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @GB00706270.TX.sub_00706270;
  Keep[1] := @GB0040752C.NotifyModuleUnload;
end.

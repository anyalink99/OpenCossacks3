library DsDebugBridgesProbe;
uses DsDebugBridges,DsLocations;
var B:TBlockView;F:Pointer;L,C:Integer;
procedure Keep;
begin DebugPoint(B,F,L,C);DebugEnter(B,F);DebugLeave(B,F);end;
exports Keep;
begin end.

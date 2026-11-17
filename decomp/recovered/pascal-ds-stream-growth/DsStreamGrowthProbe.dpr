library DsStreamGrowthProbe;
uses DsStreamGrowth, DsGrowthLayout;
var Stream:TStreamGrowthView; Size:Integer; C:TClass;
procedure Keep;
begin Stream.Grow(Size); C:=TStreamGrowthView; end;
exports Keep, OffsetBuffer, OffsetBufferSize, OffsetPosition;
begin end.

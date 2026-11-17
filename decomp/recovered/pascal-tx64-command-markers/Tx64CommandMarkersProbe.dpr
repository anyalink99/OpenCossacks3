library Tx64CommandMarkersProbe;
uses Tx64CommandMarkers, DsLocations, MarkerLayout;
var Stream:TMarkerStreamView; Symbol:TScriptSymbolView; Entry:TEntryStateView; Flag:Boolean; C:TClass; Size:Integer;
procedure Keep;
begin Flag:=Entry.ClaimEntry; Flag:=Stream.EmitProgram(Symbol); C:=TMarkerStreamView; C:=TEntryStateView;
 Size:=OffsetEntryState+SizeEntryState+SizeCommand+OffsetCommandKind+OffsetCommandSymbol; end;
exports Keep;
begin end.

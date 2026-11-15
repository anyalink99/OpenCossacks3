unit BrushEntries98;
interface
uses TerrainHeightDispatch98,ScriptMapNative81;
type TBrushEntries98=class(TTerrainHeightDispatch98)
 public Entries0,Entries1,Entries2:TMapApiListView;
 procedure Remove0(Index:Integer);
 procedure Remove1(Index:Integer);
 procedure Remove2(Index:Integer);
end;
implementation
procedure TBrushEntries98.Remove0(Index:Integer);
begin if(Index>=0)and(Index<Entries0.Count)then begin Entries0.Item(Index).Free;Entries0.Delete(Index);end;end;
procedure TBrushEntries98.Remove1(Index:Integer);
begin if(Index>=0)and(Index<Entries1.Count)then begin Entries1.Item(Index).Free;Entries1.Delete(Index);end;end;
procedure TBrushEntries98.Remove2(Index:Integer);
begin if(Index>=0)and(Index<Entries2.Count)then begin Entries2.Item(Index).Free;Entries2.Delete(Index);end;end;
end.

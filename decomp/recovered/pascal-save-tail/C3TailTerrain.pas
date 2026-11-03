unit C3TailTerrain;
interface
uses Classes,C3SaveTail,C3TerrainArchive;
type TDataTail=class(TTerrainData) procedure SaveTail(Stream:TStreamArg);end;
implementation
procedure TDataTail.SaveTail(Stream:TStreamArg);
var X,Y:Integer;C:C3TerrainArchive.PCell;H:PInteger;T:C3TerrainArchive.PTile;
begin
 Stream.Value.Write(Width,4);Stream.Value.Write(Height,4);
 for X:=0 to Width do for Y:=0 to Height do begin H:=@Heights^[X]^[Y];Stream.Value.Write(H^,4);end;
 for X:=0 to Width-1 do for Y:=0 to Height-1 do begin
  T:=@Tiles^[X]^[Y];Stream.Value.Write(T^,24);C:=@Cells^[X]^[Y];C.Dirty:=False;Stream.Value.Write(C^,13);
 end;
end;
end.

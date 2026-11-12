unit MapRuntime91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TMapTile91=packed record Indices:array[0..1,0..1]of Byte;Reserved004:array[0..19]of Byte;end;
 TMapTileStorage91=class(TObject)
  Columns,Rows:Integer;
  function ReadTile(X,Y:Integer):TMapTile91;
  procedure WriteTile(X,Y:Integer;Value:TMapTile91);
 end;
 TMapTiles91=class(TObject)function Count:Integer;end;
 TMapTileLibrary91=class(TObject)function Tiles:TMapTiles91;end;
 TMapSurface91=class(TObject)Gap004:array[0..195]of Byte;Storage:TMapTileStorage91;end;
 PMapTile91=^TMapTile91;
 TMapRoot91=class(TObject)
  Grid:TObject;Gap008:array[0..15]of Byte;TileLibrary:TMapTileLibrary91;
  function Surface:TMapSurface91;
 end;
 TMapWorldRuntime91=class(TObject)Gap004:array[0..87]of Byte;Map:TMapRoot91;end;
function MapReplaceTiles(OldIndex,NewIndex:Integer;Swap:Boolean):Integer;stdcall;
implementation
function TMapTileStorage91.ReadTile(X,Y:Integer):TMapTile91;begin raise Exception.Create('Native24-byte tile read');end;
procedure TMapTileStorage91.WriteTile(X,Y:Integer;Value:TMapTile91);begin raise Exception.Create('Native24-byte tile update');end;
function TMapTiles91.Count:Integer;begin raise Exception.Create('Native tile catalog count');end;
function TMapTileLibrary91.Tiles:TMapTiles91;begin raise Exception.Create('Native tile catalog');end;
function TMapRoot91.Surface:TMapSurface91;begin raise Exception.Create('Native map surface');end;
function MapReplaceTiles(OldIndex,NewIndex:Integer;Swap:Boolean):Integer;stdcall;
var X,Y,I,J:Integer;Tile:TMapTile91;
begin
 if(OldIndex>=0)and(OldIndex<TMapWorldRuntime91(Context.World).Map.TileLibrary.Tiles.Count)and
   (NewIndex>=0)and(NewIndex<TMapWorldRuntime91(Context.World).Map.TileLibrary.Tiles.Count)then
  for X:=0 to TMapWorldRuntime91(Context.World).Map.Surface.Storage.Columns-1 do
   for Y:=0 to TMapWorldRuntime91(Context.World).Map.Surface.Storage.Rows-1 do begin
    Tile:=TMapWorldRuntime91(Context.World).Map.Surface.Storage.ReadTile(X,Y);
    for I:=0 to 1 do for J:=0 to 1 do
     if Tile.Indices[I,J]=OldIndex then Tile.Indices[I,J]:=NewIndex
     else if Swap and(Tile.Indices[I,J]=NewIndex)then Tile.Indices[I,J]:=OldIndex;
    TMapWorldRuntime91(Context.World).Map.Surface.Storage.WriteTile(X,Y,Tile);
   end;
end;
end.

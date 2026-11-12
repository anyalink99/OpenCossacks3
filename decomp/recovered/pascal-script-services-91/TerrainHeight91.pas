unit TerrainHeight91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,TerrainMask91,LaunchPhysics91;
type
 THeightGrid91=class(TTerrainCells91)function HeightAt(X,Y:Integer):Single;end;
 TTerrainHeight91=class(TObject)
  Gap004:array[0..155]of Byte;Terrain:THeightGrid91;
  function Occupied(X,Y:Integer):Boolean;
  function SampleHeight(X,Z:Single):Single;
 end;
function FloorHeight91(Value:Single):Integer;
function MinHeightIndex91(A,B:Integer):Integer;
function MinCellHeight91(const Cell:TTerrainTile91):ShortInt;
implementation
function THeightGrid91.HeightAt(X,Y:Integer):Single;begin raise Exception.Create('Native grid height');end;
function TTerrainHeight91.Occupied(X,Y:Integer):Boolean;begin raise Exception.Create('Installed terrain occupancy');end;
function FloorHeight91(Value:Single):Integer;begin raise Exception.Create('Native scalar floor');end;
function MinHeightIndex91(A,B:Integer):Integer;begin raise Exception.Create('Native signed minimum');end;
function MinCellHeight91(const Cell:TTerrainTile91):ShortInt;begin raise Exception.Create('Native four-height signed minimum');end;
function TTerrainHeight91.SampleHeight(X,Z:Single):Single;
var Col,Row,ClampX,ClampY,FloorX,FloorY,MaskX,MaskY:Integer;Grid:THeightGrid91;
begin
 Grid:=Terrain;FloorX:=FloorHeight91(X);FloorY:=FloorHeight91(-Z);
 Col:=Grid.Width div 2+FloorX;Row:=Grid.Height div 2+FloorY;
 ClampX:=MinHeightIndex91(Col,Grid.Width-1);ClampY:=MinHeightIndex91(Row,Grid.Height-1);
 if X-FloorX<0.5 then MaskX:=ClampX*2 else MaskX:=ClampX*2+1;
 if -Z-FloorY<0.5 then MaskY:=ClampY*2 else MaskY:=ClampY*2+1;
 if -Z-FloorY<TerrainThreshold then FloorY:=-FloorY else FloorY:=-FloorY-1;
 if Occupied(MaskX,MaskY)then
  Result:=Grid.HeightAt(Col,Grid.Height div 2+FloorY)+MinCellHeight91(Terrain.Cell(ClampX,ClampY))+0.5
 else
  Result:=Grid.HeightAt(Col,Grid.Height div 2+FloorY)+Grid.Cell(ClampX,ClampY).Heights[0,0];
end;
end.

unit C3TerrainState;
interface
uses Classes,SysUtils,C3TerrainTypes;
type
 TTerrainData=class;TTerrainArchive=class;
 THeightGrid=class Width,Height:Integer;procedure SetHeight(Value:Single;X,Y:Integer);end;

 TTerrainPosition=class procedure SetX(V:Single);procedure SetY(V:Single);procedure SetZ(V:Single);procedure SetXYZ(X,Y,Z:Single);end;
 TTerrainView=class
  Gap004:array[0..$3F]of Byte;Position:TTerrainPosition;Gap048:array[0..$6F]of Byte;ScaleA,ScaleB:TTerrainPosition;
 end;
 TDirtyFlag=(dfUpdate);TDirtyFlags=set of TDirtyFlag;
 TTerrainRender=class
  Gap004:array[0..$A3]of Byte;Layers:array[0..7]of THeightGrid;Views:array[0..7]of TTerrainView;DirtyFlags:array[0..7]of TDirtyFlags;FlagF0:Boolean;Gap0F1:array[0..$22]of Byte;Archive:TTerrainArchive;Size,Dimension:Single;
  procedure RebuildMesh;procedure Update;
 end;
 TTerrainArchive=class
  Gap004:array[0..$C3]of Byte;Data:TTerrainData;Material,Base:Pointer;Width,Height:Integer;
 end;
 TTerrainData=class
  Width,Height,BlockSize,Unknown10:Integer;Tiles:TTiles;Heights:THeights;Blocks:TBlocks;Cells:TCells;
  Gap024:array[0..7]of Byte;Ready:Boolean;Pad02D:array[0..2]of Byte;ExtraA:TExtraA;ExtraB:TExtraB;Gap038:array[0..19]of Byte;Dirty:Boolean;
  function HeightAt(X,Y:Integer):Single;
  procedure Reset;procedure Initialize;procedure UpdateArea(X,Y:Integer);
  function Cell(X,Y:Integer):TCell;procedure SetCell(X,Y:Integer;Value:TCell);
  procedure Load(Stream:TStream;Legacy:Boolean);
 end;
procedure JoinHorizontal(A,B:THeightGrid);procedure JoinVertical(A,B:THeightGrid);
type TGeometryHook=procedure(Target:TTerrainPosition;Axis:Integer;X,Y,Z:Single);
var FixtureMode:Boolean;FixtureCalls,FixtureUpdates:Integer;FixtureGeometry:TGeometryHook;DefaultCell:PCell;DefaultTile:PTile;
function TilesInfo:Pointer;function CellsInfo:Pointer;function HeightsInfo:Pointer;
function BlocksInfo:Pointer;function ExtraAInfo:Pointer;function ExtraBInfo:Pointer;
implementation
procedure Model;begin if not FixtureMode then raise Exception.Create('Terrain fixtures disabled');Inc(FixtureCalls);end;
procedure Boundary;begin raise Exception.Create('Retained native terrain boundary');end;
procedure JoinHorizontal(A,B:THeightGrid);begin Boundary;end;
procedure JoinVertical(A,B:THeightGrid);begin Boundary;end;
procedure THeightGrid.SetHeight(Value:Single;X,Y:Integer);begin Boundary;end;
function TTerrainData.HeightAt(X,Y:Integer):Single;begin Boundary;Result:=0;end;
procedure TTerrainRender.RebuildMesh;begin Boundary;end;
procedure TTerrainPosition.SetX(V:Single);begin Model;FixtureGeometry(Self,0,V,0,0);end;
procedure TTerrainPosition.SetY(V:Single);begin Model;FixtureGeometry(Self,1,V,0,0);end;
procedure TTerrainPosition.SetZ(V:Single);begin Model;FixtureGeometry(Self,2,V,0,0);end;
procedure TTerrainPosition.SetXYZ(X,Y,Z:Single);begin Model;FixtureGeometry(Self,3,X,Y,Z);end;
procedure TTerrainRender.Update;
begin
 if Archive<>nil then begin
  Views[0].ScaleA.SetX(((-Size) / 2));
  Views[0].ScaleA.SetY(((Size / 2) + 0.5));
  Views[0].ScaleA.SetZ(Dimension);
  Views[0].ScaleB.SetX(((-Size) / 2));
  Views[0].ScaleB.SetY(((Size / 2) + 0.5));
  Views[0].ScaleB.SetZ(Dimension);
  Views[0].Position.SetXYZ((-((Archive.Width / 2) + (Size / 2))),0,(-((Archive.Height / 2) + (Size / 2))));
  Views[2].ScaleA.SetX(((-Size) / 2));
  Views[2].ScaleA.SetY(((Size / 2) + 0.5));
  Views[2].ScaleA.SetZ(Dimension);
  Views[2].ScaleB.SetX(((-Size) / 2));
  Views[2].ScaleB.SetY(((Size / 2) + 0.5));
  Views[2].ScaleB.SetZ(Dimension);
  Views[2].Position.SetXYZ(((Archive.Width / 2) + (Size / 2)),0,(-((Archive.Height / 2) + (Size / 2))));
  Views[5].ScaleA.SetX(((-Size) / 2));
  Views[5].ScaleA.SetY(((Size / 2) + 0.5));
  Views[5].ScaleA.SetZ(Dimension);
  Views[5].ScaleB.SetX(((-Size) / 2));
  Views[5].ScaleB.SetY(((Size / 2) + 0.5));
  Views[5].ScaleB.SetZ(Dimension);
  Views[5].Position.SetXYZ((-((Archive.Width / 2) + (Size / 2))),0,((Archive.Height / 2) + (Size / 2)));
  Views[7].ScaleA.SetX(((-Size) / 2));
  Views[7].ScaleA.SetY(((Size / 2) + 0.5));
  Views[7].ScaleA.SetZ(Dimension);
  Views[7].ScaleB.SetX(((-Size) / 2));
  Views[7].ScaleB.SetY(((Size / 2) + 0.5));
  Views[7].ScaleB.SetZ(Dimension);
  Views[7].Position.SetXYZ(((Archive.Width / 2) + (Size / 2)),0,((Archive.Height / 2) + (Size / 2)));
  Views[1].ScaleA.SetX(((-Archive.Width) / 2));
  Views[1].ScaleA.SetY(((Archive.Width / 2) + 0.5));
  Views[1].ScaleA.SetZ(Dimension);
  Views[1].ScaleB.SetX(((-Size) / 2));
  Views[1].ScaleB.SetY((((Size / 2) + 0.5) - Dimension));
  Views[1].ScaleB.SetZ(Dimension);
  Views[1].Position.SetXYZ(0,0,(-((Archive.Height / 2) + (Size / 2))));
  Views[6].ScaleA.SetX(((-Archive.Width) / 2));
  Views[6].ScaleA.SetY(((Archive.Width / 2) + 0.5));
  Views[6].ScaleA.SetZ(Dimension);
  Views[6].ScaleB.SetX((((-Size) / 2) + Dimension));
  Views[6].ScaleB.SetY(((Size / 2) + 0.5));
  Views[6].ScaleB.SetZ(Dimension);
  Views[6].Position.SetXYZ(0,0,((Archive.Height / 2) + (Size / 2)));
  Views[3].ScaleA.SetX((((-Size) / 2) + Dimension));
  Views[3].ScaleA.SetY(((Size / 2) + 0.5));
  Views[3].ScaleA.SetZ(Dimension);
  Views[3].ScaleB.SetX(((-Archive.Height) / 2));
  Views[3].ScaleB.SetY(((Archive.Height / 2) + 0.5));
  Views[3].ScaleB.SetZ(Dimension);
  Views[3].Position.SetXYZ((-((Archive.Width / 2) + (Size / 2))),0,0);
  Views[4].ScaleA.SetX(((-Size) / 2));
  Views[4].ScaleA.SetY((((Size / 2) + 0.5) - Dimension));
  Views[4].ScaleA.SetZ(Dimension);
  Views[4].ScaleB.SetX(((-Archive.Height) / 2));
  Views[4].ScaleB.SetY(((Archive.Height / 2) + 0.5));
  Views[4].ScaleB.SetZ(Dimension);
  Views[4].Position.SetXYZ(((Archive.Width / 2) + (Size / 2)),0,0);
  if not(dfUpdate in DirtyFlags[0])then Include(DirtyFlags[0],dfUpdate);
  if not(dfUpdate in DirtyFlags[1])then Include(DirtyFlags[1],dfUpdate);
  if not(dfUpdate in DirtyFlags[2])then Include(DirtyFlags[2],dfUpdate);
  if not(dfUpdate in DirtyFlags[3])then Include(DirtyFlags[3],dfUpdate);
  if not(dfUpdate in DirtyFlags[4])then Include(DirtyFlags[4],dfUpdate);
  if not(dfUpdate in DirtyFlags[5])then Include(DirtyFlags[5],dfUpdate);
  if not(dfUpdate in DirtyFlags[6])then Include(DirtyFlags[6],dfUpdate);
  if not(dfUpdate in DirtyFlags[7])then Include(DirtyFlags[7],dfUpdate);
  FlagF0:=False;
 end;
end;
procedure TTerrainData.Reset;begin Model;Tiles:=nil;Cells:=nil;Heights:=nil;Blocks:=nil;ExtraA:=nil;ExtraB:=nil;end;
procedure TTerrainData.Initialize;begin Model;end;
procedure TTerrainData.UpdateArea(X,Y:Integer);begin Model;Inc(FixtureUpdates);end;
function TilesInfo:Pointer;begin Result:=TypeInfo(TTiles);end;
function CellsInfo:Pointer;begin Result:=TypeInfo(TCells);end;
function HeightsInfo:Pointer;begin Result:=TypeInfo(THeights);end;
function BlocksInfo:Pointer;begin Result:=TypeInfo(TBlocks);end;
function ExtraAInfo:Pointer;begin Result:=TypeInfo(TExtraA);end;
function ExtraBInfo:Pointer;begin Result:=TypeInfo(TExtraB);end;
function TTerrainData.Cell(X,Y:Integer):TCell;
begin if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then Result:=Cells[X,Y]else Result:=DefaultCell^;end;
procedure TTerrainData.SetCell(X,Y:Integer;Value:TCell);
begin
 if(X>-1)and(X<Width)and(Y>-1)and(Y<Height)then begin
  Cells[X,Y]:=Value;Blocks[X div BlockSize,(Height-Y)div BlockSize].Valid:=False;
  Ready:=False;Dirty:=True;UpdateArea(X,Y);
 end;
end;
procedure TTerrainData.Load(Stream:TStream;Legacy:Boolean);
var X,Y:Integer;TilePtr:PTile;CellPtr:PCell;Old:TLegacyTile;HeightPtr:^Single;
begin
 Reset;Stream.Read(Width,4);Stream.Read(Height,4);
 SetLength(Tiles,Width,Height);SetLength(Cells,Width,Height);
 SetLength(Heights,Width+1,Height+1);SetLength(Blocks,Width div BlockSize+1,Height div BlockSize+1);
 SetLength(ExtraA,Width,Height);SetLength(ExtraB,Width,Height);Initialize;
 for X:=0 to Width do for Y:=0 to Height do begin HeightPtr:=@Heights[X,Y];Stream.Read(HeightPtr^,4);end;
 if Legacy then begin
  for X:=0 to Width-1 do for Y:=0 to Height-1 do begin
   TilePtr:=@Tiles[X,Y];Stream.Read(Old,5);Move(Old,TilePtr^,4);TilePtr.Flag:=Old.Flag;TilePtr.Extra:=DefaultTile.Extra;
   CellPtr:=@Cells[X,Y];Stream.Read(CellPtr^,13);CellPtr.Dirty:=True;
  end;
 end else begin
  for X:=0 to Width-1 do for Y:=0 to Height-1 do begin
   TilePtr:=@Tiles[X,Y];Stream.Read(TilePtr^,24);CellPtr:=@Cells[X,Y];Stream.Read(CellPtr^,13);CellPtr.Dirty:=True;
  end;
 end;
 for X:=0 to Width div BlockSize do for Y:=0 to Height div BlockSize do Blocks[X,Y].Valid:=False;
 Ready:=False;Dirty:=True;
end;
end.

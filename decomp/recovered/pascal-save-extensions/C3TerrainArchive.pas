unit C3TerrainArchive;
interface
uses Classes,SysUtils,C3StateHelpers;
type
 TVec4=record X,Y,Z,W:Single;end;
 TCell=packed record A,B,C:Integer;Dirty:Boolean;end;PCell=^TCell;
 TTile=packed record Data:array[0..5]of Integer;end;PTile=^TTile;
 TBlock=packed record A,B:Integer;Valid:Boolean;Pad:array[0..2]of Byte;end;
 TCellColumn=array[0..$FFFFFF]of TCell;PCellColumn=^TCellColumn;
 TCellGrid=array[0..$FFFF]of PCellColumn;PCellGrid=^TCellGrid;
 TTileColumn=array[0..$FFFFFF]of TTile;PTileColumn=^TTileColumn;
 TTileGrid=array[0..$FFFF]of PTileColumn;PTileGrid=^TTileGrid;
 TIntColumn=array[0..$FFFFFF]of Integer;PIntColumn=^TIntColumn;
 TIntGrid=array[0..$FFFF]of PIntColumn;PIntGrid=^TIntGrid;
 TBlockColumn=array[0..$FFFFFF]of TBlock;PBlockColumn=^TBlockColumn;
 TBlockGrid=array[0..$FFFF]of PBlockColumn;PBlockGrid=^TBlockGrid;
 TTerrainData=class
 Width,Height,BlockSize,Unknown10:Integer;Tiles:PTileGrid;Heights:PIntGrid;Blocks:PBlockGrid;Cells:PCellGrid;
 Gap024:array[0..7]of Byte;Ready:Boolean;Gap02D:array[0..30]of Byte;Dirty:Boolean;
 procedure Resize(X,Y:Integer);procedure SetFlag(Value:Boolean);
 function Cell(X,Y:Integer):TCell;function Tile(X,Y:Integer):TTile;procedure SetCell(X,Y:Integer;Value:TCell);procedure UpdateArea(X,Y:Integer);
 procedure Load(Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream);
 end;
 TTerrainPosition=class
 procedure SetVector(const Value:TVec4);
 end;
 TTerrainMaterial=class(TNotifyView)
 procedure Reload(Value:Pointer);
 end;
 TTerrainLayer=class
 procedure Load(Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream);
 end;
 TTerrainRender=class(TNotifyView)
 Gap0A0:array[0..7]of Byte;Layers:array[0..7]of TTerrainLayer;Gap0C8:array[0..$4F]of Byte;Size:Single;Dimension:Single;Gap120:array[0..$3B]of Byte;HasData:Boolean;
 procedure SetDimensions(A,B:Single);procedure SetFlag(Value:Boolean);
 procedure Reset(Value:Integer);procedure Load(Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream);
 procedure RebuildMesh;procedure Update;
 end;
 TTerrainArchive=class
 Gap004:array[0..$3F]of Byte;Position:TTerrainPosition;Gap048:array[0..$7F]of Byte;
 Data:TTerrainData;Material:TTerrainMaterial;Base:Pointer;Width,Height:Integer;Gap0DC:array[0..11]of Byte;Render:TTerrainRender;
 procedure Reset;procedure Resize(X,Y:Integer);procedure SetBase(Value:Pointer);procedure SetFlag(Value:Boolean);
 procedure Rebuild;procedure UpdateCell(X,Y:Integer);procedure UpdateNormals(X,Y:Integer);
 procedure Load(Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream);
 end;
function VectorMake(X,Y,Z:Single):TVec4;
function MaxInteger(A,B:Integer):Integer;
var DefaultCell:PCell;DefaultTile:PTile;
implementation
procedure Boundary;begin raise Exception.Create('Retained native terrain boundary');end;
function VectorMake(X,Y,Z:Single):TVec4;begin Boundary;FillChar(Result,SizeOf(Result),0);end;
function MaxInteger(A,B:Integer):Integer;begin Boundary;Result:=0;end;
procedure TTerrainData.Resize(X,Y:Integer);begin Boundary;end;
procedure TTerrainData.SetFlag(Value:Boolean);begin Boundary;end;
function TTerrainData.Cell(X,Y:Integer):TCell;begin Boundary;end;
function TTerrainData.Tile(X,Y:Integer):TTile;begin Boundary;end;
procedure TTerrainData.UpdateArea(X,Y:Integer);begin Boundary;end;
procedure TTerrainData.SetCell(X,Y:Integer;Value:TCell);begin Boundary;end;
procedure TTerrainData.Load(Stream:TStream;Legacy:Boolean);begin Boundary;end;
procedure TTerrainData.Save(Stream:TStream);begin Boundary;end;
procedure TTerrainPosition.SetVector(const Value:TVec4);begin Boundary;end;
procedure TTerrainMaterial.Reload(Value:Pointer);begin Boundary;end;
procedure TTerrainRender.SetDimensions(A,B:Single);begin Boundary;end;
procedure TTerrainRender.SetFlag(Value:Boolean);begin Boundary;end;
procedure TTerrainRender.Reset(Value:Integer);begin Boundary;end;
procedure TTerrainLayer.Load(Stream:TStream;Legacy:Boolean);begin Boundary;end;
procedure TTerrainLayer.Save(Stream:TStream);begin Boundary;end;
procedure TTerrainRender.Load(Stream:TStream;Legacy:Boolean);
begin Stream.Read(Size,4);Stream.Read(Dimension,4);SetDimensions(Size,Dimension);
 Layers[0].Load(Stream,Legacy);Layers[1].Load(Stream,Legacy);Layers[2].Load(Stream,Legacy);Layers[3].Load(Stream,Legacy);
 Layers[4].Load(Stream,Legacy);Layers[5].Load(Stream,Legacy);Layers[6].Load(Stream,Legacy);Layers[7].Load(Stream,Legacy);
 HasData:=True;SetVisible(True);end;
procedure TTerrainRender.Save(Stream:TStream);
begin Stream.Write(Size,4);Stream.Write(Dimension,4);
 Layers[0].Save(Stream);Layers[1].Save(Stream);Layers[2].Save(Stream);Layers[3].Save(Stream);
 Layers[4].Save(Stream);Layers[5].Save(Stream);Layers[6].Save(Stream);Layers[7].Save(Stream);
end;
procedure TTerrainRender.RebuildMesh;begin Boundary;end;
procedure TTerrainRender.Update;begin Boundary;end;
procedure TTerrainArchive.UpdateCell(X,Y:Integer);begin Boundary;end;
procedure TTerrainArchive.UpdateNormals(X,Y:Integer);begin Boundary;end;
procedure TTerrainArchive.Reset;
begin Position.SetVector(VectorMake(0,0,0));Resize(0,0);SetBase(nil);SetFlag(False);end;
procedure TTerrainArchive.Resize(X,Y:Integer);
begin Width:=X;Height:=Y;Data.Resize(X,Y);Render.SetDimensions(MaxInteger(Width,Height),Render.Dimension);end;
procedure TTerrainArchive.SetBase(Value:Pointer);
begin if Value<>nil then begin Base:=Value;Material.Reload(Value);end;end;
procedure TTerrainArchive.SetFlag(Value:Boolean);
begin if(Data<>nil)and(Material<>nil)then begin Data.SetFlag(Value);Render.SetFlag(Value);Material.Refresh;end;end;
procedure TTerrainArchive.Rebuild;
var X,Y:Integer;Value:TCell;
begin
 for X:=0 to Width-1 do for Y:=0 to Height-1 do begin Value:=Data.Cell(X,Y);Value.Dirty:=True;Data.SetCell(X,Y,Value);end;
 for X:=0 to Width-1 do for Y:=0 to Height-1 do begin UpdateCell(X,Y);UpdateNormals(X,Y);end;
 Render.RebuildMesh;Render.Update;
end;
procedure TTerrainArchive.Load(Stream:TStream;Legacy:Boolean);
var Version:Integer;
begin if Data<>nil then begin Stream.Read(Version,4);Data.Load(Stream,Legacy);Width:=Data.Width;Height:=Data.Height;
 if Version>0 then Render.Load(Stream,Legacy)else Render.Reset(0);Rebuild;end;end;
procedure TTerrainArchive.Save(Stream:TStream);
var Version:Integer;
begin if Data<>nil then begin Version:=Integer(Render.HasData);Stream.Write(Version,4);Data.Save(Stream);if Version>0 then Render.Save(Stream);end;end;
end.

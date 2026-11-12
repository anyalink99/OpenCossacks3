unit SpatialQuery91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TSpatialVector91=array[0..2]of Single;
 PSpatialVector91=^TSpatialVector91;
 TSpatialRect91=record Left,Top,Right,Bottom:Single end;
 TSpatialBox91=record Min,Max:TSpatialVector91 end;
 TSpatialOwner91=class(TObject)
  Gap004:array[0..95]of Byte;Visible:Boolean;
  function Position:PSpatialVector91;
 end;
 TSpatialChild91=class(TObject)
  Gap004:array[0..7]of Byte;Owner:TSpatialOwner91;
  function Bounds:TSpatialBox91;
 end;
 TSpatialList91=class(TObject)
  Reserved:Integer;Items:Pointer;Count:Integer;
  procedure SetCount(Value:Integer);
  function Item(Index:Integer):TSpatialChild91;
  function IndexOf(Value:TSpatialOwner91):Integer;
  function Add(Value:TSpatialOwner91):Integer;
 end;
 TSpatialSector91=class(TObject)
  function Cube:TSpatialRect91;
  procedure CollectDecals(List:TSpatialList91);
  procedure CollectObjects(List:TSpatialList91;Option:Boolean;Include:Boolean;Player:Pointer);
 end;
 TSpatialCells91=array of array of TSpatialSector91;
 TSpatialQuery91=class(TObject)
  Gap004:array[0..183]of Byte;Cells:TSpatialCells91;
  Gap0C0:array[0..140]of Byte;AxisX,AxisY:Byte;
  Gap14F:array[0..136]of Byte;Scratch:TSpatialList91;
  function CellX(Value:Single):Integer;
  function CellY(Value:Single):Integer;
  procedure QueryDecals(List:TSpatialList91;X,Y,Radius:Single);
  procedure QueryObjects(List:TSpatialList91;Option:Boolean;X,Y,Radius:Single;Include:Boolean;Player:Pointer);
 end;
procedure CopySpatial91(var Dest:TSpatialVector91;const Source:TSpatialVector91);
procedure TranslateSpatial91(var Box:TSpatialBox91;const Delta:TSpatialVector91);
function MinSpatial91(A,B:Single):Single;
function MaxSpatial91(A,B:Single):Single;
function CircleRectSpatial91(const Rect:TSpatialRect91;X,Y,Radius:Single):Boolean;
implementation
function TSpatialOwner91.Position:PSpatialVector91;begin raise Exception.Create('Native position boundary');end;
function TSpatialChild91.Bounds:TSpatialBox91;begin raise Exception.Create('Native bounds boundary');end;
procedure TSpatialList91.SetCount(Value:Integer);begin raise Exception.Create('Native list resize boundary');end;
function TSpatialList91.Item(Index:Integer):TSpatialChild91;begin raise Exception.Create('Native list item boundary');end;
function TSpatialList91.IndexOf(Value:TSpatialOwner91):Integer;begin raise Exception.Create('Native list search boundary');end;
function TSpatialList91.Add(Value:TSpatialOwner91):Integer;begin raise Exception.Create('Native list insert boundary');end;
function TSpatialSector91.Cube:TSpatialRect91;begin raise Exception.Create('Native sector rectangle boundary');end;
procedure TSpatialSector91.CollectDecals(List:TSpatialList91);begin raise Exception.Create('Native decal collection boundary');end;
procedure TSpatialSector91.CollectObjects(List:TSpatialList91;Option:Boolean;Include:Boolean;Player:Pointer);begin raise Exception.Create('Native object collection boundary');end;
function TSpatialQuery91.CellX(Value:Single):Integer;begin raise Exception.Create('Native cell X boundary');end;
function TSpatialQuery91.CellY(Value:Single):Integer;begin raise Exception.Create('Native cell Y boundary');end;
procedure CopySpatial91(var Dest:TSpatialVector91;const Source:TSpatialVector91);begin raise Exception.Create('Native vector copy boundary');end;
procedure TranslateSpatial91(var Box:TSpatialBox91;const Delta:TSpatialVector91);begin raise Exception.Create('Native box translation boundary');end;
function MinSpatial91(A,B:Single):Single;begin raise Exception.Create('Native minimum boundary');end;
function MaxSpatial91(A,B:Single):Single;begin raise Exception.Create('Native maximum boundary');end;
function CircleRectSpatial91(const Rect:TSpatialRect91;X,Y,Radius:Single):Boolean;begin raise Exception.Create('Native circle rectangle boundary');end;
procedure TSpatialQuery91.QueryDecals(List:TSpatialList91;X,Y,Radius:Single);
var I:Integer;Swap:Single;J:Integer;MinX,MaxX,MinY,MaxY:Single;ColMin,RowMin,ColMax:Integer;
 Box:TSpatialBox91;QueryRect,CubeRect:TSpatialRect91;Translation:TSpatialVector91;FoundRect:TSpatialRect91;
begin
 MinX:=X-Radius;MaxX:=X+Radius;MinY:=Y-Radius;MaxY:=Y+Radius;
 if List<>nil then begin
  Scratch.SetCount(0);
  QueryRect.Left:=MinX;QueryRect.Top:=MinY;QueryRect.Right:=MaxX;QueryRect.Bottom:=MaxY;
  ColMin:=CellX(QueryRect.Left);RowMin:=CellY(QueryRect.Top);ColMax:=CellX(QueryRect.Right);
  for J:=RowMin to CellY(QueryRect.Bottom)do
   for I:=ColMin to ColMax do begin
    CubeRect:=Cells[I][J].Cube;
    Cells[I][J].CollectDecals(Scratch);
   end;
  for I:=Scratch.Count-1 downto 0 do
   if Scratch.Item(I).Owner.Visible then begin
    CopySpatial91(Translation,Scratch.Item(I).Owner.Position^);
    Box:=Scratch.Item(I).Bounds;
    Swap:=Box.Min[1];Box.Min[1]:=Box.Min[2];Box.Min[2]:=Swap;
    Swap:=Box.Max[1];Box.Max[1]:=Box.Max[2];Box.Max[2]:=Swap;
    TranslateSpatial91(Box,Translation);
    FoundRect.Left:=MinSpatial91(Box.Min[AxisX],Box.Max[AxisX]);
    FoundRect.Top:=MinSpatial91(Box.Min[AxisY],Box.Max[AxisY]);
    FoundRect.Right:=MaxSpatial91(Box.Max[AxisX],Box.Min[AxisX]);
    FoundRect.Bottom:=MaxSpatial91(Box.Max[AxisY],Box.Min[AxisY]);
    if CircleRectSpatial91(FoundRect,X,Y,Radius)and(List.IndexOf(Scratch.Item(I).Owner)=-1)then List.Add(Scratch.Item(I).Owner);
   end;
 end;
end;
procedure TSpatialQuery91.QueryObjects(List:TSpatialList91;Option:Boolean;X,Y,Radius:Single;Include:Boolean;Player:Pointer);
var I:Integer;Swap:Single;J:Integer;MinX,MaxX,MinY,MaxY:Single;ColMin,RowMin,ColMax:Integer;
 Box:TSpatialBox91;QueryRect,CubeRect:TSpatialRect91;Translation:TSpatialVector91;FoundRect:TSpatialRect91;
begin
 MinX:=X-Radius;MaxX:=X+Radius;MinY:=Y-Radius;MaxY:=Y+Radius;
 if List<>nil then begin
  Scratch.SetCount(0);
  QueryRect.Left:=MinX;QueryRect.Top:=MinY;QueryRect.Right:=MaxX;QueryRect.Bottom:=MaxY;
  ColMin:=CellX(QueryRect.Left);RowMin:=CellY(QueryRect.Top);ColMax:=CellX(QueryRect.Right);
  for J:=RowMin to CellY(QueryRect.Bottom)do
   for I:=ColMin to ColMax do begin
    CubeRect:=Cells[I][J].Cube;
    Cells[I][J].CollectObjects(Scratch,Option,Include,Player);
   end;
  for I:=Scratch.Count-1 downto 0 do
   if Scratch.Item(I).Owner.Visible then begin
    CopySpatial91(Translation,Scratch.Item(I).Owner.Position^);
    Box:=Scratch.Item(I).Bounds;
    Swap:=Box.Min[1];Box.Min[1]:=Box.Min[2];Box.Min[2]:=Swap;
    Swap:=Box.Max[1];Box.Max[1]:=Box.Max[2];Box.Max[2]:=Swap;
    TranslateSpatial91(Box,Translation);
    FoundRect.Left:=MinSpatial91(Box.Min[AxisX],Box.Max[AxisX]);
    FoundRect.Top:=MinSpatial91(Box.Min[AxisY],Box.Max[AxisY]);
    FoundRect.Right:=MaxSpatial91(Box.Max[AxisX],Box.Min[AxisX]);
    FoundRect.Bottom:=MaxSpatial91(Box.Max[AxisY],Box.Min[AxisY]);
    if CircleRectSpatial91(FoundRect,X,Y,Radius)and(List.IndexOf(Scratch.Item(I).Owner)=-1)then List.Add(Scratch.Item(I).Owner);
   end;
 end;
end;
end.

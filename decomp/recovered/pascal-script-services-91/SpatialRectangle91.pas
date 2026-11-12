unit SpatialRectangle91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91,SpatialGrid91;
type
 TExpandedSector91=class(TSpatialSector91)
  function ExpandedRect:TSpatialRect91;
 end;
 TSpatialRectangle91=class(TSpatialQuery91)
  procedure QueryDecals(List:TSpatialList91;X1,Y1,X2,Y2:Single);reintroduce;
 end;
implementation
function TExpandedSector91.ExpandedRect:TSpatialRect91;begin raise Exception.Create('Native expanded sector rectangle boundary');end;
procedure TSpatialRectangle91.QueryDecals(List:TSpatialList91;X1,Y1,X2,Y2:Single);
var I,Col,Row,RowMin,RowMax:Integer;Swap:Single;ColMin,ColMax:Integer;Box:TSpatialBox91;QueryRect,CellRect:TSpatialRect91;Translation:TSpatialVector91;FoundRect:TSpatialRect91;
begin
 if List<>nil then begin
  Scratch.SetCount(0);
  QueryRect.Left:=MinSpatial91(X1,X2);QueryRect.Top:=MinSpatial91(Y1,Y2);
  QueryRect.Right:=MaxSpatial91(X2,X1);QueryRect.Bottom:=MaxSpatial91(Y2,Y1);
  ColMin:=CellX(QueryRect.Left);RowMin:=CellY(QueryRect.Top);ColMax:=CellX(QueryRect.Right);
  RowMax:=CellY(QueryRect.Bottom);
  for Row:=RowMin to RowMax do
   for Col:=ColMin to ColMax do begin
    if(Col=0)or(Col=TSpatialGrid91(Self).Columns-1)or(Row=0)or(Row=TSpatialGrid91(Self).Rows-1)then
     CellRect:=TExpandedSector91(Cells[Col][Row]).ExpandedRect
    else CellRect:=Cells[Col][Row].Cube;
    if RectsSpatial91(QueryRect,CellRect)then Cells[Col][Row].CollectDecals(Scratch);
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
    if RectsSpatial91(QueryRect,FoundRect)and(List.IndexOf(Scratch.Item(I).Owner)=-1)then List.Add(Scratch.Item(I).Owner);
   end;
 end;
end;
end.

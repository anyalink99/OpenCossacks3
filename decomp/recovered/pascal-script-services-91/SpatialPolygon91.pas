unit SpatialPolygon91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91;
type
 TSpatialQuad91=array[0..3]of TSpatialVector91;
 TPolygonOwner91=class(TSpatialOwner91)Gap068:array[0..51]of Byte;VisitMark:Single;end;
 TSpatialPolygon91=class(TSpatialQuery91)
  procedure QueryActors(Quad:TSpatialQuad91;List:TSpatialList91;Owner:TPlayerView);
 end;
procedure QuadBounds91(const Quad:TSpatialQuad91;var Low,High:TSpatialVector91);
function QuadRect91(const Quad:TSpatialQuad91;Left,Right,Top,Bottom:Single;var Inside:Boolean):Boolean;
implementation
procedure QuadBounds91(const Quad:TSpatialQuad91;var Low,High:TSpatialVector91);begin raise Exception.Create('Native quad bounds boundary');end;
function QuadRect91(const Quad:TSpatialQuad91;Left,Right,Top,Bottom:Single;var Inside:Boolean):Boolean;begin raise Exception.Create('Native quad rectangle overlap boundary');end;
procedure TSpatialPolygon91.QueryActors(Quad:TSpatialQuad91;List:TSpatialList91;Owner:TPlayerView);
var Swap:Single;Inside:Boolean;I,Col,Row,RowMin,ColMin,ColMax:Integer;Box:TSpatialBox91;Rect:TSpatialRect91;Low,High,Translation:TSpatialVector91;Child:TSpatialChild91;
begin
 if List<>nil then begin
  Scratch.SetCount(0);QuadBounds91(Quad,Low,High);
  ColMin:=CellX(Low[AxisX]);RowMin:=CellY(Low[AxisY]);ColMax:=CellX(High[AxisX]);
  for Row:=RowMin to CellY(High[AxisY])do
   for Col:=ColMin to ColMax do begin
    Rect:=Cells[Col][Row].Cube;
    if QuadRect91(Quad,Rect.Left,Rect.Right,Rect.Top,Rect.Bottom,Inside)then Cells[Col][Row].CollectObjects(Scratch,False,True,Owner);
   end;
  for I:=Scratch.Count-1 downto 0 do TPolygonOwner91(Scratch.Item(I).Owner).VisitMark:=0;
  for I:=Scratch.Count-1 downto 0 do begin
   Child:=Scratch.Item(I);
   if TPolygonOwner91(Child.Owner).VisitMark=0 then begin
    TPolygonOwner91(Child.Owner).VisitMark:=1;
    if Child.Owner.Visible then begin
     CopySpatial91(Translation,Child.Owner.Position^);
     Box:=Scratch.Item(I).Bounds;
     Swap:=Box.Min[1];Box.Min[1]:=Box.Min[2];Box.Min[2]:=Swap;
     Swap:=Box.Max[1];Box.Max[1]:=Box.Max[2];Box.Max[2]:=Swap;
     TranslateSpatial91(Box,Translation);
     Rect.Left:=MinSpatial91(Box.Min[AxisX],Box.Max[AxisX]);
     Rect.Top:=MinSpatial91(Box.Min[AxisY],Box.Max[AxisY]);
     Rect.Right:=MaxSpatial91(Box.Max[AxisX],Box.Min[AxisX]);
     Rect.Bottom:=MaxSpatial91(Box.Max[AxisY],Box.Min[AxisY]);
     if QuadRect91(Quad,Rect.Left,Rect.Right,Rect.Top,Rect.Bottom,Inside)then List.Add(Scratch.Item(I).Owner);
    end;
   end;
  end;
 end;
end;
end.

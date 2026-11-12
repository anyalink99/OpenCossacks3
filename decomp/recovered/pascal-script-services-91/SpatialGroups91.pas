unit SpatialGroups91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91,SpatialPolygon91;
type
 TGroupQueryList91=class(TObject)
  function Add(Value:TObject):Integer;
  function IndexOf(Value:TObject):Integer;
 end;
 TGroupQuerySector91=class(TSpatialSector91)
  Reserved:Integer;Items:Pointer;Count:Integer;
  function Item(Index:Integer):TSpatialChild91;
  procedure CollectGroups(List:TGroupQueryList91;Player:TPlayerView);
 end;
 TSpatialGroups91=class(TSpatialQuery91)
  procedure QueryGroups(Quad:TSpatialQuad91;List:TGroupQueryList91;Owner:TPlayerView);
 end;
implementation
function TGroupQueryList91.Add(Value:TObject):Integer;begin raise Exception.Create('Native group result append boundary');end;
function TGroupQueryList91.IndexOf(Value:TObject):Integer;begin raise Exception.Create('Native group result lookup boundary');end;
function TGroupQuerySector91.Item(Index:Integer):TSpatialChild91;begin raise Exception.Create('Installed sector item boundary');end;
procedure TGroupQuerySector91.CollectGroups(List:TGroupQueryList91;Player:TPlayerView);begin raise Exception.Create('Retained native sector group collection boundary');end;
procedure TSpatialGroups91.QueryGroups(Quad:TSpatialQuad91;List:TGroupQueryList91;Owner:TPlayerView);
var Swap:Single;Inside:Boolean;Col,Row,RowMin,ColMin,ColMax,I:Integer;Box:TSpatialBox91;Rect:TSpatialRect91;Low,High,Translation:TSpatialVector91;
begin
 if List<>nil then begin
  Scratch.SetCount(0);QuadBounds91(Quad,Low,High);
  ColMin:=CellX(Low[AxisX]);RowMin:=CellY(Low[AxisY]);ColMax:=CellX(High[AxisX]);
  for Row:=RowMin to CellY(High[AxisY])do
   for Col:=ColMin to ColMax do begin
    Rect:=Cells[Col][Row].Cube;
    if QuadRect91(Quad,Rect.Left,Rect.Right,Rect.Top,Rect.Bottom,Inside)then begin
     if Inside then TGroupQuerySector91(Cells[Col][Row]).CollectGroups(List,Owner)
     else for I:=TGroupQuerySector91(Cells[Col][Row]).Count-1 downto 0 do
      if TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner.Visible and(TObject(TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner) is TGameObjectView)and(TGameObjectView(TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner).Group<>nil)and
       ((Owner=nil)or((Owner<>nil)and(TGameObjectView(TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner).Player=Owner)))then
       if List.IndexOf(TGameObjectView(TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner).Group)=-1 then begin
        CopySpatial91(Translation,TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner.Position^);
        Box:=TGroupQuerySector91(Cells[Col][Row]).Item(I).Bounds;
        Swap:=Box.Min[1];Box.Min[1]:=Box.Min[2];Box.Min[2]:=Swap;
        Swap:=Box.Max[1];Box.Max[1]:=Box.Max[2];Box.Max[2]:=Swap;
        TranslateSpatial91(Box,Translation);
        Rect.Left:=MinSpatial91(Box.Min[AxisX],Box.Max[AxisX]);
        Rect.Top:=MinSpatial91(Box.Min[AxisY],Box.Max[AxisY]);
        Rect.Right:=MaxSpatial91(Box.Max[AxisX],Box.Min[AxisX]);
        Rect.Bottom:=MaxSpatial91(Box.Max[AxisY],Box.Min[AxisY]);
        if QuadRect91(Quad,Rect.Left,Rect.Right,Rect.Top,Rect.Bottom,Inside)then List.Add(TGameObjectView(TGroupQuerySector91(Cells[Col][Row]).Item(I).Owner).Group);
       end;
    end;
   end;
 end;
end;
end.

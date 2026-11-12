unit SpatialDecalPoint91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,SpatialQuery91;
type
 TDecalPointList91=class(TSpatialList91)procedure Delete(Index:Integer);end;
 TSpatialDecalPoint91=class(TSpatialQuery91)
  function CellAt(X,Y:Single):TSpatialSector91;
  procedure FilterDecals(List:TDecalPointList91;X,Y,Padding:Single);
 end;
procedure OffsetPointVector91(var Value:TSpatialVector91;Delta:Single);
function ContainsPoint91(const Rect:TSpatialRect91;X,Y:Single):Boolean;
implementation
procedure TDecalPointList91.Delete(Index:Integer);begin raise Exception.Create('Native list deletion boundary');end;
function TSpatialDecalPoint91.CellAt(X,Y:Single):TSpatialSector91;begin raise Exception.Create('Native sector at point boundary');end;
procedure OffsetPointVector91(var Value:TSpatialVector91;Delta:Single);begin raise Exception.Create('Native vector scalar offset boundary');end;
function ContainsPoint91(const Rect:TSpatialRect91;X,Y:Single):Boolean;begin raise Exception.Create('Native rectangle point test boundary');end;
procedure TSpatialDecalPoint91.FilterDecals(List:TDecalPointList91;X,Y,Padding:Single);
var Swap:Single;I:Integer;Box:TSpatialBox91;Translation:TSpatialVector91;Rect:TSpatialRect91;Sector:TSpatialSector91;
begin
 if List<>nil then begin
  Sector:=CellAt(X,Y);
  if Sector<>nil then begin
   Sector.CollectDecals(List);
   for I:=List.Count-1 downto 0 do
    if List.Item(I).Owner.Visible then begin
     CopySpatial91(Translation,List.Item(I).Owner.Position^);Box:=List.Item(I).Bounds;
     Swap:=Box.Min[1];Box.Min[1]:=Box.Min[2];Box.Min[2]:=Swap;
     Swap:=Box.Max[1];Box.Max[1]:=Box.Max[2];Box.Max[2]:=Swap;
     TranslateSpatial91(Box,Translation);
     if Padding<>0 then begin OffsetPointVector91(Box.Min,-Padding);OffsetPointVector91(Box.Max,Padding);end;
     Rect.Left:=MinSpatial91(Box.Min[AxisX],Box.Max[AxisX]);Rect.Top:=MinSpatial91(Box.Min[AxisY],Box.Max[AxisY]);
     Rect.Right:=MaxSpatial91(Box.Max[AxisX],Box.Min[AxisX]);Rect.Bottom:=MaxSpatial91(Box.Max[AxisY],Box.Min[AxisY]);
     if not ContainsPoint91(Rect,X,Y)then List.Delete(I);
    end;
  end;
 end;
end;
end.

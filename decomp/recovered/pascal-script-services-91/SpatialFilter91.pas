unit SpatialFilter91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialQuery91;
type
 TFilterPlayer91=class(TObject)
  function IsEnemy(Other:TFilterPlayer91):Boolean;
  function IsFriend(Other:TFilterPlayer91):Boolean;
  function IsNeutral(Other:TFilterPlayer91):Boolean;
 end;
 TFilterBase91=class(TObject)Gap004:array[0..7]of Byte;Index:Integer;end;
 TFilterActor91=class(TSpatialOwner91)
  Gap068:array[0..63]of Byte;Player:TFilterPlayer91;
  function Base:TFilterBase91;
 end;
 TSpatialFilter91=class(TSpatialQuery91)
  procedure QueryActors(List:TSpatialList91;EnabledOnly:Boolean;X,Y,Radius:Single;VisibleOnly:Boolean;Owner:TFilterPlayer91;TypeIndex:Integer;RelationPlayer:TFilterPlayer91;RequireEnemy,RequireFriend,RequireNeutral,ExcludeEnemy,ExcludeFriend,ExcludeNeutral:Boolean);
 end;
implementation
function TFilterPlayer91.IsEnemy(Other:TFilterPlayer91):Boolean;begin raise Exception.Create('Native player enemy boundary');end;
function TFilterPlayer91.IsFriend(Other:TFilterPlayer91):Boolean;begin raise Exception.Create('Native player friend boundary');end;
function TFilterPlayer91.IsNeutral(Other:TFilterPlayer91):Boolean;begin raise Exception.Create('Native player neutral boundary');end;
function TFilterActor91.Base:TFilterBase91;begin raise Exception.Create('Native actor base boundary');end;
procedure TSpatialFilter91.QueryActors(List:TSpatialList91;EnabledOnly:Boolean;X,Y,Radius:Single;VisibleOnly:Boolean;Owner:TFilterPlayer91;TypeIndex:Integer;RelationPlayer:TFilterPlayer91;RequireEnemy,RequireFriend,RequireNeutral,ExcludeEnemy,ExcludeFriend,ExcludeNeutral:Boolean);
var Swap:Single;Col,Row,I:Integer;MinX,MaxX,MinY,MaxY:Single;ColMin,RowMin,ColMax,RowMax:Integer;
 Box:TSpatialBox91;Translation:TSpatialVector91;QueryRect,CubeRect,FoundRect:TSpatialRect91;Actor:TFilterActor91;
begin
 MinX:=X-Radius;MaxX:=X+Radius;MinY:=Y-Radius;MaxY:=Y+Radius;
 if List<>nil then begin
  Scratch.SetCount(0);
  QueryRect.Left:=MinX;QueryRect.Top:=MinY;QueryRect.Right:=MaxX;QueryRect.Bottom:=MaxY;
  ColMin:=CellX(QueryRect.Left);RowMin:=CellY(QueryRect.Top);ColMax:=CellX(QueryRect.Right);RowMax:=CellY(QueryRect.Bottom);
  for Row:=RowMin to RowMax do
   for Col:=ColMin to ColMax do begin
    CubeRect:=Cells[Col][Row].Cube;
    Cells[Col][Row].CollectObjects(Scratch,EnabledOnly,True,Owner);
   end;
  for I:=Scratch.Count-1 downto 0 do begin
   Actor:=TFilterActor91(Scratch.Item(I).Owner);
   if(not VisibleOnly or Actor.Visible)and((TypeIndex=-1)or(Actor.Base.Index=TypeIndex))and
    (not((RelationPlayer<>nil)and RequireEnemy)or RelationPlayer.IsEnemy(Actor.Player))and
    (not((RelationPlayer<>nil)and RequireFriend)or RelationPlayer.IsFriend(Actor.Player))and
    (not((RelationPlayer<>nil)and RequireNeutral)or RelationPlayer.IsNeutral(Actor.Player))and
    (not((RelationPlayer<>nil)and ExcludeEnemy)or not RelationPlayer.IsEnemy(Actor.Player))and
    (not((RelationPlayer<>nil)and ExcludeFriend)or not RelationPlayer.IsFriend(Actor.Player))and
    (not((RelationPlayer<>nil)and ExcludeNeutral)or not RelationPlayer.IsNeutral(Actor.Player))then begin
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
end;
end.

unit ArmyMetrics91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ArmyQueries91;
type
 PMetricVector91=^TVector3;
 TMetricArmies91=class;
 TMetricGroup91=class(TQueryGroup91)Gap004:array[0..335]of Byte;ArmyIndex:Integer;end;
 TMetricList91=class(TObject)
  Reserved:Integer;Items:Pointer;Count:Integer;
  procedure Add(Value:TObject);procedure Remove(Value:TObject);
 end;
 TMetricSettings91=class(TObject)Gap004:array[0..123]of Byte;Distance:Single;end;
 TMetricPlayer91=class(TObject)
  Settings:TMetricSettings91;Gap008:array[0..95]of Byte;Armies,EnemyArmies:TMetricArmies91;
 end;
 TMetricArmy91=class(TQueryArmy91)
  Gap06C:array[0..23]of Byte;Center:TVector3;Gap090:array[0..15]of Byte;Owner:TMetricArmies91;
  function ReadCenter:TVector3;
  procedure SetOwner(Value:TMetricArmies91);
 end;
 TMetricArmies91=class(TObject)
  Armies:TMetricList91;Player:TMetricPlayer91;
  function Count:Integer;function Item(Index:Integer):TMetricArmy91;
  function PointMetric(Index:Integer;X,Z:Single):Single;
  function PlayerRectangleMetric(Index:Integer;Other:TMetricPlayer91;OtherIndex:Integer):Single;
  function EnemyRectangleMetric(Index,EnemyIndex:Integer):Single;
  function ClosePair:Boolean;
  function DirectPathToPlayer(Index:Integer;Other:TMetricPlayer91;OtherIndex:Integer):Boolean;
 end;
function RectPairMetric91(const A,B:TQueryCorners91):Single;
function RectPointMetric91(const A:TQueryCorners91;X,Z:Single):Single;
function CenterMetric91(const A:TVector3;B:PMetricVector91):Single;
implementation
procedure TMetricList91.Add(Value:TObject);begin raise Exception.Create('Native list add');end;
procedure TMetricList91.Remove(Value:TObject);begin raise Exception.Create('Native list remove');end;
function TMetricArmy91.ReadCenter:TVector3;begin raise Exception.Create('Native army center result');end;
function TMetricArmies91.Count:Integer;begin raise Exception.Create('Native army count');end;
function TMetricArmies91.Item(Index:Integer):TMetricArmy91;begin raise Exception.Create('Native army item');end;
function RectPairMetric91(const A,B:TQueryCorners91):Single;begin raise Exception.Create('Native rectangle pair metric');end;
function RectPointMetric91(const A:TQueryCorners91;X,Z:Single):Single;begin raise Exception.Create('Native rectangle point metric');end;
function CenterMetric91(const A:TVector3;B:PMetricVector91):Single;begin raise Exception.Create('Native center metric');end;
function TMetricArmies91.PointMetric(Index:Integer;X,Z:Single):Single;
var R:TQueryCorners91;I:Integer;
begin Result:=-1;if(Index>=0)and(Index<Armies.Count)then begin
 R:=Item(Index).Corners;for I:=0 to 3 do R[I].Y:=0;
 Result:=RectPointMetric91(R,X,Z);
end;end;
function TMetricArmies91.PlayerRectangleMetric(Index:Integer;Other:TMetricPlayer91;OtherIndex:Integer):Single;
var A,B:TQueryCorners91;
begin Result:=-1;if Other<>nil then begin
 if(Index>=0)and(Index<=Armies.Count-1)and(OtherIndex>=0)and(OtherIndex<=Other.Armies.Count-1)then begin
 A:=Other.Armies.Item(OtherIndex).Corners;B:=Item(Index).Corners;Result:=RectPairMetric91(A,B);
 end;
end else Result:=-1;end;
function TMetricArmies91.EnemyRectangleMetric(Index,EnemyIndex:Integer):Single;
var A,B:TQueryCorners91;
begin Result:=-1;if(Index>=0)and(Index<=Count-1)and(EnemyIndex>=0)and(EnemyIndex<=Player.EnemyArmies.Count-1)then begin
 A:=Player.EnemyArmies.Item(EnemyIndex).Corners;B:=Item(Index).Corners;Result:=RectPairMetric91(A,B);
end;end;
function TMetricArmies91.ClosePair:Boolean;
var I,J:Integer;
begin Result:=False;for I:=0 to Count-1 do for J:=I+1 to Count-1 do
 if RectPairMetric91(Item(I).Corners,Item(J).Corners)<Player.Settings.Distance then begin Result:=True;Exit;end;
end;
function TMetricArmies91.DirectPathToPlayer(Index:Integer;Other:TMetricPlayer91;OtherIndex:Integer):Boolean;
var OwnArmy,OtherArmy:TMetricArmy91;First,Last:TVector3;
begin Result:=False;OwnArmy:=Item(Index);OtherArmy:=Other.Armies.Item(OtherIndex);
 if(OwnArmy<>nil)and(OtherArmy<>nil)then begin
  if(OwnArmy.Groups.Count<>0)and(OtherArmy.Groups.Count<>0)then begin
   First:=QueryLerp91(OwnArmy.Corners[0],OwnArmy.Corners[2],0.5);
   Last:=QueryLerp91(OtherArmy.Corners[0],OtherArmy.Corners[2],0.5);
   if OwnArmy.Groups.Item(0).TestLine(First,Last,0.5)then Result:=True else Result:=False;
  end else Result:=False;
 end;
end;
procedure TMetricArmy91.SetOwner(Value:TMetricArmies91);
var I,J:Integer;
begin
 if(Owner<>Value)and(Value<>nil)then begin
  if Owner<>nil then begin
   Owner.Armies.Remove(Self);
   for I:=0 to Owner.Count-1 do for J:=0 to Owner.Item(I).Groups.Count-1 do TMetricGroup91(Owner.Item(I).Groups.Item(J)).ArmyIndex:=I;
  end;
  Value.Armies.Add(Self);Owner:=Value;
  for I:=0 to Groups.Count-1 do TMetricGroup91(Groups.Item(I)).ArmyIndex:=Owner.Count-1;
 end;
end;
end.

unit ArmyQueries91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TQueryCorners91=array[0..3]of TVector3;
 TQueryGroup91=class(TObject)function TestLine(const First,Last:TVector3;Radius:Single):Boolean;end;
 TQueryGroupList91=class(TObject)Reserved:Integer;Items:Pointer;Count:Integer;function Item(Index:Integer):TQueryGroup91;end;
 TQueryArmy91=class(TObject)
  Reserved:Integer;Groups:TQueryGroupList91;Corners,PreviousCorners:TQueryCorners91;
 end;
 TArmyQueries91=class;
 TQueryPlayer91=class(TObject)Gap004:array[0..103]of Byte;EnemyArmies:TArmyQueries91;end;
 TArmyQueries91=class(TObject)
  Reserved:Integer;Player:TQueryPlayer91;Scratch:TObject;ChangeRatio:Single;
  function Item(Index:Integer):TQueryArmy91;
  function Count:Integer;
  function RectanglesChanged:Boolean;
  function DirectPathToEnemy(Index,EnemyIndex:Integer):Boolean;
 end;
function QuerySubtract91(const A,B:TVector3):TVector3;
function QueryLength91(const V:TVector3):Single;
function QueryMax91(A,B:Single):Single;
function QueryLerp91(const A,B:TVector3;Factor:Single):TVector3;
implementation
function TQueryGroup91.TestLine(const First,Last:TVector3;Radius:Single):Boolean;begin raise Exception.Create('Native group line test');end;
function TQueryGroupList91.Item(Index:Integer):TQueryGroup91;begin raise Exception.Create('Native group list item');end;
function TArmyQueries91.Item(Index:Integer):TQueryArmy91;begin raise Exception.Create('Native army item');end;
function TArmyQueries91.Count:Integer;begin raise Exception.Create('Native army count');end;
function QuerySubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtract');end;
function QueryLength91(const V:TVector3):Single;begin raise Exception.Create('Native length');end;
function QueryMax91(A,B:Single):Single;begin raise Exception.Create('Native scalar maximum');end;
function QueryLerp91(const A,B:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Native vector interpolation');end;
function TArmyQueries91.RectanglesChanged:Boolean;
var I:Integer;PreviousArea,Area,PreviousMax,Max:Single;A,B:TVector3;
begin
 Result:=False;
 for I:=0 to Count-1 do begin
  A:=QuerySubtract91(Item(I).PreviousCorners[0],Item(I).PreviousCorners[1]);
  B:=QuerySubtract91(Item(I).PreviousCorners[1],Item(I).PreviousCorners[2]);
  PreviousMax:=QueryMax91(QueryLength91(A),QueryLength91(B));PreviousArea:=QueryLength91(A)*QueryLength91(B);
  A:=QuerySubtract91(Item(I).Corners[0],Item(I).Corners[1]);
  B:=QuerySubtract91(Item(I).Corners[1],Item(I).Corners[2]);
  Max:=QueryMax91(QueryLength91(A),QueryLength91(B));Area:=QueryLength91(A)*QueryLength91(B);
  if PreviousArea*ChangeRatio<Area then begin Result:=True;Break;end;
  if PreviousMax*ChangeRatio<Max then begin Result:=True;Break;end;
 end;
end;
function TArmyQueries91.DirectPathToEnemy(Index,EnemyIndex:Integer):Boolean;
var OwnArmy,EnemyArmy:TQueryArmy91;First,Last:TVector3;
begin
 Result:=False;OwnArmy:=Item(Index);EnemyArmy:=Player.EnemyArmies.Item(EnemyIndex);
 if(OwnArmy<>nil)and(EnemyArmy<>nil)then begin
  if(OwnArmy.Groups.Count>0)and(EnemyArmy.Groups.Count>0)then begin
  First:=QueryLerp91(OwnArmy.Corners[0],OwnArmy.Corners[2],0.5);
  Last:=QueryLerp91(EnemyArmy.Corners[0],EnemyArmy.Corners[2],0.5);
  if OwnArmy.Groups.Item(0).TestLine(First,Last,0.5)then Result:=True else Result:=False;
  end else Result:=False;
 end;
end;
end.

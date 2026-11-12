unit ScriptLineQueries91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,CollisionLine91;
type
 TScriptQuadTree91=class(TObject)
  Gap004:array[0..15]of Byte;Prior:Integer;
  function Trace(Index:Integer;const First,Last:TVector3;Detailed:Boolean;var NearPoint,FarPoint:TVector3):Boolean;
 end;
 TScriptLineGrid91=class(TLineGrid91)
  Gap020:array[0..47]of Byte;Mode:Boolean;Gap051:array[0..2]of Byte;Tree:TScriptQuadTree91;
  Gap058:array[0..15]of Byte;Entries:Pointer;
 end;
 TScriptLinePath91=class(TObject)procedure Initialize(FirstX,FirstZ,Height,Width:Integer);end;
 TScriptLineCollision91=class(TObject)
  Grid:TScriptLineGrid91;Reserved008:Pointer;Path:TScriptLinePath91;
  procedure SetGrid(Value:TScriptLineGrid91);
  procedure Trace(const First,Direction:TVector3;Distance:Single;var NearPoint,FarPoint:TVector3);
  function Walkable(X,Z:Integer):Boolean;
 end;
 TScriptLineMap91=class(TObject)Grid:TScriptLineGrid91;Width,Height:Integer;end;
 TScriptLineWorld91=class(TObject)Gap004:array[0..87]of Byte;Map:TScriptLineMap91;end;
 TScriptLineOwner91=class(TObject)Gap004:array[0..51]of Byte;Collision:TScriptLineCollision91;end;
 TScriptLinePlayers91=class(TObject)Gap004:array[0..75]of Byte;LineOwner:TScriptLineOwner91;end;
 TScriptLineContext91=class(TObject)
  Gap004:array[0..71]of Byte;World:TScriptLineWorld91;
  function Players:TScriptLinePlayers91;
 end;
function ScriptLineContext91:TScriptLineContext91;
function ScriptLinePoint91(X,Y,Z:Single):TVector3;
function ScriptLineMaximum91(A,B:Single):Single;
procedure ScriptLineNormalize91(var V:TVector3);
procedure ScriptLineNegate91(var V:TVector3);
function ScriptLineDistance91(const A,B:TVector3):Single;
function ScriptLineScale91(const V:TVector3;Factor:Single):TVector3;
function ScriptLineAdd91(const A,B:TVector3):TVector3;
function ScriptLineHigh91(Entries:Pointer):Integer;
function ScriptLineInRange91(Value,Low,High:Integer):Boolean;
function GetSLogicTestLineDistance(StartX,StartZ,DirX,DirZ:Single):Single;stdcall;
function TraceLineQuadTreeExt(StartX,StartZ,EndX,EndZ:Single;Prior,Index:Integer;var NearX,NearZ,FarX,FarZ:Single):Boolean;stdcall;
implementation
function TScriptQuadTree91.Trace(Index:Integer;const First,Last:TVector3;Detailed:Boolean;var NearPoint,FarPoint:TVector3):Boolean;begin raise Exception.Create('Native quadtree trace');end;
procedure TScriptLinePath91.Initialize(FirstX,FirstZ,Height,Width:Integer);begin raise Exception.Create('Native path bounds initialization');end;
procedure TScriptLineCollision91.SetGrid(Value:TScriptLineGrid91);begin raise Exception.Create('Native collision grid setter');end;
procedure TScriptLineCollision91.Trace(const First,Direction:TVector3;Distance:Single;var NearPoint,FarPoint:TVector3);begin raise Exception.Create('Native collision directional trace');end;
function TScriptLineCollision91.Walkable(X,Z:Integer):Boolean;begin raise Exception.Create('Native collision walkability');end;
function TScriptLineContext91.Players:TScriptLinePlayers91;begin raise Exception.Create('Native players lookup');end;
function ScriptLineContext91:TScriptLineContext91;begin raise Exception.Create('Native script context');end;
function ScriptLinePoint91(X,Y,Z:Single):TVector3;begin raise Exception.Create('Native vector constructor');end;
function ScriptLineMaximum91(A,B:Single):Single;begin raise Exception.Create('Native Single maximum');end;
procedure ScriptLineNormalize91(var V:TVector3);begin raise Exception.Create('Native vector normalization');end;
procedure ScriptLineNegate91(var V:TVector3);begin raise Exception.Create('Native vector negation');end;
function ScriptLineDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Native planar distance');end;
function ScriptLineScale91(const V:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Native scaled vector result');end;
function ScriptLineAdd91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector sum result');end;
function ScriptLineHigh91(Entries:Pointer):Integer;begin raise Exception.Create('Native array high boundary');end;
function ScriptLineInRange91(Value,Low,High:Integer):Boolean;begin raise Exception.Create('Native inclusive integer range');end;
function GetSLogicTestLineDistance(StartX,StartZ,DirX,DirZ:Single):Single;stdcall;
var Collision:TScriptLineCollision91;Map:TScriptLineMap91;Width,Height:Integer;Cell:TGridPoint;Distance:Single;
 First,Direction,NearForward,FarForward,NearBack,FarBack,Origin:TVector3;
begin
 Collision:=ScriptLineContext91.Players.LineOwner.Collision;
 if Collision.Grid=nil then begin
  Collision.SetGrid(ScriptLineContext91.World.Map.Grid);
  Width:=Collision.Grid.Width;Height:=Collision.Grid.Height;
  Collision.Path.Initialize(0,0,Height,Width);
  Collision.Grid.Mode:=False;
 end;
 Map:=ScriptLineContext91.World.Map;
 Distance:=ScriptLineMaximum91(Map.Width,Map.Height)*2;
 First:=ScriptLinePoint91(StartX,0,StartZ);Direction:=ScriptLinePoint91(DirX,0,DirZ);
 ScriptLineNormalize91(Direction);
 Collision.Trace(First,Direction,Distance,NearForward,FarForward);
 ScriptLineNegate91(Direction);
 Collision.Trace(First,Direction,Distance,NearBack,FarBack);
 Cell:=Collision.Grid.WorldToCell(First);
 if Collision.Walkable(Cell.X,Cell.Z)then Result:=ScriptLineDistance91(NearForward,NearBack)
 else begin
  if ScriptLineDistance91(First,FarBack)<ScriptLineDistance91(First,FarForward)then Origin:=FarBack
  else begin Origin:=FarForward;ScriptLineNegate91(Direction);end;
  Origin:=ScriptLineAdd91(Origin,ScriptLineScale91(Direction,0.000001));
  Collision.Trace(Origin,Direction,Distance,NearForward,FarForward);
  Result:=ScriptLineDistance91(Origin,NearForward);
 end;
end;
function TraceLineQuadTreeExt(StartX,StartZ,EndX,EndZ:Single;Prior,Index:Integer;var NearX,NearZ,FarX,FarZ:Single):Boolean;stdcall;
var Grid:TScriptLineGrid91;OldPrior:Integer;First,Last,NearPoint,FarPoint:TVector3;
begin
 Grid:=ScriptLineContext91.World.Map.Grid;
 if ScriptLineInRange91(Index,0,ScriptLineHigh91(Grid.Entries))then begin
  OldPrior:=Grid.Tree.Prior;Grid.Tree.Prior:=Prior;
  First:=ScriptLinePoint91(StartX,0,StartZ);Last:=ScriptLinePoint91(EndX,0,EndZ);
  Result:=Grid.Tree.Trace(Index,First,Last,True,NearPoint,FarPoint);
  NearX:=NearPoint.X;NearZ:=NearPoint.Z;FarX:=FarPoint.X;FarZ:=FarPoint.Z;
  Grid.Tree.Prior:=OldPrior;
 end else begin Result:=False;NearX:=0;NearZ:=0;FarX:=0;FarZ:=0;end;
end;
end.

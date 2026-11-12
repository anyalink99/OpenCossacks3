unit ArmyRectangle91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TRectangleCorners91=array[0..3]of TVector3;
 TRectangleGroup91=class(TObject)
  Gap004:array[0..107]of Byte;Direction:TVector3;
  function Count:Integer;
  function Center:TVector3;
 end;
 TRectangleGroups91=class(TObject)
  Reserved:Integer;Items:Pointer;Count:Integer;
  procedure Slot00;virtual;abstract;
  procedure Slot04;virtual;abstract;
  procedure Slot08;virtual;abstract;
  procedure Slot0C;virtual;abstract;
  procedure Slot10;virtual;abstract;
  procedure Slot14;virtual;abstract;
  procedure Slot18;virtual;abstract;
  procedure Slot1C;virtual;abstract;
  procedure Slot20;virtual;abstract;
  procedure Slot24;virtual;abstract;
  procedure Slot28;virtual;abstract;
  procedure Slot2C;virtual;abstract;
  procedure Slot30;virtual;abstract;
  procedure Slot34;virtual;abstract;
  procedure Slot38;virtual;abstract;
  procedure Slot3C;virtual;abstract;
  procedure Slot40;virtual;abstract;
  procedure Slot44;virtual;abstract;
  procedure Clear;virtual;abstract;
  function Item(Index:Integer):TRectangleGroup91;
  function Add(Value:TRectangleGroup91):Integer;
  procedure Delete(Index:Integer);
 end;
 TRectangleArmy91=class(TObject)
  Reserved:Integer;Groups:TRectangleGroups91;Corners:TRectangleCorners91;
  Gap03C:array[0..47]of Byte;Direction:TVector3;Gap078:array[0..11]of Byte;BoundsCenter:TVector3;
  procedure SetDirection(const Value:TVector3);
 end;
 TArmyRectangle91=class(TObject)
  Reserved:Integer;Owner:TObject;Scratch:TRectangleGroups91;
  function Item(Index:Integer):TRectangleArmy91;
  procedure AlignCorners(Index:Integer;const Average:TVector3);
  procedure EnemyRectangle(Index:Integer;const Average:TVector3);
  procedure CalcRectangle(Index:Integer;Enemy:Boolean);
 end;
procedure RectAddInPlace91(var Value:TVector3;const Delta:TVector3);
procedure RectNormalizeInPlace91(var Value:TVector3);
function RectSubtract91(const A,B:TVector3):TVector3;
function RectAdd91(const A,B:TVector3):TVector3;
function RectScale91(const V:TVector3;Factor:Single):TVector3;
procedure RectRotate91(var V:TVector3;const Axis:TVector3;Angle:Single);
function RectPlanarDistance91(const A,B:TVector3):Single;
function RectLength91(const V:TVector3):Single;
function RectEqual91(const A,B:TVector3):Boolean;
function RectCosine91(const A,B:TVector3):Single;
function RectNormalize91(const V:TVector3):TVector3;
procedure RectProject91(const Point,Origin,Direction:TVector3;var ResultPoint:TVector3);
function RectSideDistance91(const Point,Origin,Direction:TVector3):Single;
function RectDot91(const A,B:TVector3):Single;
function RectCross91(const A,B:TVector3):TVector3;
function RectCombine91(const A,B:TVector3;FactorA,FactorB:Single):TVector3;
implementation
function TRectangleGroup91.Count:Integer;begin raise Exception.Create('Native group member count');end;
function TRectangleGroup91.Center:TVector3;begin raise Exception.Create('Native group center');end;
function TRectangleGroups91.Item(Index:Integer):TRectangleGroup91;begin raise Exception.Create('Native list item');end;
function TRectangleGroups91.Add(Value:TRectangleGroup91):Integer;begin raise Exception.Create('Native list add');end;
procedure TRectangleGroups91.Delete(Index:Integer);begin raise Exception.Create('Native list delete');end;
procedure TRectangleArmy91.SetDirection(const Value:TVector3);begin raise Exception.Create('Native army direction');end;
function TArmyRectangle91.Item(Index:Integer):TRectangleArmy91;begin raise Exception.Create('Native army item');end;
procedure TArmyRectangle91.AlignCorners(Index:Integer;const Average:TVector3);begin raise Exception.Create('Native corner alignment');end;
procedure TArmyRectangle91.EnemyRectangle(Index:Integer;const Average:TVector3);begin raise Exception.Create('Native enemy rectangle');end;
procedure RectAddInPlace91(var Value:TVector3;const Delta:TVector3);begin raise Exception.Create('Native vector add');end;
procedure RectNormalizeInPlace91(var Value:TVector3);begin raise Exception.Create('Native normalize');end;
function RectSubtract91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector subtract');end;
function RectAdd91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native vector sum');end;
function RectScale91(const V:TVector3;Factor:Single):TVector3;begin raise Exception.Create('Native vector scaled result');end;
procedure RectRotate91(var V:TVector3;const Axis:TVector3;Angle:Single);begin raise Exception.Create('Native rotation');end;
function RectPlanarDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Native planar distance');end;
function RectLength91(const V:TVector3):Single;begin raise Exception.Create('Native length');end;
function RectEqual91(const A,B:TVector3):Boolean;begin raise Exception.Create('Native planar equality');end;
function RectCosine91(const A,B:TVector3):Single;begin raise Exception.Create('Native cosine');end;
function RectNormalize91(const V:TVector3):TVector3;begin raise Exception.Create('Native normalized result');end;
procedure RectProject91(const Point,Origin,Direction:TVector3;var ResultPoint:TVector3);begin raise Exception.Create('Native line projection');end;
function RectSideDistance91(const Point,Origin,Direction:TVector3):Single;begin raise Exception.Create('Native distance to line');end;
function RectDot91(const A,B:TVector3):Single;begin raise Exception.Create('Native dot');end;
function RectCross91(const A,B:TVector3):TVector3;begin raise Exception.Create('Native cross');end;
function RectCombine91(const A,B:TVector3;FactorA,FactorB:Single):TVector3;begin raise Exception.Create('Native combination');end;
procedure TArmyRectangle91.CalcRectangle(Index:Integer;Enemy:Boolean);
var I,J:Integer;Army:TRectangleArmy91;
 MinProjection,MaxProjection,MinX,Cosine,BestCosine,SideDistance,Farthest,BestArea:Single;
 Current,Group,Next,First:TRectangleGroup91;
 Temp,Point,Direction,MinPoint,MaxPoint,Average:TVector3;
begin
 Army:=Item(Index);
 for I:=Army.Groups.Count-1 downto 0 do if Army.Groups.Item(I).Count=0 then Army.Groups.Delete(I);
 Current:=nil;
 for I:=0 to 3 do Army.Corners[I]:=NativeUniformDefault3;
 Army.SetDirection(NativeUniformDefault3);
 if Army.Groups.Count>0 then begin
  Average:=NativeUniformDefault3;
  for I:=0 to Army.Groups.Count-1 do RectAddInPlace91(Average,Army.Groups.Item(I).Direction);
  RectNormalizeInPlace91(Average);
  Scratch.Clear;
  for I:=0 to Army.Groups.Count-1 do Scratch.Add(Army.Groups.Item(I));
  for I:=0 to Army.Groups.Count-1 do
   for J:=Army.Groups.Count-1 downto I+1 do
    if RectPlanarDistance91(Army.Groups.Item(I).Center,Army.Groups.Item(J).Center)<0.000001 then Army.Groups.Delete(J);
  if Army.Groups.Count=1 then begin
   for I:=0 to 3 do Army.Corners[I]:=Army.Groups.Item(0).Center;
   Army.SetDirection(Army.Groups.Item(0).Center);AlignCorners(Index,Average);
  end else if Army.Groups.Count=2 then begin
   Army.Corners[0]:=Army.Groups.Item(0).Center;Army.Corners[1]:=Army.Groups.Item(0).Center;
   Army.Corners[2]:=Army.Groups.Item(1).Center;Army.Corners[3]:=Army.Groups.Item(1).Center;
   Temp:=RectSubtract91(Army.Corners[1],Army.Corners[2]);RectRotate91(Temp,NativeTransformUp,Pi/2);
   Army.Direction:=Temp;AlignCorners(Index,Average);
  end else begin
   if Enemy then EnemyRectangle(Index,Average)
   else begin
    MinX:=3.4e38;
    for I:=0 to Army.Groups.Count-1 do begin
     Group:=Army.Groups.Item(I);
     if Group.Center.X<MinX then begin Current:=Group;MinX:=Current.Center.X;end;
    end;
    First:=Current;Point:=Current.Center;Direction:=NativeTransformDirection;BestArea:=3.4e38;
    { Native reads Next before assigning it: preserve this observed defect, not an invented initializer. }
    while Next<>First do begin
     BestCosine:=-1.1;Point:=Current.Center;Farthest:=0;
     for I:=0 to Army.Groups.Count-1 do begin
      Group:=Army.Groups.Item(I);
      if Group<>Current then begin
       if RectEqual91(Group.Center,Point)then Cosine:=0 else Cosine:=RectCosine91(Direction,RectSubtract91(Group.Center,Point));
       if Cosine-BestCosine>-0.000001 then
        if Abs(Cosine-BestCosine)>0.000001 then begin
         Next:=Group;Farthest:=RectLength91(RectSubtract91(Next.Center,Point));BestCosine:=Cosine;
        end else if RectLength91(RectSubtract91(Group.Center,Point))>Farthest then begin
         Farthest:=RectLength91(RectSubtract91(Group.Center,Point));Next:=Group;
        end;
      end;
     end;
     if RectEqual91(Next.Center,Current.Center)then Direction:=NativeDefaultDirection
     else Direction:=RectNormalize91(RectSubtract91(Next.Center,Current.Center));
     MinPoint:=Current.Center;MinProjection:=0;MaxPoint:=Next.Center;
     MaxProjection:=RectLength91(RectSubtract91(Next.Center,Current.Center));Farthest:=-3.4e38;
     for I:=0 to Army.Groups.Count-1 do begin
      Group:=Army.Groups.Item(I);
      RectProject91(Group.Center,Current.Center,Direction,Point);
      SideDistance:=RectSideDistance91(Group.Center,Current.Center,Direction);
      Cosine:=RectDot91(Direction,RectSubtract91(Point,Current.Center));
      if Cosine>MaxProjection then begin MaxProjection:=Cosine;MaxPoint:=Point;end;
      if Cosine<MinProjection then begin MinProjection:=Cosine;MinPoint:=Point;end;
      if SideDistance>Farthest then Farthest:=SideDistance;
     end;
     if(MaxProjection-MinProjection)*Farthest<BestArea then begin
      BestArea:=(MaxProjection-MinProjection)*Farthest;
      Army.Corners[0]:=RectAdd91(Current.Center,RectScale91(Direction,MinProjection));
      Army.Corners[1]:=RectAdd91(Current.Center,RectScale91(Direction,MaxProjection));
      Temp:=Direction;RectRotate91(Temp,NativeTransformUp,-Pi/2);
      Army.Corners[2]:=RectAdd91(Army.Corners[1],RectScale91(Temp,Farthest));
      Army.Corners[3]:=RectSubtract91(Army.Corners[2],RectScale91(Direction,MaxProjection-MinProjection));
      if RectCross91(RectSubtract91(Army.Corners[1],Army.Corners[0]),RectSubtract91(Army.Corners[2],Army.Corners[1])).Y<0 then begin
       Temp:=Army.Corners[1];Army.Corners[1]:=Army.Corners[3];Army.Corners[3]:=Temp;
      end;
     end;
     Current:=Next;
    end;
   end;
   AlignCorners(Index,Average);
  end;
  Army.Groups.Clear;
  for I:=0 to Scratch.Count-1 do Army.Groups.Add(Scratch.Item(I));
 end;
 Item(Index).BoundsCenter:=RectCombine91(Item(Index).Corners[0],Item(Index).Corners[1],0.5,0.5);
end;
end.

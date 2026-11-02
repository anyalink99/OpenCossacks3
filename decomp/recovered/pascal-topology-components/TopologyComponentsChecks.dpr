program TopologyComponentsChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyStorage,C3TopologyComponents;
const ExpectedStartDistance=0;ExpectedRadiusInclusive=True;
type TBoolRow=array of Boolean;TBoolGrid=array of TBoolRow;
var T:TComponentTopology;Walls:TBoolGrid;Checks,Models:Integer;
procedure Check(Value:Boolean;const Name:string);
begin Inc(Checks);if not Value then raise Exception.Create(Name);end;
function Walk(Operation:TStorageOperation;Instance,A,B,C,D:Pointer):Pointer;
var X,Y:Integer;begin Check(Operation=soWalkable,'only walkability may be modeled');Inc(Models);X:=Integer(A);Y:=Integer(B);
Check((X>=0)and(X<T.Width)and(Y>=0)and(Y<T.Height),'walkability coordinates');Result:=Pointer(Ord(not Walls[X,Y]));end;
procedure Clear;
var I:Integer;begin for I:=0 to High(T.Zones)do T.Zones[I].Free;SetLength(T.Zones,0);end;
procedure Scenario(W,H,S,Radius,Variant:Integer;Partial:Boolean);
var X,Y,I,J,Pass,D,DX,DY,N,Seeds,X0,Y0,X1,Y1:Integer;Changed,Found:Boolean;Dist:TIntMatrix;Z:TZone;
begin Clear;T.Resize(W,H);T.ZoneSize:=S;T.MaxRadius:=Radius;SetLength(Walls,W,H);SetLength(Dist,W,H);
X0:=0;Y0:=0;X1:=W-1;Y1:=H-1;if Partial then begin X0:=1;Y0:=1;X1:=W-2;Y1:=H-2;end;
for X:=0 to W-1 do for Y:=0 to H-1 do begin Walls[X,Y]:=((X*7+Y*11+Variant)mod 13=0)or((Variant=2)and(X=W div 2));Dist[X,Y]:=MaxInt;end;
if Variant=1 then begin SetLength(T.Zones,2);for I:=0 to 1 do begin T.Zones[I]:=TZone.Create(T);T.Zones[I].Index:=I;end;
Z:=T.Zones[0];Z.Regular:=True;Z.SeedX:=(X0-W/2)/2;Z.SeedY:=(Y0-H/2)/2;Z.CenterX:=99;Z.CenterY:=99;Walls[X0,Y0]:=False;
T.Zones[1].Regular:=False;T.Zones[1].SeedX:=Z.SeedX;T.Zones[1].SeedY:=Z.SeedY;Dist[X0,Y0]:=0;end;
Seeds:=Length(T.Zones);
for J:=0 to H div S do for I:=0 to W div S do begin X:=S*I+S div 2;Y:=S*J+S div 2;
if(X>=X0)and(X<=X1)and(Y>=Y0)and(Y<=Y1)then if not Walls[X,Y]and(Dist[X,Y]<>0)then begin Dist[X,Y]:=0;Inc(Seeds);end;end;
{ Independent repeated relaxation computes shortest eight-neighbor distance, without zone selection or native scan order. }
if ExpectedStartDistance=0 then for Pass:=1 to W*H do begin Changed:=False;
for X:=X0 to X1 do for Y:=Y0 to Y1 do if not Walls[X,Y]then begin D:=Dist[X,Y];
for DX:=-1 to 1 do for DY:=-1 to 1 do if(DX<>0)or(DY<>0)then if(X+DX>=X0)and(X+DX<=X1)and(Y+DY>=Y0)and(Y+DY<=Y1)then
if Dist[X+DX,Y+DY]<MaxInt then if Dist[X+DX,Y+DY]+1<D then D:=Dist[X+DX,Y+DY]+1;
if D<Dist[X,Y]then begin Dist[X,Y]:=D;Changed:=True;end;end;if not Changed then Break;end;
T.Classify(X0,Y0,X1,Y1);Check(Length(T.Zones)=Seeds,'only free grid seeds allocated');
for X:=0 to W-1 do for Y:=0 to H-1 do begin
if(X<X0)or(X>X1)or(Y<Y0)or(Y>Y1)or Walls[X,Y]or(Dist[X,Y]=MaxInt)or(Dist[X,Y]>Max(1,Radius+Ord(ExpectedRadiusInclusive)))then begin
Check(T.ZoneMap[X,Y]=-1,'unreachable excluded or radius-limited cell');Check(T.PathMap[X,Y]=-1,'unassigned path retained');end
else begin Check(T.PathMap[X,Y]=Dist[X,Y],'independent shortest distance');N:=T.ZoneMap[X,Y];Check((N>=0)and(N<Length(T.Zones)),'assigned zone ownership');
if Dist[X,Y]>0then begin Found:=False;for DX:=-1 to 1 do for DY:=-1 to 1 do if(DX<>0)or(DY<>0)then
if(X+DX>=X0)and(X+DX<=X1)and(Y+DY>=Y0)and(Y+DY<=Y1)then
if(T.ZoneMap[X+DX,Y+DY]=N)and(T.PathMap[X+DX,Y+DY]=Dist[X,Y]-1)then Found:=True;
Check(Found,'same-zone predecessor chain reaches a seed');end;end;end;
for I:=0 to High(T.Zones)do Check(T.Zones[I].Index=I,'factory index retained');
if Variant=1then begin Check(T.Zones[0].CenterX=T.Zones[0].SeedX,'regular seed center X restored');Check(T.Zones[0].CenterY=T.Zones[0].SeedY,'regular seed center Y restored');Check(not T.Zones[1].Regular,'nonregular zone retained');end;
end;
var W,V,R,P:Integer;Blocked:Boolean;
begin T:=TComponentTopology.Create;T.Parent:=TParent.Create;StorageModels:=True;StorageHook:=Walk;ComponentModels:=True;
try
for W:=5 to 11 do for V:=0 to 2 do for R:=0 to 2 do for P:=0 to 1 do Scenario(W,W+1,3+W mod 2,R*3,V,P<>0);
ComponentModels:=False;Blocked:=False;try T.NewZone(0,0);except on E:Exception do Blocked:=True;end;Check(Blocked,'native factory CPU facade is opt-in');ComponentModels:=True;
WriteLn('checks ',Checks,' models ',Models);
finally Clear;T.Parent.Free;T.Parent:=nil;T.Free;end;end.

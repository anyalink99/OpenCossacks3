unit C3TopologyComponents;
interface
uses SysUtils,Math,C3TopologyStorage;
type
 TGridSizeView=class Gap004:array[0..7]of Byte;ZoneSize:Integer;end;
 TComponentTopology=class(TTopology)
 procedure Classify(X0,Y0,X1,Y1:Integer);
 procedure SetZone(X,Y,Value:Integer);procedure SetPath(X,Y,Value:Integer);
 function NewZone(X,Y:Single):TZone;
 end;
var ComponentModels:Boolean=False;
implementation
procedure Boundary;begin raise Exception.Create('Retained native component service');end;
procedure TComponentTopology.SetZone(X,Y,Value:Integer);begin if not ComponentModels then Boundary;ZoneMap[X,Y]:=Value;end;
procedure TComponentTopology.SetPath(X,Y,Value:Integer);begin if not ComponentModels then Boundary;PathMap[X,Y]:=Value;end;
function TComponentTopology.NewZone(X,Y:Single):TZone;
var N:Integer;begin if not ComponentModels then Boundary;N:=Length(Zones);SetLength(Zones,N+1);Result:=TZone.Create(Self);Zones[N]:=Result;Result.Index:=N;Result.SeedX:=X;Result.SeedY:=Y;end;
procedure TComponentTopology.Classify(X0,Y0,X1,Y1:Integer);
var Distance,SelectedZone,SelectedPath,MaxI,MaxJ,GridX,GridY,I,J:Integer;FrameReserve0,FrameReserve1,FrameReserve2:Integer;HalfX,HalfY,CX:Integer;FrameReserve3:Single;CY:Integer;NewX,NewY:Single;Changed:Boolean;Z:TZone;
 procedure TryAdjacent(X,Y:Integer);
 begin if Inside(X,Y)and(GetZone(X,Y)>=0)and(GetPath(X,Y)=Distance)and(SelectedZone<0)and(SelectedPath<0)then begin SelectedZone:=GetZone(X,Y);SelectedPath:=GetPath(X,Y)+1;end;end;
begin HalfX:=ZoneSize div 2;HalfY:=TGridSizeView(Self).ZoneSize div 2;MaxI:=Width div ZoneSize;MaxJ:=Height div ZoneSize;
for I:=0 to High(Zones)do begin Z:=Zones[I];if Z.Regular then begin CX:=Floor(2*Z.SeedX+Width/2);CY:=Floor(2*Z.SeedY+Height/2);
if(CX>=X0)and(CX<=X1)and(CY>=Y0)and(CY<=Y1)and not Blocked(CX,CY)and(GetZone(CX,CY)<0)then begin SetZone(CX,CY,I);SetPath(CX,CY,0);Z.CenterX:=Z.SeedX;Z.CenterY:=Z.SeedY;end;end;end;
for J:=0 to MaxJ do for I:=0 to MaxI do begin GridX:=ZoneSize*I+HalfX;GridY:=ZoneSize*J+HalfY;
if(GridX>=X0)and(GridX<=X1)and(GridY>=Y0)and(GridY<=Y1)and not Blocked(GridX,GridY)and(GetZone(GridX,GridY)<0)then begin
NewX:=(ZoneSize/2+ZoneSize*I-Width/2)/2;NewY:=(ZoneSize/2+ZoneSize*J-Height/2)/2;NewZone(NewX,NewY).Regular:=True;SelectedZone:=High(Zones);SetZone(GridX,GridY,SelectedZone);SetPath(GridX,GridY,0);end;end;
Distance:=0;repeat Changed:=False;for I:=X0 to X1 do for J:=Y0 to Y1 do if(GetZone(I,J)<0)and not Blocked(I,J)then begin SelectedZone:=-1;SelectedPath:=-1;TryAdjacent(I-1,J);TryAdjacent(I+1,J);TryAdjacent(I,J-1);TryAdjacent(I,J+1);TryAdjacent(I-1,J-1);TryAdjacent(I-1,J+1);TryAdjacent(I+1,J-1);TryAdjacent(I+1,J+1);if SelectedZone>=0then begin SetZone(I,J,SelectedZone);SetPath(I,J,SelectedPath);Changed:=True;end;end;Inc(Distance);until not Changed or(Distance>MaxRadius);
end;
end.

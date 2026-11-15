unit GroupPaths106;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;
 TPoint=record X,Y:Integer;end;
 TGridMap=class function Cell(const Position:TVector3):TPoint;end;
 TWorld=class Map:TGridMap;function Walkable(X,Y:Integer):Boolean;end;
 TGroup=class;
 TGroupArray=array[0..0]of TGroup;PGroupArray=^TGroupArray;
 TGroups=class Reserved004:Integer;Items:PGroupArray;Count:Integer;procedure Delete(Index:Integer);end;
 TPartition=class procedure Query(List:TGroups;MinX,MinZ,MaxX,MaxZ:Single);end;
 TContext=class function PartitionNative:TPartition;end;
 TGroup=class
  Gap004:array[0..67]of Byte;Position:TVector3;Gap054:array[0..123]of Byte;Area:TGroups;
  Gap0D4:array[0..55]of Byte;World:TWorld;
  procedure WalkablePoint(const Origin,Heading:TVector3;Distance,Step:Single;out Output:TVector3);
  procedure QueryArea(X,Z,Width,Height:Single);
  procedure UpdateNative;
  function PriorityPath(const A,B:TVector3;Priority:Integer;Margin:Single):LongBool;
  procedure ClearArea;
  function ContextNative:TContext;
 end;
function Normalize(const V:TVector3):TVector3;
function Scale(const V:TVector3;Factor:Single):TVector3;
function Add(const A,B:TVector3):TVector3;
function Lerp(const A,B:TVector3;Ratio:Single):TVector3;
function Distance2D(const A,B:TVector3):Single;
function RoundNative(Value:Single):Integer;
implementation
function TGridMap.Cell(const Position:TVector3):TPoint;begin Result.X:=0;end;
function TWorld.Walkable(X,Y:Integer):Boolean;begin Result:=False;end;
procedure TGroups.Delete(Index:Integer);begin end;
procedure TPartition.Query(List:TGroups;MinX,MinZ,MaxX,MaxZ:Single);begin end;
function TContext.PartitionNative:TPartition;begin Result:=nil;end;
procedure TGroup.UpdateNative;begin end;
function TGroup.PriorityPath(const A,B:TVector3;Priority:Integer;Margin:Single):LongBool;begin Result:=False;end;
procedure TGroup.ClearArea;begin end;
function TGroup.ContextNative:TContext;begin Result:=nil;end;
function Normalize(const V:TVector3):TVector3;begin Result[0]:=0;end;
function Scale(const V:TVector3;Factor:Single):TVector3;begin Result[0]:=0;end;
function Add(const A,B:TVector3):TVector3;begin Result[0]:=0;end;
function Lerp(const A,B:TVector3;Ratio:Single):TVector3;begin Result[0]:=0;end;
function Distance2D(const A,B:TVector3):Single;begin Result:=0;end;
function RoundNative(Value:Single):Integer;begin Result:=0;end;
procedure TGroup.WalkablePoint(const Origin,Heading:TVector3;Distance,Step:Single;out Output:TVector3);
var I:Integer;Cell,Previous:TPoint;StartPoint,EndPoint,Current:TVector3;Count:Integer;
begin
 StartPoint:=Add(Origin,Scale(Normalize(Heading),Step/10));
 EndPoint:=Add(StartPoint,Scale(Normalize(Heading),Distance));
 Count:=RoundNative(Distance2D(StartPoint,EndPoint)/Step);Output:=Origin;
 if Count<>0 then begin
  Previous.X:=-1;Previous.Y:=-1;
  for I:=0 to Count do begin
   Current:=Lerp(StartPoint,EndPoint,I/Count);Cell:=World.Map.Cell(Current);
   if(Cell.X<>Previous.X)or(Previous.Y<>Cell.Y)then begin
    if not World.Walkable(Cell.X,Cell.Y)then Exit;
    Previous.X:=Cell.X;Previous.Y:=Cell.Y;
   end;
   Output:=Current;
  end;
 end else begin
  Current:=Lerp(StartPoint,EndPoint,0.5);Cell:=World.Map.Cell(Current);
  if World.Walkable(Cell.X,Cell.Y)then Output:=Current;
 end;
end;
procedure TGroup.QueryArea(X,Z,Width,Height:Single);
var I:Integer;
begin
 ClearArea;ContextNative.PartitionNative.Query(Area,X-Width/2,Z-Height/2,X+Width/2,Z+Height/2);
 for I:=Area.Count-1 downto 0 do if Area.Items^[I]=Self then Area.Delete(I);
end;
end.

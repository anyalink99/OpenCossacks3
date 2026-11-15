unit SpatialDispatch99;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;
 PVector3=^TVector3;
 TContext=packed record Gap000:array[0..7]of Byte;Position:TVector3;Gap014:array[0..76]of Byte;SortMode:Byte;end;
 TChild=class;
 TQueue=class Gap004:array[0..15]of Byte;Reserve:Integer;function Add(Value:TObject):Integer;end;
 TDistanceQueue=class Gap004:array[0..11]of Byte;Capacity:Integer;function Add(Value:Single):Integer;end;
 TPartition=class Gap004:array[0..$14B]of Byte;Frame,Reserved154:Integer;Objects:TQueue;Distances:TDistanceQueue;end;
 TOwner=class
  Gap004:array[0..95]of Byte;Visible:Boolean;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;procedure V44;virtual;abstract;
  function Deferred:Boolean;virtual;abstract;
  function PositionNative:PVector3;
 end;
 TBand=class
  Queue:TQueue;Gap008:array[0..$0B]of Byte;
  Minimum:Single;Gap018:Integer;Maximum,SimpleMinimum,SimpleMaximum:Single;
 end;
 TRenderEvent=procedure(Child:TChild;Distance:Single)of object;
 TRenderer=class
  Gap004:array[0..$0B]of Byte;RenderA,RenderSimple:TRenderEvent;
  function DistanceNative:Single;
  procedure RenderNative(Child:TChild);
 end;
 TChild=class
  Partition:TPartition;Reserved008:Integer;Owner:TOwner;Frame:Integer;
  Gap014:array[0..$3F]of Byte;NearBand,FarBand:TBand;Renderer:TRenderer;Distance:Single;
  procedure PassA(const Context:TContext);
  procedure PassSimple(const Context:TContext);
  procedure PassB(const Context:TContext);
  procedure PassActor(const Context:TContext);
  function DistanceNative(const Position:TVector3):Single;
 end;
 TSector=class Gap004:array[0..$27]of Byte;EnabledCount:Integer;end;
 TSectorArray=array[0..0]of TSector;PSectorArray=^TSectorArray;
 TSectors=class Reserved004:Integer;Items:PSectorArray;Count:Integer;end;
 TCollisionChild=class
  Reserved004:Integer;Sectors:TSectors;Gap00C:array[0..$1B]of Byte;Enabled:Boolean;
  procedure ClearNative;
  procedure SetEnabled(Value:Boolean);
 end;
function DistanceNative(const A,B:TVector3):Single;
implementation
function TOwner.PositionNative:PVector3;begin Result:=nil;end;
function TQueue.Add(Value:TObject):Integer;begin Result:=0;end;
function TDistanceQueue.Add(Value:Single):Integer;begin Result:=0;end;
function TChild.DistanceNative(const Position:TVector3):Single;begin Result:=0;end;
function TRenderer.DistanceNative:Single;begin Result:=0;end;
procedure TRenderer.RenderNative(Child:TChild);begin end;
function DistanceNative(const A,B:TVector3):Single;begin Result:=0;end;
procedure TCollisionChild.ClearNative;begin end;
procedure TChild.PassA(const Context:TContext);
begin
 if Partition.Frame<>Frame then begin
  Distance:=SpatialDispatch99.DistanceNative(Context.Position,Owner.PositionNative^);Frame:=Partition.Frame;
  if(FarBand<>nil)and(Distance>=FarBand.Minimum)then FarBand.Queue.Add(Self)
  else if(NearBand<>nil)and(Distance>=NearBand.Minimum)then begin
   if Distance<NearBand.Maximum then NearBand.Queue.Add(Self);
  end else if Renderer<>nil then Renderer.RenderA(Self,Distance);
 end;
end;
procedure TChild.PassSimple(const Context:TContext);
begin
 if Partition.Frame<>Frame then begin
  Distance:=SpatialDispatch99.DistanceNative(Context.Position,Owner.PositionNative^);Frame:=Partition.Frame;
  if(NearBand<>nil)and(Distance>=NearBand.SimpleMinimum)then begin
   if Distance<NearBand.SimpleMaximum then NearBand.Queue.Add(Self);
  end else if Renderer<>nil then Renderer.RenderSimple(Self,Distance);
 end;
end;
procedure TChild.PassB(const Context:TContext);
begin
 if Partition.Frame<>Frame then begin
  Distance:=0;Frame:=Partition.Frame;
  if(FarBand<>nil)and(Distance>=FarBand.Minimum)then FarBand.Queue.Add(Self)
  else if(NearBand<>nil)and(Distance>=NearBand.Minimum)then begin
   if Distance<NearBand.Maximum then NearBand.Queue.Add(Self);
  end else if Renderer<>nil then Renderer.RenderA(Self,Distance);
 end;
end;
procedure TChild.PassActor(const Context:TContext);
begin
 if Partition.Frame<>Frame then begin
  Distance:=65536;Frame:=Partition.Frame;
  if FarBand<>nil then begin Distance:=FarBand.Minimum;FarBand.Queue.Add(Self);end
  else if NearBand<>nil then begin Distance:=NearBand.Minimum;NearBand.Queue.Add(Self);end
  else if Renderer<>nil then begin Distance:=Renderer.DistanceNative;Renderer.RenderNative(Self);end;
 end;
end;
procedure TCollisionChild.SetEnabled(Value:Boolean);
var I:Integer;
begin
 if Value<>Enabled then begin
  if not Value then ClearNative;
  for I:=Sectors.Count-1 downto 0 do with Sectors.Items^[I]do
   if Value then Inc(EnabledCount)else if EnabledCount>0 then Dec(EnabledCount);
  Enabled:=Value;
 end;
end;
end.

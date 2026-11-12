unit SpatialDistance91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,SpatialPasses91;
type
 PVector3=^TVector3;
 TDistanceChild91=class;
 TDistancePartition91=class;
 TDistanceOwner91=class(TObject)
  Gap004:array[0..95]of Byte;Visible:Boolean;
  function Position:PVector3;
 end;
 TDistanceObjects91=class(TObject)
  function Add(Value:TDistanceChild91):Integer;
 end;
 TDistanceQueue91=class(TObject)
  Objects:TDistanceObjects91;Gap008:array[0..11]of Byte;NearLimit:Single;Gap018:Integer;FarLimit:Single;
 end;
 TDistanceEvent91=procedure(Child:TDistanceChild91;Distance:Single)of object;
 TDistanceCallback91=class(TObject)
  Gap004:array[0..11]of Byte;Notify:TDistanceEvent91;
 end;
 TDistanceChild91=class(TObject)
  Partition:TDistancePartition91;Reserved008:Integer;Owner:TDistanceOwner91;Visit:Integer;
  Gap014:array[0..63]of Byte;Middle,Near:TDistanceQueue91;Callback:TDistanceCallback91;Distance:Single;
 end;
 TDistanceItems91=array[0..0]of TDistanceChild91;
 PDistanceItems91=^TDistanceItems91;
 TDistanceList91=class(TObject)
  Reserved:Integer;Items:PDistanceItems91;Count:Integer;
 end;
 TDistancePartition91=class(TObject)
  Gap004:array[0..167]of Byte;Width,Height:Single;Gap0B4:array[0..15]of Byte;Outside:TDistanceList91;
  Gap0C8:array[0..135]of Byte;Visit:Integer;
 end;
 TDistanceSector91=class(TDistanceList91)
  Gap010:array[0..11]of Byte;Partition:TDistancePartition91;
 end;
function SquaredDistance91(const A,B:TVector3):Single;
procedure CollectSectorDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
procedure CollectOtherDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
procedure CollectOutsideDistances91(World:TDistancePartition91;const Context:TSpatialPassContext91);
procedure CollectBorderDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
implementation
function TDistanceOwner91.Position:PVector3;begin raise Exception.Create('Native owner position boundary');end;
function TDistanceObjects91.Add(Value:TDistanceChild91):Integer;begin raise Exception.Create('Native distance queue append boundary');end;
function SquaredDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Native squared distance boundary');end;
procedure CollectSectorDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
var I:Integer;Child:TDistanceChild91;
begin
 if Sector.Count<>0 then for I:=Sector.Count-1 downto 0 do begin
  Child:=Sector.Items^[I];
  with Child do
   if(Sector.Partition.Visit<>Visit)and Owner.Visible then
   begin
    Distance:=SquaredDistance91(Context.Position,Owner.Position^);
    Visit:=Partition.Visit;

    if(Near<>nil)and(Distance>=Near.NearLimit)then Near.Objects.Add(Child)
    else if(Middle<>nil)and(Distance>=Middle.NearLimit)then begin
     if Distance<Middle.FarLimit then Middle.Objects.Add(Child);
    end else if Callback<>nil then Callback.Notify(Child,Distance);
   end;
 end;
end;
procedure CollectOtherDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
var I:Integer;Child:TDistanceChild91;
begin
 if Sector.Count<>0 then for I:=Sector.Count-1 downto 0 do begin
  Child:=Sector.Items^[I];
  with Child do
   if(Sector.Partition.Visit<>Visit)and Owner.Visible and not(TObject(Owner)is TGameObjectView)then
   begin
    Distance:=SquaredDistance91(Context.Position,Owner.Position^);
    Visit:=Partition.Visit;

    if(Near<>nil)and(Distance>=Near.NearLimit)then Near.Objects.Add(Child)
    else if(Middle<>nil)and(Distance>=Middle.NearLimit)then begin
     if Distance<Middle.FarLimit then Middle.Objects.Add(Child);
    end else if Callback<>nil then Callback.Notify(Child,Distance);
   end;
 end;
end;
procedure CollectOutsideDistances91(World:TDistancePartition91;const Context:TSpatialPassContext91);
var I:Integer;Child:TDistanceChild91;
begin
 for I:=World.Outside.Count-1 downto 0 do begin
  Child:=World.Outside.Items^[I];
  with Child do
   if(World.Visit<>Visit)and Owner.Visible then
   begin
    Distance:=SquaredDistance91(Context.Position,Owner.Position^);
    Visit:=World.Visit;

    if(Near<>nil)and(Distance>=Near.NearLimit)then Near.Objects.Add(Child)
    else if(Middle<>nil)and(Distance>=Middle.NearLimit)then begin
     if Distance<Middle.FarLimit then Middle.Objects.Add(Child);
    end else if Callback<>nil then Callback.Notify(Child,Distance);
   end;
 end;
end;
procedure CollectBorderDistances91(Sector:TDistanceSector91;const Context:TSpatialPassContext91);
var I:Integer;Child:TDistanceChild91;X,Z:Single;
begin
 if Sector.Count<>0 then for I:=Sector.Count-1 downto 0 do begin
  Child:=Sector.Items^[I];
  with Child do
   if(Sector.Partition.Visit>Visit)and Owner.Visible then
   begin
    Distance:=SquaredDistance91(Context.Position,Owner.Position^);
    X:=Owner.Position^.X;Z:=Owner.Position^.Z;
    if(X<-Partition.Width*0.5)or(X>Partition.Width*0.5)or(Z<-Partition.Height*0.5)or(Z>Partition.Height*0.5)then Visit:=Partition.Visit+1
    else Visit:=Partition.Visit;

    if(Near<>nil)and(Distance>=Near.NearLimit)then Near.Objects.Add(Child)
    else if(Middle<>nil)and(Distance>=Middle.NearLimit)then begin
     if Distance<Middle.FarLimit then Middle.Objects.Add(Child);
    end else if Callback<>nil then Callback.Notify(Child,Distance);
   end;
 end;
end;
end.

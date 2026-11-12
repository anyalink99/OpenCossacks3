unit SpatialPasses91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TSpatialPassContext91=packed record Gap000:array[0..7]of Byte;Position:TVector3;Gap014:array[0..76]of Byte;SortMode:Byte;end;
 TSpatialPassOwner91=class(TObject)
  Gap004:array[0..95]of Byte;Visible:Boolean;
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
  function Deferred:Boolean;virtual;abstract;
  function NativeDistance(const Position:TVector3):Single;
 end;
 TSpatialPassChild91=class(TObject)
  Gap004:array[0..7]of Byte;Owner:TSpatialPassOwner91;
  procedure PassA(const Context:TSpatialPassContext91);
  procedure PassB(const Context:TSpatialPassContext91);
  procedure PassSimple(const Context:TSpatialPassContext91);
  procedure PassActor(const Context:TSpatialPassContext91);
  function Distance(const Position:TVector3):Single;
 end;
 TSpatialPassChildren91=array[0..0]of TSpatialPassChild91;
 PSpatialPassChildren91=^TSpatialPassChildren91;
 TSpatialPassObjects91=class(TObject)
  Gap004:array[0..15]of Byte;Reserve:Integer;
  function Add(Value:TObject):Integer;
 end;
 TSpatialPassDistances91=class(TObject)
  Gap004:array[0..11]of Byte;Capacity:Integer;
  function Add(Value:Single):Integer;
 end;
 TSpatialPassPartition91=class(TObject)
  Gap004:array[0..339]of Byte;Objects:TSpatialPassObjects91;Distances:TSpatialPassDistances91;
 end;
 TSpatialPasses91=class(TObject)
  Reserved004:Integer;Items:PSpatialPassChildren91;Count:Integer;Gap010:array[0..11]of Byte;Partition:TSpatialPassPartition91;
  procedure ProcessSimple(const Context:TSpatialPassContext91);
 end;
procedure ProcessActors(Sector:TSpatialPasses91;const Context:TSpatialPassContext91);
procedure ProcessOthers(Sector:TSpatialPasses91;const Context:TSpatialPassContext91);
implementation
function TSpatialPassOwner91.NativeDistance(const Position:TVector3):Single;begin raise Exception.Create('Native owner distance boundary');end;
procedure TSpatialPassChild91.PassA(const Context:TSpatialPassContext91);begin raise Exception.Create('Native child pass A boundary');end;
procedure TSpatialPassChild91.PassB(const Context:TSpatialPassContext91);begin raise Exception.Create('Native child pass B boundary');end;
procedure TSpatialPassChild91.PassSimple(const Context:TSpatialPassContext91);begin raise Exception.Create('Native child simple pass boundary');end;
procedure TSpatialPassChild91.PassActor(const Context:TSpatialPassContext91);begin raise Exception.Create('Native actor pass boundary');end;
function TSpatialPassObjects91.Add(Value:TObject):Integer;begin raise Exception.Create('Native object queue append boundary');end;
function TSpatialPassDistances91.Add(Value:Single):Integer;begin raise Exception.Create('Native distance queue append boundary');end;
function TSpatialPassChild91.Distance(const Position:TVector3):Single;begin Result:=Owner.NativeDistance(Position);end;
procedure TSpatialPasses91.ProcessSimple(const Context:TSpatialPassContext91);
var I:Integer;
begin
 if Count<>0 then for I:=Count-1 downto 0 do with Items^[I]do
  if Owner.Visible then PassSimple(Context);
end;
procedure ProcessActors(Sector:TSpatialPasses91;const Context:TSpatialPassContext91);
var I:Integer;
begin
 if Sector.Count<>0 then for I:=Sector.Count-1 downto 0 do with Sector.Items^[I]do
  if Owner.Visible and(TObject(Owner)is TGameObjectView)then PassActor(Context);
end;
procedure ProcessOthers(Sector:TSpatialPasses91;const Context:TSpatialPassContext91);
var I:Integer;
begin
 if Sector.Count<>0 then for I:=Sector.Count-1 downto 0 do with Sector.Items^[I]do
  if Owner.Visible and not(TObject(Owner)is TGameObjectView)then PassB(Context);
end;
end.

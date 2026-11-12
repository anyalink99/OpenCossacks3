unit SpatialOptions91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,SpatialQuery91;
type
 TSpatialOptionsChild91=class;
 TSpatialInvalidation91=procedure(Child:TSpatialOptionsChild91;OldLeft,OldTop,OldRight,OldBottom:Integer)of object;
 TSpatialOption91=(soCustomBox,soCameraCollision,soBypassCull,soCustomTransform);
 TSpatialOptions91=set of TSpatialOption91;
 TOptionSector91=class(TObject)Gap004:array[0..39]of Byte;EnabledCount,Weight:Integer;end;
 TOptionSectorItems91=array[0..0]of TOptionSector91;
 POptionSectorItems91=^TOptionSectorItems91;
 TOptionSectors91=class(TObject)Reserved:Integer;Items:POptionSectorItems91;Count:Integer;end;
 TOptionObjects91=class(TObject)
  function Add(Value:TObject):Integer;
  function Remove(Value:TObject):Integer;
 end;
 TOptionPartition91=class(TObject)Gap004:array[0..191]of Byte;Outside:TOptionObjects91;
 Gap0C8:array[0..191]of Byte;OnChange:TSpatialInvalidation91;
 procedure Left(First,Second:TObject);
 end;
 TSpatialOptionsChild91=class(TObject)
  Partition:TOptionPartition91;Sectors:TOptionSectors91;Owner:TObject;
  Gap010:array[0..7]of Byte;CellLeft,CellTop,CellRight,CellBottom:Integer;Enabled:Boolean;Gap029:array[0..2]of Byte;Contacts:TOptionObjects91;
  Mode,DataKind,Space:Byte;Gap033:array[0..24]of Byte;Radius:Single;
  Gap050:array[0..39]of Byte;Order:Integer;Flags:TSpatialOptions91;
  procedure RemoveSector(Sector:TOptionSector91;Notify:Boolean);
  procedure ClearContacts;
  function ContactCount:Integer;
  function ContactItem(Index:Integer):TSpatialOptionsChild91;
  procedure RemoveContact(Value:TSpatialOptionsChild91);
  procedure UpdateLinks;
  procedure RefreshMembership;
  procedure Invalidate(Value:Boolean);
  procedure SetEnabled(Value:Boolean);
  procedure SetMode(Value:Byte);
  procedure SetDataKind(Value:Byte);
  procedure SetSpace(Value:Byte);
  procedure SetRadius(Value:Single);
  procedure SetCustomBox(Value:Boolean);
  procedure SetCustomBoxAndRefresh(Value:Boolean);
  procedure SetCameraCollision(Value:Boolean);
  function CameraCollision:Boolean;
  procedure SetBypassCull(Value:Boolean);
  procedure SetCustomTransform(Value:Boolean);
 end;
implementation
procedure TOptionPartition91.Left(First,Second:TObject);begin raise Exception.Create('Native spatial contact leave boundary');end;
procedure TSpatialOptionsChild91.RemoveSector(Sector:TOptionSector91;Notify:Boolean);begin raise Exception.Create('Native sector unlink boundary');end;
function TOptionObjects91.Add(Value:TObject):Integer;begin raise Exception.Create('Native outside list append boundary');end;
function TOptionObjects91.Remove(Value:TObject):Integer;begin raise Exception.Create('Native outside list removal boundary');end;
function TSpatialOptionsChild91.ContactCount:Integer;begin raise Exception.Create('Native contact count boundary');end;
function TSpatialOptionsChild91.ContactItem(Index:Integer):TSpatialOptionsChild91;begin raise Exception.Create('Native contact item boundary');end;
procedure TSpatialOptionsChild91.RemoveContact(Value:TSpatialOptionsChild91);
begin
 if Contacts.Remove(Value)>=0 then begin
  Value.Contacts.Remove(Self);
  if Value.Order>Order then Partition.Left(Value.Owner,Owner)
  else Partition.Left(Owner,Value.Owner);
 end;
end;
procedure TSpatialOptionsChild91.UpdateLinks;begin raise Exception.Create('Native contact link refresh boundary');end;
procedure TSpatialOptionsChild91.RefreshMembership;begin raise Exception.Create('Native spatial membership refresh boundary');end;
procedure TSpatialOptionsChild91.Invalidate(Value:Boolean);
var OldLeft,OldTop,OldRight,OldBottom,I,Sum:Integer;Sector:TOptionSector91;
begin
 OldLeft:=CellLeft;OldTop:=CellTop;OldRight:=CellRight;OldBottom:=CellBottom;
 CellLeft:=1;CellTop:=1;CellRight:=-1;CellBottom:=-1;
 Sum:=0;
 for I:=Sectors.Count-1 downto 0 do begin
  Sector:=Sectors.Items^[I];Inc(Sum,Sector.Weight);RemoveSector(Sector,Value);
 end;
 if(Sum>0)and Assigned(Partition.OnChange)then Partition.OnChange(Self,OldLeft,OldTop,OldRight,OldBottom);
end;
procedure TSpatialOptionsChild91.ClearContacts;
var I:Integer;
begin for I:=ContactCount-1 downto 0 do RemoveContact(ContactItem(I));end;
procedure TSpatialOptionsChild91.SetEnabled(Value:Boolean);
var I:Integer;
begin
 if Value<>Enabled then begin
  ClearContacts;
  for I:=Sectors.Count-1 downto 0 do with Sectors.Items^[I]do
   if Value then Inc(EnabledCount)
   else if EnabledCount>0 then Dec(EnabledCount);
  Enabled:=Value;if Enabled then UpdateLinks;
 end;
end;
procedure TSpatialOptionsChild91.SetMode(Value:Byte);
begin if Value<>Mode then begin ClearContacts;Mode:=Value;if Enabled then UpdateLinks;end;end;
procedure TSpatialOptionsChild91.SetDataKind(Value:Byte);
begin if Value<>DataKind then begin ClearContacts;DataKind:=Value;if Enabled then UpdateLinks;end;end;
procedure TSpatialOptionsChild91.SetSpace(Value:Byte);
begin if Value<>Space then begin ClearContacts;Space:=Value;if Enabled then UpdateLinks;end;end;
procedure TSpatialOptionsChild91.SetRadius(Value:Single);
begin if Value<>Radius then begin ClearContacts;Radius:=Value;if Enabled and(DataKind=1)and(Mode=1)then UpdateLinks;end;end;
procedure TSpatialOptionsChild91.SetCustomBox(Value:Boolean);
begin if Value<>(soCustomBox in Flags)then if Value then Include(Flags,soCustomBox)else Exclude(Flags,soCustomBox);end;
procedure TSpatialOptionsChild91.SetCustomBoxAndRefresh(Value:Boolean);
begin if Value<>(soCustomBox in Flags)then begin
 if Value then Include(Flags,soCustomBox)else Exclude(Flags,soCustomBox);
 Invalidate(True);RefreshMembership;
end;end;
procedure TSpatialOptionsChild91.SetCameraCollision(Value:Boolean);
begin if Value then Include(Flags,soCameraCollision)else Exclude(Flags,soCameraCollision);end;
function TSpatialOptionsChild91.CameraCollision:Boolean;
begin Result:=soCameraCollision in Flags;end;
procedure TSpatialOptionsChild91.SetBypassCull(Value:Boolean);
begin if Value<>(soBypassCull in Flags)then
 if Value then begin Include(Flags,soBypassCull);Partition.Outside.Add(Self);end
 else begin Exclude(Flags,soBypassCull);Partition.Outside.Remove(Self);end;
end;
procedure TSpatialOptionsChild91.SetCustomTransform(Value:Boolean);
begin if Value<>(soCustomTransform in Flags)then if Value then Include(Flags,soCustomTransform)else Exclude(Flags,soCustomTransform);end;
end.

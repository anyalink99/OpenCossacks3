unit PfxSources98;
interface
uses Classes,PfxBindings98,PfxExtended98,PfxEffects98;
type
 TSourceBackend98=class
  procedure Slot0;virtual;procedure Slot1;virtual;procedure Slot2;virtual;
  procedure SetNameNative(const Value:AnsiString);virtual;
  procedure Assign1Native(Value:TSourceBackend98);
  procedure Assign4Native(Value:TSourceBackend98);
  procedure Assign5Native(Value:TSourceBackend98);
  procedure Assign6Native(Value:TSourceBackend98);
  procedure Assign7Native(Value:TSourceBackend98);
  procedure Assign8Native(Value:TSourceBackend98);
  procedure Assign9Native(Value:TSourceBackend98);
 end;
 TPfxSourceItem98=class(TCollectionItem) public
  SourceID:Integer;SourceName,ManagerName:AnsiString;
  Source1,Source2,Source3,Source4,Source5,Source6,Source7,Source8,Source9:TSourceBackend98;
  procedure SetSourceName(const Value:AnsiString);
  function CreateEffect(Owner:TObject;const Key:AnsiString):TEffect98;
  procedure ApplyNative(Value:TEffect98);
  procedure SetSource1(Value:TSourceBackend98);
  procedure SetSource4(Value:TSourceBackend98);
  procedure SetSource5(Value:TSourceBackend98);
  procedure SetSource6(Value:TSourceBackend98);
  procedure SetSource7(Value:TSourceBackend98);
  procedure SetSource8(Value:TSourceBackend98);
  procedure SetSource9(Value:TSourceBackend98);
 end;
 TPfxSourceCollection98=class(TCollection) public
  Managers:TPfxCollectionExtra;
  function ItemAt(Index:Integer):TPfxSourceItem98;
  function FindNative(Name:AnsiString):TPfxSourceItem98;
  function CreateEffect(Owner:TObject;const Name,Key:AnsiString):TEffect98;
 end;
implementation
procedure TSourceBackend98.Slot0;begin end;
procedure TSourceBackend98.Slot1;begin end;
procedure TSourceBackend98.Slot2;begin end;
procedure TSourceBackend98.SetNameNative(const Value:AnsiString);begin end;
procedure TPfxSourceItem98.ApplyNative(Value:TEffect98);begin end;
function TPfxSourceCollection98.FindNative(Name:AnsiString):TPfxSourceItem98;begin Result:=nil;end;
procedure TSourceBackend98.Assign1Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource1(Value:TSourceBackend98);begin if Value<>nil then Source1.Assign1Native(Value);end;
procedure TSourceBackend98.Assign4Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource4(Value:TSourceBackend98);begin if Value<>nil then Source4.Assign4Native(Value);end;
procedure TSourceBackend98.Assign5Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource5(Value:TSourceBackend98);begin if Value<>nil then Source5.Assign5Native(Value);end;
procedure TSourceBackend98.Assign6Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource6(Value:TSourceBackend98);begin if Value<>nil then Source6.Assign6Native(Value);end;
procedure TSourceBackend98.Assign7Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource7(Value:TSourceBackend98);begin if Value<>nil then Source7.Assign7Native(Value);end;
procedure TSourceBackend98.Assign8Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource8(Value:TSourceBackend98);begin if Value<>nil then Source8.Assign8Native(Value);end;
procedure TSourceBackend98.Assign9Native(Value:TSourceBackend98);begin end;
procedure TPfxSourceItem98.SetSource9(Value:TSourceBackend98);begin if Value<>nil then Source9.Assign9Native(Value);end;
procedure TPfxSourceItem98.SetSourceName(const Value:AnsiString);begin
Source1.SetNameNative(Value);
Source2.SetNameNative(Value);
Source3.SetNameNative(Value);
Source4.SetNameNative(Value);
Source4.SetNameNative(Value);
Source5.SetNameNative(Value);
Source5.SetNameNative(Value);
Source6.SetNameNative(Value);
Source7.SetNameNative(Value);
Source8.SetNameNative(Value);
Source9.SetNameNative(Value);
SourceName:=Value;end;
function TPfxSourceItem98.CreateEffect(Owner:TObject;const Key:AnsiString):TEffect98;
var Item:TPfxItemExtra;
begin Item:=TPfxSourceCollection98(Collection).Managers.FindNative(ManagerName);
if (Item<>nil)and(Item.Kind=1)then Result:=Create1(Owner,Key)
else if (Item<>nil)and(Item.Kind=2)then Result:=Create2(Owner,Key)
else if (Item<>nil)and(Item.Kind=3)then Result:=Find3(Owner,Key)
else if (Item<>nil)and(Item.Kind=4)then Result:=Create4(Owner,Key)
else if (Item<>nil)and(Item.Kind=5)then Result:=Create5(Owner,Key)
else if (Item<>nil)and(Item.Kind=6)then Result:=Create6(Owner,Key)
else if (Item<>nil)and(Item.Kind=7)then Result:=Create7(Owner,Key)
else if (Item<>nil)and(Item.Kind=8)then Result:=Create8(Owner,Key)
else if (Item<>nil)and(Item.Kind=9)then Result:=Create9(Owner,Key)
else Result:=nil;
if Result<>nil then ApplyNative(Result);end;
function TPfxSourceCollection98.ItemAt(Index:Integer):TPfxSourceItem98;begin if(Index>=0)and(Index<Count)then Result:=TPfxSourceItem98(Items[Index])else Result:=nil;end;
function TPfxSourceCollection98.CreateEffect(Owner:TObject;const Name,Key:AnsiString):TEffect98;
var Item:TPfxSourceItem98;
begin if(Owner<>nil)and(Managers<>nil)and(Managers.Active<>0)then Item:=FindNative(Name)else Item:=nil;
if Item<>nil then Result:=Item.CreateEffect(Owner,Key)else Result:=nil;end;
end.

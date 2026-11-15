unit PfxExtended98;
interface
uses Classes,PfxBindings98;
type
 TName1View98=class private Pad004:array[0..83]of Byte;public Name:AnsiString;end;
 TName2View98=class private Pad004:array[0..123]of Byte;public Name:AnsiString;end;
 TName3View98=class private Pad004:array[0..235]of Byte;public Name:AnsiString;end;
 TName4View98=class private Pad004:array[0..67]of Byte;public Name:AnsiString;end;
 TName5View98=class private Pad004:array[0..55]of Byte;public Name:AnsiString;end;
 TName6View98=class private Pad004:array[0..55]of Byte;public Name:AnsiString;end;
 TName7View98=class private Pad004:array[0..55]of Byte;public Name:AnsiString;end;
 TName8View98=class private Pad004:array[0..55]of Byte;public Name:AnsiString;end;
 TName9View98=class private Pad004:array[0..55]of Byte;public Name:AnsiString;end;
 TPfxBackendExtra=class(TPfxBackendView)
  procedure InvokeNative;
  procedure Resource3(Value:Pointer);
  procedure Resource1(Value:Pointer);
  procedure Resource5(Value:Pointer);
  procedure Resource6(Value:Pointer);
  procedure Resource8(Value:Pointer);
  procedure Resource9(Value:Pointer);
 end;
 TCallbackView98=class private Pad004:array[0..$5B]of Byte;public Callback:TNotifyEvent;end;
 TResourceOwner98=class private Pad004:array[0..$33]of Byte;public Resource:Pointer;end;
 TPfxItemExtra=class(TPfxItemView)
  function Kind:Byte;
  procedure SetNameValue(const Value:AnsiString);
  procedure InvokeType3;
  procedure SetResource(Value:Pointer);
  procedure SetCallback(Value:TNotifyEvent);
 end;
 TPfxCollectionExtra=class(TPfxCollectionView)
 public ResourceOwner:TResourceOwner98;Callback:TNotifyEvent;
  function FindNative(const Name:AnsiString):TPfxItemExtra;
  procedure InvokeReverse;
  function GetResource:Pointer;
  procedure SetResourceOwner(Value:TResourceOwner98);
  procedure SetCallback(Value:TNotifyEvent);
  function HasKind2(const Name:AnsiString):Boolean;
  function HasKind3(const Name:AnsiString):Boolean;
  function HasKind4(const Name:AnsiString):Boolean;
  function HasKind5(const Name:AnsiString):Boolean;
  function HasKind6(const Name:AnsiString):Boolean;
  function HasKind7(const Name:AnsiString):Boolean;
  function HasKind8(const Name:AnsiString):Boolean;
  function HasKind9(const Name:AnsiString):Boolean;
 end;
implementation
procedure TPfxBackendExtra.InvokeNative;begin end;
procedure TPfxBackendExtra.Resource3(Value:Pointer);begin end;
procedure TPfxBackendExtra.Resource1(Value:Pointer);begin end;
procedure TPfxBackendExtra.Resource5(Value:Pointer);begin end;
procedure TPfxBackendExtra.Resource6(Value:Pointer);begin end;
procedure TPfxBackendExtra.Resource8(Value:Pointer);begin end;
procedure TPfxBackendExtra.Resource9(Value:Pointer);begin end;
function TPfxCollectionExtra.FindNative(const Name:AnsiString):TPfxItemExtra;begin Result:=nil;end;
function TPfxItemExtra.Kind:Byte;begin Result:=KindNative;end;
procedure TPfxItemExtra.SetNameValue(const Value:AnsiString);
begin Name:=Value;
 if Kind=1 then TName1View98(Backend).Name:=Value
 else if Kind=2 then TName2View98(Backend).Name:=Value
 else if Kind=3 then TName3View98(Backend).Name:=Value
 else if Kind=4 then TName4View98(Backend).Name:=Value
 else if Kind=5 then TName5View98(Backend).Name:=Value
 else if Kind=6 then TName6View98(Backend).Name:=Value
 else if Kind=7 then TName7View98(Backend).Name:=Value
 else if Kind=8 then TName8View98(Backend).Name:=Value
 else if Kind=9 then TName9View98(Backend).Name:=Value
;end;
procedure TPfxItemExtra.InvokeType3;
begin if Kind=3 then TPfxBackendExtra(Backend).InvokeNative;end;
procedure TPfxItemExtra.SetResource(Value:Pointer);
begin
 if Kind=3 then TPfxBackendExtra(Backend).Resource3(Value)
 else if Kind=1 then TPfxBackendExtra(Backend).Resource1(Value)
 else if Kind=5 then TPfxBackendExtra(Backend).Resource5(Value)
 else if Kind=6 then TPfxBackendExtra(Backend).Resource6(Value)
 else if Kind=8 then TPfxBackendExtra(Backend).Resource8(Value)
 else if Kind=9 then TPfxBackendExtra(Backend).Resource9(Value)
;end;
procedure TPfxItemExtra.SetCallback(Value:TNotifyEvent);
begin if Kind=3 then TCallbackView98(Backend).Callback:=Value;end;
procedure TPfxCollectionExtra.InvokeReverse;
var I:Integer;
begin for I:=Count-1 downto 0 do TPfxItemExtra(ItemAt(I)).InvokeType3;end;
function TPfxCollectionExtra.GetResource:Pointer;
begin if ResourceOwner<>nil then Result:=ResourceOwner.Resource else Result:=nil;end;
procedure TPfxCollectionExtra.SetResourceOwner(Value:TResourceOwner98);
var I:Integer;
begin if Value<>ResourceOwner then begin ResourceOwner:=Value;for I:=0 to Count-1 do TPfxItemExtra(ItemAt(I)).SetResource(GetResource);end;end;
procedure TPfxCollectionExtra.SetCallback(Value:TNotifyEvent);
var I:Integer;
begin if TMethod(Value).Code<>TMethod(Callback).Code then begin Callback:=Value;for I:=0 to Count-1 do TPfxItemExtra(ItemAt(I)).SetCallback(Value);end;end;
function TPfxCollectionExtra.HasKind2(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>2)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind3(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>3)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind4(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>4)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind5(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>5)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind6(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>6)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind7(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>7)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind8(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>8)then Result:=False else Result:=True;end;
function TPfxCollectionExtra.HasKind9(const Name:AnsiString):Boolean;
var Item:TPfxItemExtra;
begin Item:=FindNative(Name);if(Item=nil)or(Item.Kind<>9)then Result:=False else Result:=True;end;
end.

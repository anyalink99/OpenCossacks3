unit ScriptAttachments91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,Classes;
type
 TAttachmentItem91=class;
 TAttachmentClass91=class of TAttachmentItem91;
 TAttachmentItem91=class(TObject)
  Owner:TObject;Name:AnsiString;
  procedure Slot00;virtual;abstract;
  procedure Slot04;virtual;abstract;
  procedure Slot08;virtual;abstract;
  procedure SetName(const Value:AnsiString);virtual;abstract;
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
  procedure Slot48;virtual;abstract;
  procedure Slot4C;virtual;abstract;
  procedure Slot50;virtual;abstract;
  procedure Slot54;virtual;abstract;
  procedure Slot58;virtual;abstract;
  procedure Slot5C;virtual;abstract;
  procedure Slot60;virtual;abstract;
  procedure Slot64;virtual;abstract;
  procedure AttachScript(Value:TObject);virtual;abstract;
  procedure Slot6C;virtual;abstract;
  procedure Ready;virtual;abstract;
 end;
 { Storage-only native method pair; this no-argument facade must never invoke the native callback. }
 TOpaqueCallbackPair91=procedure of object;
 TAttachmentRay91=class(TAttachmentItem91)Gap00C:array[0..11]of Byte;OnRayCast:TOpaqueCallbackPair91;end;
 TAttachmentList91=class(TObject)
  procedure Slot00;virtual;abstract;
  procedure Slot04;virtual;abstract;
  procedure Slot08;virtual;abstract;
  procedure Slot0C;virtual;abstract;
  procedure Slot10;virtual;abstract;
  procedure Slot14;virtual;abstract;
  function CanAdd(Value:TAttachmentClass91):Boolean;virtual;abstract;
  function FindClass(Value:TAttachmentClass91):TAttachmentItem91;
  function Request(Value:TAttachmentClass91):TAttachmentItem91;
  function Append(Value:TAttachmentClass91):TAttachmentItem91;
  function FindKey(const Key:AnsiString;Value:TAttachmentClass91):Integer;
  function BehaviourItem(Index:Integer):TAttachmentItem91;
  function EffectItem(Index:Integer):TAttachmentItem91;
 end;
 TAttachmentOwner91=class(TObject)
  function Behaviours:TAttachmentList91;
  function Effects:TAttachmentList91;
 end;
 TAttachmentWorld91=class(TObject)procedure NativeRayCast;end;
 TAttachmentContext91=class(TObject)
  Gap004:array[0..71]of Byte;World:TAttachmentWorld91;Gap050:array[0..35]of Byte;Script:TObject;
  function Resolve(Handle:Integer):TAttachmentOwner91;
 end;
function AttachmentContext91:TAttachmentContext91;
function AttachmentBase91(Handle:Integer):TAttachmentOwner91;
function AttachmentClass91(const Name:AnsiString):TAttachmentClass91;
function BehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
function BaseObjectBehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
function EffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
function EffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
function BaseObjectEffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
function BaseObjectEffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
implementation
function TAttachmentList91.FindClass(Value:TAttachmentClass91):TAttachmentItem91;begin raise Exception.Create('Native class lookup');end;
function TAttachmentList91.Request(Value:TAttachmentClass91):TAttachmentItem91;begin raise Exception.Create('Native class request');end;
function TAttachmentList91.Append(Value:TAttachmentClass91):TAttachmentItem91;begin raise Exception.Create('Native append');end;
function TAttachmentList91.FindKey(const Key:AnsiString;Value:TAttachmentClass91):Integer;begin raise Exception.Create('Native keyed lookup');end;
function TAttachmentList91.BehaviourItem(Index:Integer):TAttachmentItem91;begin raise Exception.Create('Native behaviour item');end;
function TAttachmentList91.EffectItem(Index:Integer):TAttachmentItem91;begin raise Exception.Create('Native effect item');end;
function TAttachmentOwner91.Behaviours:TAttachmentList91;begin raise Exception.Create('Native behaviours');end;
function TAttachmentOwner91.Effects:TAttachmentList91;begin raise Exception.Create('Native effects');end;
procedure TAttachmentWorld91.NativeRayCast;begin raise Exception.Create('Opaque native callback code address, never called as a Pascal no-argument method');end;
function TAttachmentContext91.Resolve(Handle:Integer):TAttachmentOwner91;begin raise Exception.Create('Native owner resolution');end;
function AttachmentContext91:TAttachmentContext91;begin raise Exception.Create('Native context');end;
function AttachmentBase91(Handle:Integer):TAttachmentOwner91;begin raise Exception.Create('Native base object');end;
function AttachmentClass91(const Name:AnsiString):TAttachmentClass91;begin raise Exception.Create('Native class registry');end;
function BehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;Index:Integer;
begin
 Item:=nil;Target:=AttachmentContext91.Resolve(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Key=''then Item:=Target.Behaviours.Request(Kind)
   else begin
    Index:=Target.Behaviours.FindKey(Key,Kind);
    if Index>=0 then Item:=Target.Behaviours.BehaviourItem(Index)
    else if Target.Behaviours.CanAdd(Kind)then begin
     Item:=Target.Behaviours.Append(Kind);
     if Item<>nil then Item.SetName(Key);
    end;
   end;
   if Item<>nil then begin
   if Item is TAttachmentRay91 then begin
    TAttachmentRay91(Item).OnRayCast:=AttachmentContext91.World.NativeRayCast;
   end;
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
function BaseObjectBehaviourCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;Index:Integer;
begin
 Item:=nil;Target:=AttachmentBase91(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Key=''then Item:=Target.Behaviours.Request(Kind)
   else begin
    Index:=Target.Behaviours.FindKey(Key,Kind);
    if Index>=0 then Item:=Target.Behaviours.BehaviourItem(Index)
    else if Target.Behaviours.CanAdd(Kind)then begin
     Item:=Target.Behaviours.Append(Kind);
     if Item<>nil then Item.SetName(Key);
    end;
   end;
   if Item<>nil then begin
   if Item is TAttachmentRay91 then begin
    TAttachmentRay91(Item).OnRayCast:=AttachmentContext91.World.NativeRayCast;
   end;
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
function EffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;
begin
 Item:=nil;Target:=AttachmentContext91.Resolve(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Reuse then Item:=Target.Effects.Request(Kind)
   else if Target.Effects.CanAdd(Kind)then Item:=Target.Effects.Append(Kind);
   if Item<>nil then begin
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
function EffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;Index:Integer;
begin
 Item:=nil;Target:=AttachmentContext91.Resolve(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Key=''then Item:=Target.Effects.Request(Kind)
   else begin
    Index:=Target.Effects.FindKey(Key,Kind);
    if Index>=0 then Item:=Target.Effects.EffectItem(Index)
    else if Target.Effects.CanAdd(Kind)then begin
     Item:=Target.Effects.Append(Kind);
     if Item<>nil then Item.SetName(Key);
    end;
   end;
   if Item<>nil then begin
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
function BaseObjectEffectCreate(Handle:Integer;const ClassName:AnsiString;Reuse,Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;
begin
 Item:=nil;Target:=AttachmentBase91(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Reuse then Item:=Target.Effects.Request(Kind)
   else if Target.Effects.CanAdd(Kind)then Item:=Target.Effects.Append(Kind);
   if Item<>nil then begin
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
function BaseObjectEffectCreateWithKey(Handle:Integer;const ClassName:AnsiString;const Key:AnsiString;Attach:Boolean):TAttachmentItem91;stdcall;
var Item:TAttachmentItem91;Target:TAttachmentOwner91;Kind:TAttachmentClass91;Index:Integer;
begin
 Item:=nil;Target:=AttachmentBase91(Handle);
 if Target<>nil then begin
  Kind:=AttachmentClass91(ClassName);
  if(Kind<>nil)and Kind.InheritsFrom(TAttachmentItem91)then begin
   if Key=''then Item:=Target.Effects.Request(Kind)
   else begin
    Index:=Target.Effects.FindKey(Key,Kind);
    if Index>=0 then Item:=Target.Effects.EffectItem(Index)
    else if Target.Effects.CanAdd(Kind)then begin
     Item:=Target.Effects.Append(Kind);
     if Item<>nil then Item.SetName(Key);
    end;
   end;
   if Item<>nil then begin
   if Attach then Item.AttachScript(AttachmentContext91.Script);
   Item.Ready;
   end;
  end;
 end;
 Result:=Item;
end;
end.

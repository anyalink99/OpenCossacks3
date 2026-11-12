unit AttachmentAccess91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptAttachments91;
type
 TAttachmentOwnerAccess91=class(TAttachmentOwner91)function HasBehaviours:Boolean;function HasEffects:Boolean;end;
 TAttachmentListAccess91=class(TAttachmentList91)Gap004:array[0..7]of Byte;Count:Integer;function FindName(const Key:AnsiString):Integer;end;
 TAttachmentItemAccess91=class(TAttachmentItem91)procedure SetContainer(Value:TObject);end;
 TAttachmentQueue91=class(TObject)procedure Schedule(Item:TAttachmentItem91);end;
 TAttachmentWorldAccess91=class(TAttachmentWorld91)function Queue:TAttachmentQueue91;end;
function GetBehaviourByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
function GetBehaviourByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
procedure BehaviourClearRequested(Handle:Integer);stdcall;
function GetEffectByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
function GetEffectByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
procedure EffectClearRequested(Handle:Integer);stdcall;
implementation
function TAttachmentOwnerAccess91.HasBehaviours:Boolean;begin raise Exception.Create('Native behaviours existence');end;
function TAttachmentOwnerAccess91.HasEffects:Boolean;begin raise Exception.Create('Native effects existence');end;
function TAttachmentListAccess91.FindName(const Key:AnsiString):Integer;begin raise Exception.Create('Native keyed index');end;
procedure TAttachmentItemAccess91.SetContainer(Value:TObject);begin raise Exception.Create('Native item collection detachment');end;
procedure TAttachmentQueue91.Schedule(Item:TAttachmentItem91);begin raise Exception.Create('Native deferred destruction ownership');end;
function TAttachmentWorldAccess91.Queue:TAttachmentQueue91;begin raise Exception.Create('Native deferred queue');end;
function GetBehaviourByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
var Target:TAttachmentOwnerAccess91;Item:TAttachmentItem91;
begin
 Result:=0;Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasBehaviours then begin
  Result:=TAttachmentListAccess91(Target.Behaviours).FindName(Key);
  if(Result>=0)and(Result<TAttachmentListAccess91(Target.Behaviours).Count)then Item:=Target.Behaviours.BehaviourItem(Result) else Item:=nil;
  Result:=Integer(Item);
 end;
end;
function GetBehaviourByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
var Target:TAttachmentOwnerAccess91;Item:TAttachmentItem91;
begin
 Result:=0;Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasBehaviours then begin
  if(Index>=0)and(Index<TAttachmentListAccess91(Target.Behaviours).Count)then Item:=Target.Behaviours.BehaviourItem(Index) else Item:=nil;
  Result:=Integer(Item);
 end;
end;
procedure BehaviourClearRequested(Handle:Integer);stdcall;
var I:Integer;Item:TAttachmentItem91;Target:TAttachmentOwnerAccess91;
begin
 Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasBehaviours then
  for I:=TAttachmentListAccess91(Target.Behaviours).Count-1 downto 0 do begin
   Item:=Target.Behaviours.BehaviourItem(I);
   TAttachmentItemAccess91(Item).SetContainer(nil);
   TAttachmentWorldAccess91(AttachmentContext91.World).Queue.Schedule(Item);
  end;
end;
function GetEffectByKey(Handle:Integer;const Key:AnsiString):Integer;stdcall;
var Target:TAttachmentOwnerAccess91;Item:TAttachmentItem91;
begin
 Result:=0;Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasEffects then begin
  Result:=TAttachmentListAccess91(Target.Effects).FindName(Key);
  if(Result>=0)and(Result<TAttachmentListAccess91(Target.Effects).Count)then Item:=Target.Effects.EffectItem(Result) else Item:=nil;
  Result:=Integer(Item);
 end;
end;
function GetEffectByIndex(Handle:Integer;Index:Integer):Integer;stdcall;
var Target:TAttachmentOwnerAccess91;Item:TAttachmentItem91;
begin
 Result:=0;Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasEffects then begin
  if(Index>=0)and(Index<TAttachmentListAccess91(Target.Effects).Count)then Item:=Target.Effects.EffectItem(Index) else Item:=nil;
  Result:=Integer(Item);
 end;
end;
procedure EffectClearRequested(Handle:Integer);stdcall;
var I:Integer;Target:TAttachmentOwnerAccess91;Item:TAttachmentItem91;
begin
 Target:=TAttachmentOwnerAccess91(AttachmentContext91.Resolve(Handle));
 if(Target<>nil)and Target.HasEffects then
  for I:=TAttachmentListAccess91(Target.Effects).Count-1 downto 0 do begin
   Item:=Target.Effects.EffectItem(I);
   TAttachmentWorldAccess91(AttachmentContext91.World).Queue.Schedule(Item);
  end;
end;
end.

unit ActorRelations91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,Classes,ScriptNative80;
type
 TActorRelation91=class;
 TRelationMachine91=class(TObject)procedure Reset;end;
 TRelationLogic91=class(TObject)Gap004:array[0..15]of Byte;DefaultState:AnsiString;end;
 TRelationProperties91=class(TObject)Gap004:array[0..35]of Byte;Logic:TRelationLogic91;end;
 TRelationChild91=class(TObject)Gap004:array[0..99]of Byte;OnChange:TNotifyEvent;end;
 TRelationModel91=class(TObject)Gap004:array[0..435]of Byte;ResourceKey:Cardinal;end;
 TRelationState91=class(TObject)Gap004:array[0..155]of Byte;Resource:TRelationModel91;procedure Reload;end;
 TRelationPlayer91=class(TObject)procedure Remove(Actor:TActorRelation91);procedure Add(Actor:TActorRelation91);end;
 TRelationList91=class(TObject)Reserved004:Integer;Items:Pointer;Count:Integer;function Item(Index:Integer):TObject;procedure SetItem(Index:Integer;Value:TObject);end;
 TActorRelation91=class(TObject)
  Gap004:array[0..63]of Byte;Coordinates,DirectionCoordinates,UpCoordinates,ScaleCoordinates:TCoordinatesView;Reserved054:Integer;Parent:TActorRelation91;Gap05C:array[0..59]of Byte;NativeLink:TObject;
  Gap09C:array[0..3]of Byte;Active:Boolean;Gap0A1:array[0..2]of Byte;State:TRelationState91;Player:TRelationPlayer91;
  Gap0AC:array[0..27]of Byte;Properties:TRelationProperties91;Gap0CC:array[0..63]of Byte;TransformDirty:Boolean;Gap10D:array[0..102]of Byte;Index:Integer;
  Gap178:array[0..23]of Byte;Slots:TRelationList91;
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
  procedure Slot48;virtual;abstract;
  procedure Slot4C;virtual;abstract;
  procedure Slot50;virtual;abstract;
  procedure Slot54;virtual;abstract;
  procedure Slot58;virtual;abstract;
  procedure Slot5C;virtual;abstract;
  procedure Slot60;virtual;abstract;
  procedure Slot64;virtual;abstract;
  procedure Slot68;virtual;abstract;
  procedure Slot6C;virtual;abstract;
  procedure Slot70;virtual;abstract;
  procedure Slot74;virtual;abstract;
  procedure Slot78;virtual;abstract;
  procedure Slot7C;virtual;abstract;
  procedure Slot80;virtual;abstract;
  procedure SetParent(Value:TActorRelation91);virtual;abstract;
  procedure Slot88;virtual;abstract;
  procedure Slot8C;virtual;abstract;
  procedure Slot90;virtual;abstract;
  procedure Slot94;virtual;abstract;
  procedure Slot98;virtual;abstract;
  procedure Slot9C;virtual;abstract;
  procedure SlotA0;virtual;abstract;
  procedure CoordinatesChanged(Sender:TObject);virtual;abstract;
  function HasStateMachine:Boolean;
  function StateMachine:TRelationMachine91;
  procedure ExecuteState(const Name:AnsiString);
  procedure PositionChanged(Sender:TObject);
  procedure Prepare;
  procedure AfterUpdate;
  procedure SetIdentity(Value:Boolean);
  procedure Recalculate;
 end;
 TRelationLayer91=class(TObject)Gap004:array[0..171]of Byte;MainActor:TActorRelation91;end;
 TRelationPrimary91=class(TObject)Gap004:array[0..47]of Byte;Layer:TRelationLayer91;end;
 TRelationWorld91=class(TObject)function Primary:TRelationPrimary91;end;
procedure GameObjectParentToChild(Handle,ParentHandle:Integer);stdcall;
procedure GameObjectMyParentToChild(ParentHandle:Integer);stdcall;
procedure GameObjectChildToParent(Handle:Integer);stdcall;
procedure GameObjectMyChildToParent;stdcall;
implementation
procedure TRelationMachine91.Reset;begin raise Exception.Create('Native state-machine reset');end;
procedure TRelationPlayer91.Add(Actor:TActorRelation91);begin raise Exception.Create('Native player actor registration');end;
function TActorRelation91.HasStateMachine:Boolean;begin raise Exception.Create('Native state-machine predicate');end;
function TActorRelation91.StateMachine:TRelationMachine91;begin raise Exception.Create('Native state-machine lookup');end;
procedure TActorRelation91.ExecuteState(const Name:AnsiString);begin raise Exception.Create('Native actor state dispatch');end;
procedure TActorRelation91.PositionChanged(Sender:TObject);begin raise Exception.Create('Native actor child-change callback');end;
procedure TRelationState91.Reload;begin raise Exception.Create('Native relation resource refresh');end;
procedure TRelationPlayer91.Remove(Actor:TActorRelation91);begin raise Exception.Create('Native player actor unlink');end;
function TRelationList91.Item(Index:Integer):TObject;begin raise Exception.Create('Native scene slot lookup');end;
procedure TRelationList91.SetItem(Index:Integer;Value:TObject);begin raise Exception.Create('Native scene slot assignment');end;
procedure TActorRelation91.Prepare;begin raise Exception.Create('Native relation preparation');end;
procedure TActorRelation91.AfterUpdate;begin raise Exception.Create('Native relation after update');end;
procedure TActorRelation91.SetIdentity(Value:Boolean);begin raise Exception.Create('Native identity flag');end;
procedure TActorRelation91.Recalculate;begin raise Exception.Create('Native relation transform recalculation');end;
function TRelationWorld91.Primary:TRelationPrimary91;begin raise Exception.Create('Native primary scene lookup');end;
procedure GameObjectParentToChild(Handle,ParentHandle:Integer);stdcall;
var Actor,Parent:TActorRelation91;Index:Integer;Slots:TRelationList91;
begin
 Actor:=TActorRelation91(Context.Resolve(Handle));Parent:=TActorRelation91(Context.Resolve(ParentHandle));
  if(Actor<>nil)and(Parent<>nil)then begin
   Actor.Prepare;Index:=Actor.Index;Actor.SetParent(Parent);
   Slots:=TRelationWorld91(Context.World).Primary.Layer.MainActor.Slots;
   if(Index>0)and(Index<Slots.Count)and(Slots.Item(Index)=nil)then begin Slots.SetItem(Index,Actor);Actor.Index:=Index;end;
   Actor.Active:=False;Actor.TransformDirty:=True;
   if Actor.Player<>nil then Actor.Player.Remove(Actor);
   Actor.NativeLink:=nil;Actor.AfterUpdate;
   if Parent.State.Resource.ResourceKey<>Actor.State.Resource.ResourceKey then Actor.State.Reload;
   Actor.SetIdentity(True);Parent.Recalculate;
  end;
end;
procedure GameObjectMyParentToChild(ParentHandle:Integer);stdcall;
var Actor,Parent:TActorRelation91;Index:Integer;Slots:TRelationList91;
begin
 if Context.HasCurrent then begin
  Actor:=TActorRelation91(Context.Current);Parent:=TActorRelation91(Context.Resolve(ParentHandle));
  if(Actor<>nil)and(Parent<>nil)then begin
   Actor.Prepare;Index:=Actor.Index;Actor.SetParent(Parent);
   Slots:=TRelationWorld91(Context.World).Primary.Layer.MainActor.Slots;
   if(Index>0)and(Index<Slots.Count)and(Slots.Item(Index)=nil)then begin Slots.SetItem(Index,Actor);Actor.Index:=Index;end;
   Actor.Active:=False;Actor.TransformDirty:=True;
   if Actor.Player<>nil then Actor.Player.Remove(Actor);
   Actor.NativeLink:=nil;Actor.AfterUpdate;
   if Parent.State.Resource.ResourceKey<>Actor.State.Resource.ResourceKey then Actor.State.Reload;
   Actor.SetIdentity(True);Parent.Recalculate;
  end;
 end;
end;
procedure GameObjectChildToParent(Handle:Integer);stdcall;
var Actor:TActorRelation91;Link:TObject;
begin
 Actor:=TActorRelation91(Context.Resolve(Handle));
 if Actor<>nil then begin
  Actor.Prepare;
  Actor.Coordinates.Position:=Actor.Parent.Coordinates.Position;
  Actor.DirectionCoordinates.Position:=Actor.Parent.DirectionCoordinates.Position;
  Actor.UpCoordinates.Position:=Actor.Parent.UpCoordinates.Position;
  Actor.ScaleCoordinates.Position:=Actor.Parent.ScaleCoordinates.Position;
  Actor.SetIdentity(False);
  Actor.SetParent(TRelationWorld91(Context.World).Primary.Layer.MainActor);
  Actor.Active:=True;Actor.TransformDirty:=True;Actor.CoordinatesChanged(Actor.Coordinates);
  if Actor.HasStateMachine then begin
   if Actor.StateMachine<>nil then Actor.StateMachine.Reset;
   if Length(Actor.Properties.Logic.DefaultState)>0 then Actor.ExecuteState(Actor.Properties.Logic.DefaultState);
  end;
  if Actor.Player<>nil then Actor.Player.Add(Actor);
  Actor.AfterUpdate;
  Link:=Actor.NativeLink;
  if Link is TCustomBoundsView then TRelationChild91(Link).OnChange:=Actor.PositionChanged;
 end;
end;
procedure GameObjectMyChildToParent;stdcall;
var Actor:TActorRelation91;Link:TObject;
begin
 if Context.HasCurrent then begin
  Actor:=TActorRelation91(Context.Current);
  Actor.Prepare;
  Actor.Coordinates.Position:=Actor.Parent.Coordinates.Position;
  Actor.DirectionCoordinates.Position:=Actor.Parent.DirectionCoordinates.Position;
  Actor.UpCoordinates.Position:=Actor.Parent.UpCoordinates.Position;
  Actor.ScaleCoordinates.Position:=Actor.Parent.ScaleCoordinates.Position;
  Actor.SetIdentity(False);
  Actor.SetParent(TRelationWorld91(Context.World).Primary.Layer.MainActor);
  Actor.Active:=True;Actor.TransformDirty:=True;Actor.CoordinatesChanged(Actor.Coordinates);
  if Actor.HasStateMachine then begin
   if Actor.StateMachine<>nil then Actor.StateMachine.Reset;
   if Length(Actor.Properties.Logic.DefaultState)>0 then Actor.ExecuteState(Actor.Properties.Logic.DefaultState);
  end;
  if Actor.Player<>nil then Actor.Player.Add(Actor);
  Actor.AfterUpdate;
  Link:=Actor.NativeLink;
  if Link is TCustomBoundsView then TRelationChild91(Link).OnChange:=Actor.PositionChanged;
 end;
end;
end.

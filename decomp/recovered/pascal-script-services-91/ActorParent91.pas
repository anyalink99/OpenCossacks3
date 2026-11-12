unit ActorParent91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,ObjectTransform91;
type
 PParentVector91=^TVector4;
 TParentMatrix91=record Left,Up,Direction,Position:TVector4;end;
 TActorParent91=class;
 TParentPlayer91=class(TObject)procedure Remove(Child:TActorParent91);end;
 TParentScale91=class(TCoordinatesView)procedure AssignXYZ(const Value:TVector4);function CopyXYZ:TVector3;end;
 TActorParent91=class(TObject)
  Gap004:array[0..63]of Byte;PositionCoordinates,DirectionCoordinates,UpCoordinates,ScaleCoordinates:TParentScale91;
  Reserved054:Integer;Parent:TActorParent91;Gap05C:array[0..59]of Byte;NativeLink98:TObject;Gap09C:array[0..3]of Byte;
  Active:Boolean;Gap0A1:array[0..6]of Byte;Player:TParentPlayer91;
  Group:TGroupView;Gap0B0:array[0..91]of Byte;TransformDirty:Boolean;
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
  procedure NativeSetParent(Parent:TActorParent91);virtual;abstract;
  procedure Prepare;
  procedure AfterReparent;
  function AbsoluteScale:TVector4;
  function AbsoluteLeft:TVector4;
  function AbsoluteUp:TVector4;
  function AbsoluteDirection:TVector4;
  function Position:PParentVector91;
  function ToLocal(const Value:TVector4):TVector4;
  procedure SetMatrix(const Value:TParentMatrix91);
  procedure SetIdentity(Value:Boolean);
  procedure Refresh;
  procedure ReparentAbsolute(Parent:TActorParent91);
  procedure SetAbsolutePosition(const Value:TVector4);
  function FromGroupDirection:TVector3;
 end;
procedure SetParentVector91(var Value:TVector4;X,Y,Z,W:Single);
procedure ScaleParentVector91(const Value:TVector4;Scale:Single;var Target:TVector4);
procedure CopyParentVector91(var Target:TVector4;const Value:TVector4);
procedure SubtractParentAffine91(const A,B:TVector3;var Target:TVector3);
function EqualParentAffine91(const A,B:TVector3):Boolean;
procedure NormalizeParentAffine91(const Value:TVector3;var Target:TVector3);
implementation
function TParentScale91.CopyXYZ:TVector3;begin raise Exception.Create('Native coordinate affine record result boundary');end;
procedure SubtractParentAffine91(const A,B:TVector3;var Target:TVector3);begin raise Exception.Create('Native affine subtraction boundary');end;
function EqualParentAffine91(const A,B:TVector3):Boolean;begin raise Exception.Create('Native planar comparison boundary');end;
procedure NormalizeParentAffine91(const Value:TVector3;var Target:TVector3);begin raise Exception.Create('Native normalized affine result boundary');end;
procedure TParentPlayer91.Remove(Child:TActorParent91);begin raise Exception.Create('Native player unlink boundary');end;
procedure TParentScale91.AssignXYZ(const Value:TVector4);begin raise Exception.Create('Native coordinate XYZ assignment boundary');end;
procedure TActorParent91.Prepare;begin raise Exception.Create('Native pre-reparent boundary');end;
procedure TActorParent91.AfterReparent;begin raise Exception.Create('Native post-reparent boundary');end;
function TActorParent91.AbsoluteScale:TVector4;begin raise Exception.Create('Retained native absolute scale vector4 result boundary');end;
function TActorParent91.AbsoluteLeft:TVector4;begin raise Exception.Create('Native absolute left vector4 result boundary');end;
function TActorParent91.AbsoluteUp:TVector4;begin raise Exception.Create('Native absolute up vector4 result boundary');end;
function TActorParent91.AbsoluteDirection:TVector4;begin raise Exception.Create('Native absolute direction vector4 result boundary');end;
function TActorParent91.Position:PParentVector91;begin raise Exception.Create('Native position vector4 pointer boundary');end;
function TActorParent91.ToLocal(const Value:TVector4):TVector4;begin raise Exception.Create('Native local vector4 result boundary');end;
procedure TActorParent91.SetMatrix(const Value:TParentMatrix91);begin raise Exception.Create('Native local matrix assignment boundary');end;
procedure TActorParent91.SetIdentity(Value:Boolean);begin raise Exception.Create('Native identity-transform flag boundary');end;
procedure TActorParent91.Refresh;begin raise Exception.Create('Native transform refresh boundary');end;
procedure SetParentVector91(var Value:TVector4;X,Y,Z,W:Single);begin raise Exception.Create('Native vector4 component assignment boundary');end;
procedure ScaleParentVector91(const Value:TVector4;Scale:Single;var Target:TVector4);begin raise Exception.Create('Native vector4 multiplication boundary');end;
procedure CopyParentVector91(var Target:TVector4;const Value:TVector4);begin raise Exception.Create('Native vector4 copy boundary');end;
procedure TActorParent91.ReparentAbsolute(Parent:TActorParent91);
var Factor:Single;Matrix:TParentMatrix91;Scale,Up,Direction,PositionValue,Left:TVector4;
begin
 if Parent.Active then begin
  Prepare;Scale:=AbsoluteScale;Left:=AbsoluteLeft;Up:=AbsoluteUp;Direction:=AbsoluteDirection;PositionValue:=Position^;
  NativeSetParent(Parent);Active:=False;TransformDirty:=True;
  if Player<>nil then Player.Remove(Self);
  NativeLink98:=nil;AfterReparent;
  Scale:=Parent.ToLocal(Scale);Factor:=(Abs(Scale.X)+Abs(Scale.Y)+Abs(Scale.Z))/3;
  SetParentVector91(Scale,Factor,Factor,Factor,0);
  PositionValue:=Parent.ToLocal(PositionValue);Direction:=Parent.ToLocal(Direction);
  Up:=Parent.ToLocal(Up);Left:=Parent.ToLocal(Left);
  ScaleParentVector91(Left,Scale.X,Matrix.Left);ScaleParentVector91(Up,Scale.Y,Matrix.Up);
  ScaleParentVector91(Direction,Scale.Z,Matrix.Direction);CopyParentVector91(Matrix.Position,PositionValue);
  SetMatrix(Matrix);ScaleCoordinates.AssignXYZ(Scale);SetIdentity(False);Parent.Refresh;
 end;
end;
procedure TActorParent91.SetAbsolutePosition(const Value:TVector4);
begin
 if Parent<>nil then PositionCoordinates.AssignXYZ(Parent.ToLocal(Value))
 else PositionCoordinates.AssignXYZ(Value);
end;
function TActorParent91.FromGroupDirection:TVector3;
var Delta:TVector3;
begin
 Result:=TObjectTransform91(Self).TransformedDirection;
 if Group<>nil then begin
  SubtractParentAffine91(PositionCoordinates.CopyXYZ,Group.CircleCenter,Delta);
  if not EqualParentAffine91(Delta,NativeUniformDefault3)then NormalizeParentAffine91(Delta,Result);
 end;
end;
end.

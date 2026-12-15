unit OSWBehaviours;

interface

uses Classes, SysUtils, OSWGeometry, OSWMisc, OSWScene, OSWCollection, OSWSerializer;

type
  TOSWDamping = class(TOSWUpdateAbleObject) // @size $24
  public
    FConstant: Single; // @offset $18
    FLinear: Single; // @offset $1C
    FQuadratic: Single; // @offset $20
    constructor Create(AOwner: TPersistent); override; // @addr $5F165C @slot $0C
    destructor Destroy; override; // @addr $5F1694
    procedure Assign(Source: TPersistent); override; // @addr $5F16BC @slot $08
    procedure WriteToFiler(Writer: TWriter); // @addr $5F16F8
    procedure ReadFromFiler(Reader: TReader); // @addr $5F1780
    function Calculate(Speed, DeltaTime: Double): Double; // @addr $5F17D0
    function AsString(const Damping: TOSWDamping): AnsiString; // @unbound
    procedure SetDamping(const Constant, Linear, Quadratic: Single); // @addr $5F1868
  published
    property Constant: Single read FConstant write FConstant;
    property Linear: Single read FLinear write FLinear;
    property Quadratic: Single read FQuadratic write FQuadratic;
  end;

  TOSWBInertia = class(TOSWBehaviour) // @size $2C
  public
    FMass: Single; // @offset $0C
    FTranslationSpeed: TOSWCoordinates; // @offset $10
    FTurnSpeed: Single; // @offset $14
    FRollSpeed: Single; // @offset $18
    FPitchSpeed: Single; // @offset $1C
    FTranslationDamping: TOSWDamping; // @offset $20
    FRotationDamping: TOSWDamping; // @offset $24
    FDampingEnabled: Boolean; // @offset $28
    procedure SetTranslationSpeed(Value: TOSWCoordinates); // @addr $5F1AA4
    procedure SetTranslationDamping(Value: TOSWDamping); // @addr $5F1AB0
    procedure SetRotationDamping(Value: TOSWDamping); // @addr $5F1ABC
    constructor Create(AOwner: TOSWCollection); override; // @addr $5F1884 @slot $1C
    destructor Destroy; override; // @addr $5F1900
    procedure Assign(Source: TPersistent); override; // @addr $5F1940 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $5F19AC @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $5F1A34 @slot $14
    class function FriendlyName: AnsiString; override; // @addr $5F1AC8 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $5F1AF4 @slot $24
    class function UniqueItem: Boolean; override; // @addr $5F1B3C @slot $2C
    procedure ApplyTranslationAcceleration(const DeltaTime: Double; const Accel: TVector); // @addr $5F28C8
    procedure ApplyForce(const DeltaTime: Double; const Force: TVector); // @addr $5F2908
    procedure ApplyTorque(const DeltaTime: Double; const TurnTorque, RollTorque, PitchTorque: Single); // @addr $5F295C
    procedure MirrorTranslation; // @addr $5F29B0
    procedure SurfaceBounce(const SurfaceNormal: TVector; Restitution: Single); // @addr $5F29BC
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $5F2740 @slot $34
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $5F1B40 @slot $38
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $5F1B78 @slot $40
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $5F1E04 @slot $50
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $5F1E40 @slot $58
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $5F1DB4 @slot $48
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $5F2080 @slot $60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $5F20FC @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $5F23E0 @slot $6C
  published
    property Mass: Single read FMass write FMass;
    property TranslationSpeed: TOSWCoordinates read FTranslationSpeed write SetTranslationSpeed;
    property TurnSpeed: Single read FTurnSpeed write FTurnSpeed;
    property RollSpeed: Single read FRollSpeed write FRollSpeed;
    property PitchSpeed: Single read FPitchSpeed write FPitchSpeed;
    property DampingEnabled: Boolean read FDampingEnabled write FDampingEnabled;
    property TranslationDamping: TOSWDamping read FTranslationDamping write SetTranslationDamping;
    property RotationDamping: TOSWDamping read FRotationDamping write SetRotationDamping;
  end;

function GetOrCreateInertia(Behaviours: TOSWBehaviours): TOSWBInertia; overload; // @addr $5F1614 @identity GetOrCreateInertiaInCollection
function GetOrCreateInertia(SceneObject: TOSWBaseSceneObject): TOSWBInertia; overload; // @addr $5F1648

implementation

{ @routine $5F1614 GetOrCreateInertiaInCollection }
function GetOrCreateInertia(Behaviours: TOSWBehaviours): TOSWBInertia; // @identity GetOrCreateInertiaInCollection
var
  I: Integer;
begin
  I := Behaviours.IndexOfClass(TOSWBInertia);
  if I >= 0 then Result := TOSWBInertia(Behaviours.GetBehaviour(I))
  else Result := TOSWBInertia.Create(Behaviours);
end;
{ @end $5F1614 }

{ @routine $5F1648 GetOrCreateInertia }
function GetOrCreateInertia(SceneObject: TOSWBaseSceneObject): TOSWBInertia;
begin
  Result := GetOrCreateInertia(SceneObject.Behaviours);
end;
{ @end $5F1648 }

{ @routine $5F165C TOSWDamping_Create }
constructor TOSWDamping.Create(AOwner: TPersistent);
begin
   inherited Create(AOwner);
end;
{ @end $5F165C }

{ @routine $5F1694 TOSWDamping_Destroy }
destructor TOSWDamping.Destroy;
begin
   inherited Destroy;
end;
{ @end $5F1694 }

{ @routine $5F16BC TOSWDamping_Assign }
procedure TOSWDamping.Assign(Source: TPersistent);
begin
   if Source is TOSWDamping then begin
      FConstant:=TOSWDamping(Source).FConstant;
      FLinear:=TOSWDamping(Source).FLinear;
      FQuadratic:=TOSWDamping(Source).FQuadratic;
   end else inherited Assign(Source);
end;
{ @end $5F16BC }

{ @routine $5F16F8 TOSWDamping_WriteToFiler }
procedure TOSWDamping.WriteToFiler(Writer: TWriter);
var
   writeStuff : Boolean;
begin
   with writer do begin
      WriteInteger(0);
      writeStuff:=(FConstant<>0) or (FLinear<>0) or (FQuadratic<>0);
      WriteBoolean(writeStuff);
      if writeStuff then begin
         WriteFloat(FConstant);
         WriteFloat(FLinear);
         WriteFloat(FQuadratic);
      end;
   end;
end;
{ @end $5F16F8 }

{ @routine $5F1780 TOSWDamping_ReadFromFiler }
procedure TOSWDamping.ReadFromFiler(Reader: TReader);
begin
   with reader do begin
      ReadInteger;
      if ReadBoolean then begin
         FConstant:=ReadFloat;
         FLinear:=ReadFloat;
         FQuadratic:=ReadFloat;
      end else begin
         FConstant:=0;
         FLinear:=0;
         FQuadratic:=0;
      end;
   end;
end;
{ @end $5F1780 }

{ @routine $5F17D0 TOSWDamping_Calculate }
function TOSWDamping.Calculate(Speed, DeltaTime: Double): Double;
var
   dt : Double;
begin
   while deltaTime>0 do begin
      if deltaTime>0.01 then begin
         dt:=0.01;
         deltaTime:=deltaTime-0.01;
      end else begin
         dt:=deltaTime;
         deltaTime:=0;
      end;
      speed:=speed-dt*((FQuadratic*speed+FLinear)*speed+FConstant);
   end;
   Result:=speed;
end;
{ @end $5F17D0 }

function TOSWDamping.AsString(const Damping: TOSWDamping): AnsiString;
begin
  Result := Format('[%f; %f; %f]', [Constant, Linear, Quadratic]);
end;

{ @routine $5F1868 TOSWDamping_SetDamping }
procedure TOSWDamping.SetDamping(const Constant, Linear, Quadratic: Single);
begin
   FConstant:=constant;
   FLinear:=linear;
   FQuadratic:=quadratic;
end;
{ @end $5F1868 }

{ @routine $5F1884 TOSWBInertia_Create }
constructor TOSWBInertia.Create(AOwner: TOSWCollection);
begin
   inherited Create(aOwner);
   FTranslationSpeed:=TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csVector);
   FMass:=1;
   FDampingEnabled:=True;
   FTranslationDamping:=TOSWDamping.Create(Self);
   FRotationDamping:=TOSWDamping.Create(Self);
end;
{ @end $5F1884 }

{ @routine $5F1900 TOSWBInertia_Destroy }
destructor TOSWBInertia.Destroy;
begin
   FRotationDamping.Free;
   FTranslationDamping.Free;
   FTranslationSpeed.Free;
   inherited Destroy;
end;
{ @end $5F1900 }

{ @routine $5F1940 TOSWBInertia_Assign }
procedure TOSWBInertia.Assign(Source: TPersistent);
begin
   if Source.ClassType=Self.ClassType then begin
      FMass:=TOSWBInertia(Source).FMass;
      FTranslationSpeed.Assign(TOSWBInertia(Source).FTranslationSpeed);
      FTurnSpeed:=TOSWBInertia(Source).FTurnSpeed;
      FRollSpeed:=TOSWBInertia(Source).FRollSpeed;
      FPitchSpeed:=TOSWBInertia(Source).FPitchSpeed;
      FDampingEnabled:=TOSWBInertia(Source).FDampingEnabled;
      FTranslationDamping.Assign(TOSWBInertia(Source).FTranslationDamping);
      FRotationDamping.Assign(TOSWBInertia(Source).FRotationDamping);
   end;
   inherited Assign(Source);
end;
{ @end $5F1940 }

{ @routine $5F19AC TOSWBInertia_WriteToFiler }
procedure TOSWBInertia.WriteToFiler(Writer: TWriter);
begin
   inherited;
   with writer do begin
      WriteInteger(0);
      WriteFloat(FMass);
      FTranslationSpeed.WriteToFiler(writer);
      WriteFloat(FTurnSpeed);
      WriteFloat(FRollSpeed);
      WriteFloat(FPitchSpeed);
      WriteBoolean(FDampingEnabled);
      FTranslationDamping.WriteToFiler(writer);
      FRotationDamping.WriteToFiler(writer);
   end;
end;
{ @end $5F19AC }

{ @routine $5F1A34 TOSWBInertia_ReadFromFiler }
procedure TOSWBInertia.ReadFromFiler(Reader: TReader);
begin
   inherited;
   with reader do begin
      ReadInteger;
      FMass:=ReadFloat;
      FTranslationSpeed.ReadFromFiler(reader);
      FTurnSpeed:=ReadFloat;
      FRollSpeed:=ReadFloat;
      FPitchSpeed:=ReadFloat;
      FDampingEnabled:=ReadBoolean;
      FTranslationDamping.ReadFromFiler(reader);
      FRotationDamping.ReadFromFiler(reader);
   end;
end;
{ @end $5F1A34 }

{ @routine $5F1AA4 TOSWBInertia_SetTranslationSpeed }
procedure TOSWBInertia.SetTranslationSpeed(Value: TOSWCoordinates);
begin
  FTranslationSpeed.Assign(Value);
end;
{ @end $5F1AA4 }

{ @routine $5F1AB0 TOSWBInertia_SetTranslationDamping }
procedure TOSWBInertia.SetTranslationDamping(Value: TOSWDamping);
begin
  FTranslationDamping.Assign(Value);
end;
{ @end $5F1AB0 }

{ @routine $5F1ABC TOSWBInertia_SetRotationDamping }
procedure TOSWBInertia.SetRotationDamping(Value: TOSWDamping);
begin
  FRotationDamping.Assign(Value);
end;
{ @end $5F1ABC }

{ @routine $5F1AC8 TOSWBInertia_FriendlyName }
class function TOSWBInertia.FriendlyName: AnsiString;
begin
   Result:='Simple Inertia';
end;
{ @end $5F1AC8 }

{ @routine $5F1AF4 TOSWBInertia_FriendlyDescription }
class function TOSWBInertia.FriendlyDescription: AnsiString;
begin
   Result:='A simple translation and rotation inertia';
end;
{ @end $5F1AF4 }

{ @routine $5F1B3C TOSWBInertia_UniqueItem }
class function TOSWBInertia.UniqueItem: Boolean;
begin
   Result:=True;
end;
{ @end $5F1B3C }

{ @routine $5F1B40 TOSWBInertia_SetBoolProperty }
procedure TOSWBInertia.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'DampingEnabled') then
    FDampingEnabled := Value;
end;
{ @end $5F1B40 }

{ @routine $5F1B78 TOSWBInertia_SetFloatProperty }
procedure TOSWBInertia.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'Mass') then
    FMass := Value
  else if SameText(Key, 'TurnSpeed') then
    FTurnSpeed := Value
  else if SameText(Key, 'RollSpeed') then
    FRollSpeed := Value
  else if SameText(Key, 'PitchSpeed') then
    FPitchSpeed := Value
  else if SameText(Key, 'TranslationDampingConstant') then
    FTranslationDamping.FConstant := Value
  else if SameText(Key, 'TranslationDampingLinear') then
    FTranslationDamping.FLinear := Value
  else if SameText(Key, 'TranslationDampingQuadratic') then
    FTranslationDamping.FQuadratic := Value
  else if SameText(Key, 'RotationDampingConstant') then
    FRotationDamping.FConstant := Value
  else if SameText(Key, 'RotationDampingLinear') then
    FRotationDamping.FLinear := Value
  else if SameText(Key, 'RotationDampingQuadratic') then
    FRotationDamping.FQuadratic := Value;
end;
{ @end $5F1B78 }

{ @routine $5F1DB4 TOSWBInertia_SetVectorProperty }
procedure TOSWBInertia.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'TranslationSpeed') then
    FTranslationSpeed.SetVector(X, Y, Z, W);
end;
{ @end $5F1DB4 }

{ @routine $5F1E04 TOSWBInertia_GetBoolProperty }
function TOSWBInertia.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'DampingEnabled') then
    Result := FDampingEnabled
  else
    Result := False;
end;
{ @end $5F1E04 }

{ @routine $5F1E40 TOSWBInertia_GetFloatProperty }
function TOSWBInertia.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Mass') then
    Result := FMass
  else if SameText(Key, 'TurnSpeed') then
    Result := FTurnSpeed
  else if SameText(Key, 'RollSpeed') then
    Result := FRollSpeed
  else if SameText(Key, 'PitchSpeed') then
    Result := FPitchSpeed
  else if SameText(Key, 'TranslationDampingConstant') then
    Result := FTranslationDamping.FConstant
  else if SameText(Key, 'TranslationDampingLinear') then
    Result := FTranslationDamping.FLinear
  else if SameText(Key, 'TranslationDampingQuadratic') then
    Result := FTranslationDamping.FQuadratic
  else if SameText(Key, 'RotationDampingConstant') then
    Result := FRotationDamping.FConstant
  else if SameText(Key, 'RotationDampingLinear') then
    Result := FRotationDamping.FLinear
  else if SameText(Key, 'RotationDampingQuadratic') then
    Result := FRotationDamping.FQuadratic
  else
    Result := 0;
end;
{ @end $5F1E40 }

{ @routine $5F2080 TOSWBInertia_GetVectorProperty }
procedure TOSWBInertia.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'TranslationSpeed') then
  begin
    X := FTranslationSpeed.FCoords[0];
    Y := FTranslationSpeed.FCoords[1];
    Z := FTranslationSpeed.FCoords[2];
    W := FTranslationSpeed.FCoords[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $5F2080 }

{ @routine $5F20FC TOSWBInertia_LoadFromStruct }
function TOSWBInertia.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    FDampingEnabled := Node.ReadAsBoolean('DampingEnabled', FDampingEnabled);
    FMass := Node.ReadAsSingle('Mass', FMass);
    FTurnSpeed := Node.ReadAsSingle('TurnSpeed', FTurnSpeed);
    FRollSpeed := Node.ReadAsSingle('RollSpeed', FRollSpeed);
    FPitchSpeed := Node.ReadAsSingle('PitchSpeed', FPitchSpeed);
    FTranslationDamping.FConstant := Node.ReadAsSingle('TranslationDampingConstant', FTranslationDamping.FConstant);
    FTranslationDamping.FLinear := Node.ReadAsSingle('TranslationDampingLinear', FTranslationDamping.FLinear);
    FTranslationDamping.FQuadratic := Node.ReadAsSingle('TranslationDampingQuadratic', FTranslationDamping.FQuadratic);
    FRotationDamping.FConstant := Node.ReadAsSingle('RotationDampingConstant', FRotationDamping.FConstant);
    FRotationDamping.FLinear := Node.ReadAsSingle('RotationDampingLinear', FRotationDamping.FLinear);
    FRotationDamping.FQuadratic := Node.ReadAsSingle('RotationDampingQuadratic', FRotationDamping.FQuadratic);
    FTranslationSpeed.FCoords := Node.ReadAsVector('TranslationSpeed', FTranslationSpeed.FCoords, 4);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $5F20FC }

{ @routine $5F23E0 TOSWBInertia_SaveToStruct }
function TOSWBInertia.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsBoolean('DampingEnabled', FDampingEnabled);
    Node.WriteAsSingle('Mass', FMass);
    Node.WriteAsSingle('TurnSpeed', FTurnSpeed);
    Node.WriteAsSingle('RollSpeed', FRollSpeed);
    Node.WriteAsSingle('PitchSpeed', FPitchSpeed);
    Node.WriteAsSingle('TranslationDampingConstant', FTranslationDamping.FConstant);
    Node.WriteAsSingle('TranslationDampingLinear', FTranslationDamping.FLinear);
    Node.WriteAsSingle('TranslationDampingQuadratic', FTranslationDamping.FQuadratic);
    Node.WriteAsSingle('RotationDampingConstant', FRotationDamping.FConstant);
    Node.WriteAsSingle('RotationDampingLinear', FRotationDamping.FLinear);
    Node.WriteAsSingle('RotationDampingQuadratic', FRotationDamping.FQuadratic);
    Node.WriteAsVector('TranslationSpeed', FTranslationSpeed.FCoords, 4);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $5F23E0 }

{ @routine $5F2740 TOSWBInertia_DoProgress }
procedure TOSWBInertia.DoProgress(const ProgressTime: TProgressTimes);
var
   trnVector : TVector;
   speed, newSpeed : Double;
   // @nested $5F26B0 ApplyRotationDamping
   procedure ApplyRotationDamping(var rotationSpeed : Single); // @addr $5F26B0
   begin
      if rotationSpeed>0 then begin
         rotationSpeed:=FRotationDamping.Calculate(rotationSpeed, progressTime.deltaTime);
         if rotationSpeed<=0 then
            rotationSpeed:=0;
      end else begin
         rotationSpeed:=-FRotationDamping.Calculate(-rotationSpeed, progressTime.deltaTime);
         if rotationSpeed>=0 then
            rotationSpeed:=0;
      end;
   end;
begin
   if FDampingEnabled then begin
      speed:=FTranslationSpeed.VectorLength;
      if speed>0 then begin
         newSpeed:=FTranslationDamping.Calculate(speed, progressTime.deltaTime);
         if newSpeed<=0 then begin
            trnVector:=NullHmgVector;
            FTranslationSpeed.AsVector:=trnVector;
         end else begin
            FTranslationSpeed.Scale(newSpeed/Speed);
            SetVector(trnVector, FTranslationSpeed.AsVector);
         end;
      end else SetVector(trnVector, NullHmgVector);
      ApplyRotationDamping(FTurnSpeed);
      ApplyRotationDamping(FRollSpeed);
      ApplyRotationDamping(FPitchSpeed);
   end else SetVector(trnVector, FTranslationSpeed.AsVector);
   with OwnerBaseSceneObject do with progressTime do begin
      FPosition.AddScaledVector(deltaTime, trnVector);
      SetTurnAngle(GetTurnAngle+FTurnSpeed*deltaTime);
      SetRollAngle(GetRollAngle+FRollSpeed*deltaTime);
      SetPitchAngle(GetPitchAngle+FPitchSpeed*deltaTime);
   end;
end;
{ @end $5F2740 }

{ @routine $5F28C8 TOSWBInertia_ApplyTranslationAcceleration }
procedure TOSWBInertia.ApplyTranslationAcceleration(const DeltaTime: Double; const Accel: TVector);
begin
   FTranslationSpeed.AsVector:=VectorCombine(FTranslationSpeed.AsVector, accel, 1, deltaTime);
end;
{ @end $5F28C8 }

{ @routine $5F2908 TOSWBInertia_ApplyForce }
procedure TOSWBInertia.ApplyForce(const DeltaTime: Double; const Force: TVector);
begin
   if FMass<>0 then
      FTranslationSpeed.AsVector:=VectorCombine(FTranslationSpeed.AsVector, force, 1, deltaTime/FMass);
end;
{ @end $5F2908 }

{ @routine $5F295C TOSWBInertia_ApplyTorque }
procedure TOSWBInertia.ApplyTorque(const DeltaTime: Double; const TurnTorque, RollTorque, PitchTorque: Single);
var
   factor : Double;
begin
   if FMass<>0 then begin
      factor:=deltaTime/FMass;
      FTurnSpeed:=FTurnSpeed+turnTorque*factor;
      FRollSpeed:=FRollSpeed+rollTorque*factor;
      FPitchSpeed:=FPitchSpeed+pitchTorque*factor;
   end;
end;
{ @end $5F295C }

{ @routine $5F29B0 TOSWBInertia_MirrorTranslation }
procedure TOSWBInertia.MirrorTranslation;
begin
   FTranslationSpeed.Invert;
end;
{ @end $5F29B0 }

{ @routine $5F29BC TOSWBInertia_SurfaceBounce }
procedure TOSWBInertia.SurfaceBounce(const SurfaceNormal: TVector; Restitution: Single);
var
   f : Single;
begin
   f:=VectorDotProduct(FTranslationSpeed.AsVector, surfaceNormal);
   if f<0 then begin
      FTranslationSpeed.AddScaledVector(-f/VectorNorm(surfaceNormal)*(1+restitution), surfaceNormal);
   end;
end;
{ @end $5F29BC }

// @unit-initialization $5F2A5C
initialization
  RegisterOSWCollectionItemClass(TOSWBInertia);
// @unit-finalization $5F2A20
finalization
  UnregisterOSWCollectionItemClass(TOSWBInertia);
end.

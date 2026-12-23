unit OSWBehaviours;
{$I oc3.inc}

{ Inertia behaviour of scene objects (native unit OSWBehaviours, code 0x5F1614..0x5F2A6F): TOSWDamping (VMT 0x5F1328,
  size $24) and TOSWBInertia (VMT 0x5F1428, size $2C). Ported from the disassembly of decomp/game-g/cossacks.exe
  with port/decl/OSWBehaviours.pas (RTTI fields and properties). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWCollection, OSWSerializer, OSWScene;

type
  TOSWDamping = class(TOSWUpdateAbleObject)
  public
    FConstant: Single;                                                   { 18 }
    FLinear: Single;                                                     { 1C }
    FQuadratic: Single;                                                  { 20 }
    constructor Create(AOwner: TPersistent); override;                   { 0x5F165C }
    destructor Destroy; override;                                        { 0x5F1694 }
    procedure Assign(Source: TPersistent); override;                     { 0x5F16BC }
    procedure Sub_005F16F8(Writer: TWriter);                             { WriteToFiler }
    procedure Sub_005F1780(Reader: TReader);                             { ReadFromFiler }
    function Sub_005F17D0(Speed, DeltaTime: Double): Double;             { Calculate }
    procedure Sub_005F1868(AConstant, ALinear, AQuadratic: Single);      { SetDamping }
  published
    property Constant: Single read FConstant write FConstant;
    property Linear: Single read FLinear write FLinear;
    property Quadratic: Single read FQuadratic write FQuadratic;
  end;

  TOSWBInertia = class(TOSWBehaviour)
  public
    FMass: Single;                                                       { 0C }
    FTranslationSpeed: TOSWCoordinates;                                  { 10 }
    FTurnSpeed: Single;                                                  { 14 }
    FRollSpeed: Single;                                                  { 18 }
    FPitchSpeed: Single;                                                 { 1C }
    FTranslationDamping: TOSWDamping;                                    { 20 }
    FRotationDamping: TOSWDamping;                                       { 24 }
    FDampingEnabled: Boolean;                                            { 28 }
    procedure dep_005F1AA4(Value: TOSWCoordinates);                      { SetTranslationSpeed }
    procedure dep_005F1AB0(Value: TOSWDamping);                          { SetTranslationDamping }
    procedure dep_005F1ABC(Value: TOSWDamping);                          { SetRotationDamping }
    constructor Create(AOwner: TOSWCollection); override;                { 0x5F1884 }
    destructor Destroy; override;                                        { 0x5F1900 }
    procedure Assign(Source: TPersistent); override;                     { 0x5F1940 }
    procedure WriteToFiler(Writer: TWriter); override;                   { 0x5F19AC }
    procedure ReadFromFiler(Reader: TReader); override;                  { 0x5F1A34 }
    class function FriendlyName: AnsiString; override;                   { 0x5F1AC8 }
    class function FriendlyDescription: AnsiString; override;            { 0x5F1AF4 }
    class function UniqueItem: Boolean; override;                        { 0x5F1B3C }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); override;              { 0x5F2740 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;         { 0x5F1B40 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;          { 0x5F1B78 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override;     { 0x5F1DB4 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;                 { 0x5F1E04 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;                  { 0x5F1E40 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x5F2080 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;                  { 0x5F20FC LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;                  { 0x5F23E0 SaveToStruct }
    procedure Sub_005F28C8(const DeltaTime: Double; const Accel: TVector);  { ApplyTranslationAcceleration }
    procedure Sub_005F2908(const DeltaTime: Double; const Force: TVector);  { ApplyForce }
    procedure Sub_005F295C(const DeltaTime: Double; TurnDelta, RollDelta, PitchDelta: Single);  { ApplyTorque }
    procedure Sub_005F29B0;                                              { MirrorTranslation }
    procedure Sub_005F29BC(const SurfaceNormal: TVector; Restitution: Single);  { SurfaceBounce }
  published
    property Mass: Single read FMass write FMass;
    property TranslationSpeed: TOSWCoordinates read FTranslationSpeed write dep_005F1AA4;
    property TurnSpeed: Single read FTurnSpeed write FTurnSpeed;
    property RollSpeed: Single read FRollSpeed write FRollSpeed;
    property PitchSpeed: Single read FPitchSpeed write FPitchSpeed;
    property DampingEnabled: Boolean read FDampingEnabled write FDampingEnabled;
    property TranslationDamping: TOSWDamping read FTranslationDamping write dep_005F1AB0;
    property RotationDamping: TOSWDamping read FRotationDamping write dep_005F1ABC;
  end;

function Sub_005F1614(Behaviours: TOSWBehaviours): TOSWBInertia;        { GetOrCreateInertia (behaviours) }
function Sub_005F1648(Obj: TOSWBaseSceneObject): TOSWBInertia;          { GetOrCreateInertia (object) }
{ PORT: unit-level form of the method (callers outside the class use this name) }
procedure Sub_005F29B0(Inertia: TOSWBInertia);

implementation

uses
  D7Compare;

{ 0x5F1614 }
function Sub_005F1614(Behaviours: TOSWBehaviours): TOSWBInertia;
var
  I: Integer;
begin
  I := Sub_004C4B58(Behaviours, TOSWBInertia);
  if I >= 0 then
    Result := TOSWBInertia(Behaviours.Sub_004CC8BC(I))
  else
    Result := TOSWBInertia.Create(Behaviours);
end;

{ 0x5F1648 }
function Sub_005F1648(Obj: TOSWBaseSceneObject): TOSWBInertia;
begin
  Result := Sub_005F1614(Obj.GetBehaviours);
end;

procedure Sub_005F29B0(Inertia: TOSWBInertia);
begin
  Inertia.Sub_005F29B0;
end;

{ ---- TOSWDamping ---- }

constructor TOSWDamping.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

destructor TOSWDamping.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWDamping.Assign(Source: TPersistent);
begin
  if Source is TOSWDamping then
  begin
    FConstant := TOSWDamping(Source).FConstant;
    FLinear := TOSWDamping(Source).FLinear;
    FQuadratic := TOSWDamping(Source).FQuadratic;
  end
  else
    inherited Assign(Source);
end;

{ 0x5F16F8 }
procedure TOSWDamping.Sub_005F16F8(Writer: TWriter);
var
  WriteStuff: Boolean;
begin
  Writer.WriteInteger(0);
  WriteStuff := (FConstant <> 0) or (FLinear <> 0) or (FQuadratic <> 0);
  Writer.WriteBoolean(WriteStuff);
  if WriteStuff then
  begin
    Writer.WriteFloat(FConstant);
    Writer.WriteFloat(FLinear);
    Writer.WriteFloat(FQuadratic);
  end;
end;

{ 0x5F1780 }
procedure TOSWDamping.Sub_005F1780(Reader: TReader);
begin
  Reader.ReadInteger;
  if Reader.ReadBoolean then
  begin
    FConstant := Reader.ReadFloat;
    FLinear := Reader.ReadFloat;
    FQuadratic := Reader.ReadFloat;
  end
  else
  begin
    FConstant := 0;
    FLinear := 0;
    FQuadratic := 0;
  end;
end;

{ 0x5F17D0: integrated in steps of at most 0.01 }
function TOSWDamping.Sub_005F17D0(Speed, DeltaTime: Double): Double;
const
  cStep: Extended = 0.01;
var
  dt: Double;
begin
  while DeltaTime > 0 do
  begin
    if DeltaTime > cStep then
    begin
      dt := 0.01;
      DeltaTime := DeltaTime - cStep;
    end
    else
    begin
      dt := DeltaTime;
      DeltaTime := 0;
    end;
    Speed := Speed - dt * ((FQuadratic * Speed + FLinear) * Speed + FConstant);
  end;
  Result := Speed;
end;

{ 0x5F1868 }
procedure TOSWDamping.Sub_005F1868(AConstant, ALinear, AQuadratic: Single);
begin
  FConstant := AConstant;
  FLinear := ALinear;
  FQuadratic := AQuadratic;
end;

{ ---- TOSWBInertia ---- }

constructor TOSWBInertia.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTranslationSpeed := TOSWCoordinates.Create(Self, NullHmgVector, csVector);
  FMass := 1;
  FDampingEnabled := True;
  FTranslationDamping := TOSWDamping.Create(Self);
  FRotationDamping := TOSWDamping.Create(Self);
end;

destructor TOSWBInertia.Destroy;
begin
  FRotationDamping.Free;
  FTranslationDamping.Free;
  FTranslationSpeed.Free;
  inherited Destroy;
end;

procedure TOSWBInertia.Assign(Source: TPersistent);
begin
  if Source.ClassType = Self.ClassType then
  begin
    FMass := TOSWBInertia(Source).FMass;
    FTranslationSpeed.Assign(TOSWBInertia(Source).FTranslationSpeed);
    FTurnSpeed := TOSWBInertia(Source).FTurnSpeed;
    FRollSpeed := TOSWBInertia(Source).FRollSpeed;
    FPitchSpeed := TOSWBInertia(Source).FPitchSpeed;
    FDampingEnabled := TOSWBInertia(Source).FDampingEnabled;
    FTranslationDamping.Assign(TOSWBInertia(Source).FTranslationDamping);
    FRotationDamping.Assign(TOSWBInertia(Source).FRotationDamping);
  end;
  inherited Assign(Source);
end;

procedure TOSWBInertia.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteFloat(FMass);
  FTranslationSpeed.Sub_00890980(Writer);
  Writer.WriteFloat(FTurnSpeed);
  Writer.WriteFloat(FRollSpeed);
  Writer.WriteFloat(FPitchSpeed);
  Writer.WriteBoolean(FDampingEnabled);
  FTranslationDamping.Sub_005F16F8(Writer);
  FRotationDamping.Sub_005F16F8(Writer);
end;

procedure TOSWBInertia.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  FMass := Reader.ReadFloat;
  FTranslationSpeed.Sub_008909D0(Reader);
  FTurnSpeed := Reader.ReadFloat;
  FRollSpeed := Reader.ReadFloat;
  FPitchSpeed := Reader.ReadFloat;
  FDampingEnabled := Reader.ReadBoolean;
  FTranslationDamping.Sub_005F1780(Reader);
  FRotationDamping.Sub_005F1780(Reader);
end;

procedure TOSWBInertia.dep_005F1AA4(Value: TOSWCoordinates);
begin
  FTranslationSpeed.Assign(Value);
end;

procedure TOSWBInertia.dep_005F1AB0(Value: TOSWDamping);
begin
  FTranslationDamping.Assign(Value);
end;

procedure TOSWBInertia.dep_005F1ABC(Value: TOSWDamping);
begin
  FRotationDamping.Assign(Value);
end;

class function TOSWBInertia.FriendlyName: AnsiString;
begin
  Result := 'Simple Inertia';
end;

class function TOSWBInertia.FriendlyDescription: AnsiString;
begin
  Result := 'A simple translation and rotation inertia';
end;

class function TOSWBInertia.UniqueItem: Boolean;
begin
  Result := True;
end;

procedure TOSWBInertia.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'DampingEnabled') then FDampingEnabled := Value;
end;

procedure TOSWBInertia.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'Mass') then FMass := Value
  else if SameText(AName, 'TurnSpeed') then FTurnSpeed := Value
  else if SameText(AName, 'RollSpeed') then FRollSpeed := Value
  else if SameText(AName, 'PitchSpeed') then FPitchSpeed := Value
  else if SameText(AName, 'TranslationDampingConstant') then FTranslationDamping.FConstant := Value
  else if SameText(AName, 'TranslationDampingLinear') then FTranslationDamping.FLinear := Value
  else if SameText(AName, 'TranslationDampingQuadratic') then FTranslationDamping.FQuadratic := Value
  else if SameText(AName, 'RotationDampingConstant') then FRotationDamping.FConstant := Value
  else if SameText(AName, 'RotationDampingLinear') then FRotationDamping.FLinear := Value
  else if SameText(AName, 'RotationDampingQuadratic') then FRotationDamping.FQuadratic := Value;
end;

procedure TOSWBInertia.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'TranslationSpeed') then FTranslationSpeed.Sub_00890C38(X, Y, Z, W);
end;

function TOSWBInertia.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'DampingEnabled') then
    Result := FDampingEnabled
  else
    Result := False;
end;

function TOSWBInertia.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'Mass') then Result := FMass
  else if SameText(AName, 'TurnSpeed') then Result := FTurnSpeed
  else if SameText(AName, 'RollSpeed') then Result := FRollSpeed
  else if SameText(AName, 'PitchSpeed') then Result := FPitchSpeed
  else if SameText(AName, 'TranslationDampingConstant') then Result := FTranslationDamping.FConstant
  else if SameText(AName, 'TranslationDampingLinear') then Result := FTranslationDamping.FLinear
  else if SameText(AName, 'TranslationDampingQuadratic') then Result := FTranslationDamping.FQuadratic
  else if SameText(AName, 'RotationDampingConstant') then Result := FRotationDamping.FConstant
  else if SameText(AName, 'RotationDampingLinear') then Result := FRotationDamping.FLinear
  else if SameText(AName, 'RotationDampingQuadratic') then Result := FRotationDamping.FQuadratic
  else Result := 0;
end;

procedure TOSWBInertia.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(AName, 'TranslationSpeed') then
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

{ 0x5F20FC: the translation speed is stored into the coordinates directly (no change notification) }
function TOSWBInertia.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  V: TVector;
begin
  if Node <> nil then
  begin
    Name := Node.Sub_00896BAC('Name', Name);
    FDampingEnabled := Node.Sub_008967B4('DampingEnabled', FDampingEnabled);
    FMass := Node.Sub_00896B1C('Mass', FMass);
    FTurnSpeed := Node.Sub_00896B1C('TurnSpeed', FTurnSpeed);
    FRollSpeed := Node.Sub_00896B1C('RollSpeed', FRollSpeed);
    FPitchSpeed := Node.Sub_00896B1C('PitchSpeed', FPitchSpeed);
    FTranslationDamping.FConstant := Node.Sub_00896B1C('TranslationDampingConstant', FTranslationDamping.FConstant);
    FTranslationDamping.FLinear := Node.Sub_00896B1C('TranslationDampingLinear', FTranslationDamping.FLinear);
    FTranslationDamping.FQuadratic := Node.Sub_00896B1C('TranslationDampingQuadratic', FTranslationDamping.FQuadratic);
    FRotationDamping.FConstant := Node.Sub_00896B1C('RotationDampingConstant', FRotationDamping.FConstant);
    FRotationDamping.FLinear := Node.Sub_00896B1C('RotationDampingLinear', FRotationDamping.FLinear);
    FRotationDamping.FQuadratic := Node.Sub_00896B1C('RotationDampingQuadratic', FRotationDamping.FQuadratic);
    V := Node.Sub_00896CD4('TranslationSpeed', FTranslationSpeed.FCoords, 4);
    FTranslationSpeed.FCoords := V;
    Result := True;
  end
  else
    Result := False;
end;

{ 0x5F23E0 }
function TOSWBInertia.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Node.Sub_00896E90('DampingEnabled', FDampingEnabled);
    Node.Sub_0089713C('Mass', FMass);
    Node.Sub_0089713C('TurnSpeed', FTurnSpeed);
    Node.Sub_0089713C('RollSpeed', FRollSpeed);
    Node.Sub_0089713C('PitchSpeed', FPitchSpeed);
    Node.Sub_0089713C('TranslationDampingConstant', FTranslationDamping.FConstant);
    Node.Sub_0089713C('TranslationDampingLinear', FTranslationDamping.FLinear);
    Node.Sub_0089713C('TranslationDampingQuadratic', FTranslationDamping.FQuadratic);
    Node.Sub_0089713C('RotationDampingConstant', FRotationDamping.FConstant);
    Node.Sub_0089713C('RotationDampingLinear', FRotationDamping.FLinear);
    Node.Sub_0089713C('RotationDampingQuadratic', FRotationDamping.FQuadratic);
    Node.Sub_008972DC('TranslationSpeed', FTranslationSpeed.FCoords, 4);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x5F2740 (with the nested 0x5F26B0) }
procedure TOSWBInertia.Sub_004CC5F8(const ProgressTime: TProgressTimes);

  procedure ApplyRotationDamping(var RotationSpeed: Single);
  begin
    if RotationSpeed > 0 then
    begin
      RotationSpeed := FRotationDamping.Sub_005F17D0(RotationSpeed, ProgressTime.deltaTime);
      if NotTrue(RotationSpeed > 0) then RotationSpeed := 0;
    end
    else
    begin
      RotationSpeed := -FRotationDamping.Sub_005F17D0(-RotationSpeed, ProgressTime.deltaTime);
      if RotationSpeed >= 0 then RotationSpeed := 0;   { 5F2730, jb: a NaN stays }
    end;
  end;

var
  TrnVector: TVector;
  Speed, NewSpeed: Double;
  Obj: TOSWBaseSceneObject;
begin
  if FDampingEnabled then
  begin
    Speed := FTranslationSpeed.Sub_00890BDC;
    if Speed > 0 then
    begin
      NewSpeed := FTranslationDamping.Sub_005F17D0(Speed, ProgressTime.deltaTime);
      if NewSpeed > 0 then
      begin
        FTranslationSpeed.Sub_00890BBC(NewSpeed / Speed);
        Sub_004A229C(TrnVector, FTranslationSpeed.FCoords);
      end
      else
      begin
        TrnVector := NullHmgVector;
        FTranslationSpeed.Sub_00890CD0(TrnVector);
      end;
    end
    else
      Sub_004A229C(TrnVector, NullHmgVector);
    ApplyRotationDamping(FTurnSpeed);
    ApplyRotationDamping(FRollSpeed);
    ApplyRotationDamping(FPitchSpeed);
  end
  else
    Sub_004A229C(TrnVector, FTranslationSpeed.FCoords);
  Obj := Sub_004CC5C8;
  Obj.Position.Sub_00890B1C(TrnVector, ProgressTime.deltaTime);
  Obj.TurnAngle := Obj.TurnAngle + FTurnSpeed * ProgressTime.deltaTime;
  Obj.RollAngle := Obj.RollAngle + FRollSpeed * ProgressTime.deltaTime;
  Obj.PitchAngle := Obj.PitchAngle + FPitchSpeed * ProgressTime.deltaTime;
end;

{ 0x5F28C8 }
procedure TOSWBInertia.Sub_005F28C8(const DeltaTime: Double; const Accel: TVector);
begin
  FTranslationSpeed.Sub_00890CD0(Sub_004A2888(FTranslationSpeed.FCoords, Accel, 1, DeltaTime));
end;

{ 0x5F2908 }
procedure TOSWBInertia.Sub_005F2908(const DeltaTime: Double; const Force: TVector);
begin
  if FMass <> 0 then
    FTranslationSpeed.Sub_00890CD0(Sub_004A2888(FTranslationSpeed.FCoords, Force, 1, DeltaTime / FMass));
end;

{ 0x5F295C }
procedure TOSWBInertia.Sub_005F295C(const DeltaTime: Double; TurnDelta, RollDelta, PitchDelta: Single);
var
  F: Double;
begin
  if FMass <> 0 then
  begin
    F := DeltaTime / FMass;
    FTurnSpeed := FTurnSpeed + TurnDelta * F;
    FRollSpeed := FRollSpeed + RollDelta * F;
    FPitchSpeed := FPitchSpeed + PitchDelta * F;
  end;
end;

{ 0x5F29B0 }
procedure TOSWBInertia.Sub_005F29B0;
begin
  FTranslationSpeed.Sub_00890BA4;
end;

{ 0x5F29BC }
procedure TOSWBInertia.Sub_005F29BC(const SurfaceNormal: TVector; Restitution: Single);
var
  F: Single;
begin
  F := Sub_004A29E8(FTranslationSpeed.FCoords, SurfaceNormal);
  if F < 0 then
    FTranslationSpeed.Sub_00890B1C(SurfaceNormal, -F / Sub_004A3278(SurfaceNormal) * (1 + Restitution));
end;

initialization
  Sub_004C41EC(TOSWBInertia);

finalization
  Sub_004C4228(TOSWBInertia);

end.

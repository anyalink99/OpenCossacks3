unit OSWThorFX;

interface

uses OSWPersistentClasses, OSWMisc, OSWScene, OSWTexture, Classes, OSWCollection, OSWSerializer, OSWCadencer, OSWGeometry, SysUtils, OSWState;

type
  TOSWThorFXRenderer = class;
  TOSWBThorFX = class;
  TOSWThorFXManager = class;
  TThorPoint = record // @size $14
    Position: TVector; // @offset $00
    Size: Single; // @offset $10
  end;
  PThorPointArray = ^TThorPointArray;
  TThorPointArray = array[0..107374181] of TThorPoint;
  TCalcPointEvent = procedure(sender: TObject; pointno: Integer; var x, y, z: Single) of object;


  TOSWThorFXManager = class(TOSWCadenceAbleComponent) // @size $4C
  public
    FEffects: TList; // @offset $30
    FPoints: PThorPointArray; // @offset $34
    FCadencer: TOSWCadencer; // @offset $38
    FMaxPoints: Integer; // @offset $3C
    FPointCount: Integer; // @offset $40
    procedure CalcThor(Effect: TOSWBThorFX); // @addr $87E704
    procedure CalcFrac(Effect: TOSWBThorFX; Left, Right: Integer;
      LeftHeight, RightHeight: Single; Axis: Integer); // @addr $87E8BC
  public
    FRenderer: TOSWThorFXRenderer; // @offset $44
    LibManagerName: AnsiString; // @offset $48
    destructor Destroy; override; // @addr $87E4F8
    procedure UnRegisterAllClients; // @addr $87E644
    procedure UnRegisterClient(Effect: TOSWBThorFX); // @addr $87E630
    procedure RegisterClient(Effect: TOSWBThorFX); // @addr $87E608
    procedure ThorInit; // @addr $87E6F0
    procedure SetMaxPoints(Value: Integer); // @addr $87E6A4
    procedure SetRenderer(Value: TOSWThorFXRenderer); // @addr $87E460
    procedure SetCadencer(Value: TOSWCadencer); // @addr $87E678
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $87E598
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $87E5D8
    procedure Assign(Source: TPersistent); override; // @addr $87E550 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $87E6B4 @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $87E48C @slot $2C
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property MaxPoints: Integer read FMaxPoints write SetMaxPoints default 256;
    property Renderer: TOSWThorFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
  end;

  TOSWBThorFX = class(TOSWObjectPostEffect) // @size $50
  public
    destructor Destroy; override; // @addr $87EB10
  public
    FManager: TOSWThorFXManager; // @offset $10
    FTarget: TOSWCoordinates; // @offset $14
    FTargetObject: TOSWBaseSceneObject; // @offset $18
    FOffset: TOSWCoordinates; // @offset $1C
    FGlowSize: Single; // @offset $20
    FCoreSize: Single; // @offset $24
    FVibrate: Single; // @offset $28
    FWildness: Single; // @offset $2C
    FInnerColor: TOSWColor; // @offset $30
    FOuterColor: TOSWColor; // @offset $34
    FCoreColor: TOSWColor; // @offset $38
    FCore: Boolean; // @offset $3C
    FGlow: Boolean; // @offset $3D
    FZWrite: Boolean; // @offset $3E
    FZTest: Boolean; // @offset $3F
    FOnCalcPoint: TCalcPointEvent; // @offset $40
    FCoreBlendingMode: TBlendingMode; // @offset $48
    FGlowBlendingMode: TBlendingMode; // @offset $49
    FOnCalcPointState: AnsiString; // @offset $4C
    function StoreVibrate: Boolean; // @addr $880328
    function StoreCoreSize: Boolean; // @addr $880310
    function StoreGlowSize: Boolean; // @addr $8802F8
    procedure SetOffset(Value: TOSWCoordinates); // @addr $880470
    procedure SetTarget(Value: TOSWCoordinates); // @addr $880464
    procedure AssignData(Source: TPersistent); // @addr $88037C
    procedure SetManager(Value: TOSWThorFXManager); // @addr $88047C
    procedure SetInnerColor(Value: TOSWColor); // @addr $880340
    procedure SetOuterColor(Value: TOSWColor); // @addr $880354
    procedure SetCoreColor(Value: TOSWColor); // @addr $880368
    procedure Assign(Source: TPersistent); override; // @addr $88042C @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $87FF38 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $8800D8 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $87E9D0 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $87EB68 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $87EB8C @slot $24
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $87EBB0 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $87EC50 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $87EC88 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $87ED44 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $87EF28 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $87EFE4 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $87F058 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $87F0F8 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $87F134 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $87F1F4 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $87F2C8 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $87F3D8 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $87F47C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $87FA80 @slot $6C
    procedure ApplyBlendingMode(var RCI: TRenderContextInfo; Mode: TBlendingMode); // @addr $8804A4
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $88059C @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $88114C @slot $90
  published
    property Manager: TOSWThorFXManager read FManager write SetManager;
    property Target: TOSWCoordinates read FTarget write SetTarget;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write FTargetObject;
    property Offset: TOSWCoordinates read FOffset write SetOffset;
    property GlowSize: Single read FGlowSize write FGlowSize stored StoreGlowSize;
    property CoreSize: Single read FCoreSize write FCoreSize stored StoreCoreSize;
    property Vibrate: Single read FVibrate write FVibrate stored StoreVibrate;
    property InnerColor: TOSWColor read FInnerColor write SetInnerColor;
    property OuterColor: TOSWColor read FOuterColor write SetOuterColor;
    property CoreColor: TOSWColor read FCoreColor write SetCoreColor;
    property Core: Boolean read FCore write FCore;
    property Glow: Boolean read FGlow write FGlow;
    property Wildness: Single read FWildness write FWildness;
    property ZWrite: Boolean read FZWrite write FZWrite default False;
    property ZTest: Boolean read FZTest write FZTest default True;
    property OnCalcPoint: TCalcPointEvent read FOnCalcPoint write FOnCalcPoint;
    property OnCalcPointState: AnsiString read FOnCalcPointState write FOnCalcPointState;
    property CoreBlendingMode: TBlendingMode read FCoreBlendingMode write FCoreBlendingMode;
    property GlowBlendingMode: TBlendingMode read FGlowBlendingMode write FGlowBlendingMode;
  end;

  TOSWThorFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $881260 @slot $90
  public
    FManagers: TPersistentObjectList; // @offset $A0
    destructor Destroy; override; // @addr $881228
    procedure UnRegisterAll; // @addr $8811A4
    procedure UnRegisterManager(Manager: TOSWThorFXManager); // @addr $881198
    procedure RegisterManager(Manager: TOSWThorFXManager); // @addr $881170
    constructor Create(AOwner: TComponent); override; // @addr $8811D0 @slot $2C
  end;

function GetOrCreateThorFX(SceneObject: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX; // @addr $881310

function GetThorFX(SceneObject: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX; // @addr $8813AC

implementation

uses XGameObject, XParticleFX, XProject, OSWOpenGL, OSWXOpenGL, OSWVectorLists{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};




{ @routine $87E460 TOSWThorFXManager_SetRenderer }
procedure TOSWThorFXManager.SetRenderer(Value: TOSWThorFXRenderer);
begin
  if Value <> FRenderer then
  begin
    if Assigned(FRenderer) then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if Assigned(FRenderer) then
      FRenderer.RegisterManager(Self);
  end;
end;
{ @end $87E460 }

{ @routine $87E48C TOSWThorFXManager_Create }
constructor TOSWThorFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FMaxPoints := 64;
  FRenderer := nil;
  FCadencer := nil;
  LibManagerName := '';
  ThorInit;
end;
{ @end $87E48C }

{ @routine $87E4F8 TOSWThorFXManager_Destroy }
destructor TOSWThorFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FreeMem(FPoints);
  FEffects.Free;
  inherited Destroy;
end;
{ @end $87E4F8 }

{ @routine $87E550 TOSWThorFXManager_Assign }
procedure TOSWThorFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWThorFXManager then
    with TOSWThorFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetMaxPoints(FMaxPoints);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
    end;
end;
{ @end $87E550 }

{ @routine $87E598 TOSWThorFXManager_LoadFromStruct }
function TOSWThorFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    SetMaxPoints(Node.ReadAsInteger('MaxPoints', 64));
    Result := True;
  end;
end;
{ @end $87E598 }

{ @routine $87E5D8 TOSWThorFXManager_SaveToStruct }
function TOSWThorFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.WriteAsInteger('MaxPoints', FMaxPoints);
    Result := True;
  end;
end;
{ @end $87E5D8 }

{ @routine $87E608 TOSWThorFXManager_RegisterClient }
procedure TOSWThorFXManager.RegisterClient(Effect: TOSWBThorFX);
begin
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
  end;
end;
{ @end $87E608 }

{ @routine $87E630 TOSWThorFXManager_UnRegisterClient }
procedure TOSWThorFXManager.UnRegisterClient(Effect: TOSWBThorFX);
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    FEffects.Remove(Effect);
  end;
end;
{ @end $87E630 }

{ @routine $87E644 TOSWThorFXManager_UnRegisterAllClients }
procedure TOSWThorFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
    TOSWBThorFX(FEffects[I]).FManager := nil;
  FEffects.Clear;
end;
{ @end $87E644 }

{ @routine $87E678 TOSWThorFXManager_SetCadencer }
procedure TOSWThorFXManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if Assigned(FCadencer) then
      FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if Assigned(FCadencer) then
      FCadencer.Subscribe(Self);
  end;
end;
{ @end $87E678 }

{ @routine $87E6A4 TOSWThorFXManager_SetMaxPoints }
procedure TOSWThorFXManager.SetMaxPoints(Value: Integer);
begin
  if Value <> FMaxPoints then
  begin
    FMaxPoints := Value;
    ThorInit;
  end;
end;
{ @end $87E6A4 }

{ @routine $87E6B4 TOSWThorFXManager_Notification }
procedure TOSWThorFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      SetCadencer(nil)
    else if AComponent = FRenderer then
      SetRenderer(nil);
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $87E6B4 }

{ @routine $87E6F0 TOSWThorFXManager_ThorInit }
procedure TOSWThorFXManager.ThorInit;
begin
  ReallocMem(FPoints, FMaxPoints * SizeOf(TThorPoint));
end;
{ @end $87E6F0 }

{ @routine $87E704 TOSWThorFXManager_CalcThor }
procedure TOSWThorFXManager.CalcThor(Effect: TOSWBThorFX);
var
  I: Integer;
  Point, Axis, Aim: TVector;
  Z, Pitch, Turn, Length: Single;
begin
  for I := 0 to FMaxPoints - 1 do
    SetVector(FPoints^[I].Position, 0, 0, 0, 0);
  CalcFrac(Effect, 0, FMaxPoints - 1, 0, 0, 0);
  CalcFrac(Effect, 0, FMaxPoints - 1, 0, 0, 1);
  if Assigned(Effect.FTargetObject) and (Effect.OwnerBaseSceneObject <> nil) then
    Aim := Effect.OwnerBaseSceneObject.AbsoluteToLocal(Effect.FTargetObject.GetAbsolutePosition)
  else
    SetVector(Aim, Effect.FTarget.FCoords[0], Effect.FTarget.FCoords[1], Effect.FTarget.FCoords[2], 0);
  Length := VectorLength(Aim);
  NormalizeVector(Aim);
  Pitch := ArcCos(Aim[2]);
  Turn := OSWGeometry.ArcTan2(Aim[0], Aim[1]);
  I := 0;
  while I < FMaxPoints do
  begin
    Z := I / FMaxPoints * Length;
    Point := FPoints^[I].Position;
    Point[2] := Z;
    if Assigned(Effect.OnCalcPoint) then
      Effect.OnCalcPoint(Effect, I, Point[0], Point[1], Point[2]);
    SetVector(Axis, 1, 0, 0, 0);
    RotateVector(Point, Axis, Pitch);
    SetVector(Axis, 0, 0, 1, 0);
    RotateVector(Point, Axis, Turn);
    FPoints^[I].Position := Point;
    Inc(I);
  end;
  FPointCount := FMaxPoints;
end;
{ @end $87E704 }

{ @routine $87E8BC TOSWThorFXManager_CalcFrac }
procedure TOSWThorFXManager.CalcFrac(Effect: TOSWBThorFX; Left, Right: Integer;
  LeftHeight, RightHeight: Single; Axis: Integer);
var
  Height: Single;
  Middle, Remainder: Integer;
  Span: Single;
begin
  Middle := (Left + Right) div 2;
  Remainder := (Left + Right) mod 2;
  Span := (Right - Left) / FMaxPoints;
  Height := Random * (Span * Effect.FWildness) + (LeftHeight + RightHeight) / 2 -
    Span * Effect.FWildness / 2;
  FPoints^[Middle].Position[Axis] := Random * Effect.FVibrate - Effect.FVibrate / 2 + Height;
  if Remainder = 1 then
    FPoints^[Right - 1].Position[Axis] := FPoints^[Right].Position[Axis];
  if Middle - Left > 1 then
    CalcFrac(Effect, Left, Middle, LeftHeight, Height, Axis);
  if Right - Middle > 1 then
    CalcFrac(Effect, Middle, Right, Height, RightHeight, Axis);
end;
{ @end $87E8BC }

{ @routine $87E9D0 TOSWBThorFX_Create }
constructor TOSWBThorFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FTargetObject := nil;
  FTarget := TOSWCoordinates.CreateInitialized(Self, VectorMake(0, 1, 0, 0), csUnknown);
  FOffset := TOSWCoordinates.CreateInitialized(Self, VectorMake(0, 0, 0, 0), csUnknown);
  FGlowSize := 0.2;
  FCoreSize := 0.05;
  FVibrate := 0;
  FWildness := 1;
  FInnerColor := TOSWColor.Create(Self);
  FInnerColor.Initialize(clrWhite);
  FOuterColor := TOSWColor.Create(Self);
  FOuterColor.Initialize(clrBlue);
  FOuterColor.SetColorComponent(3, 0);
  FCoreColor := TOSWColor.Create(Self);
  FCoreColor.Initialize(clrWhite);
  FCore := True;
  FGlow := True;
  FZWrite := False;
  FZTest := True;
  FOnCalcPointState := '';
  FCoreBlendingMode := bmOpaque;
  FGlowBlendingMode := bmAdditive;
end;
{ @end $87E9D0 }

{ @routine $87EB10 TOSWBThorFX_Destroy }
destructor TOSWBThorFX.Destroy;
begin
  SetManager(nil);
  FInnerColor.Free;
  FOuterColor.Free;
  FCoreColor.Free;
  FTarget.Free;
  FOffset.Free;
  inherited Destroy;
end;
{ @end $87EB10 }

{ @routine $87EB68 TOSWBThorFX_FriendlyName }
class function TOSWBThorFX.FriendlyName: AnsiString;
begin
  Result := 'ThorFX';
end;
{ @end $87EB68 }

{ @routine $87EB8C TOSWBThorFX_FriendlyDescription }
class function TOSWBThorFX.FriendlyDescription: AnsiString;
begin
  Result := 'ThorFX';
end;
{ @end $87EB8C }

{ @routine $87EBB0 TOSWBThorFX_SetBoolProperty }
procedure TOSWBThorFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Core') then
    FCore := Value
  else if SameText(Key, 'Glow') then
    FGlow := Value
  else if SameText(Key, 'ZWrite') then
    FZWrite := Value
  else if SameText(Key, 'ZTest') then
    FZTest := Value;
end;
{ @end $87EBB0 }

{ @routine $87EC50 TOSWBThorFX_SetIntProperty }
procedure TOSWBThorFX.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'TargetObject') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    FTargetObject := TOSWBaseSceneObject(ScriptHandleToObj(Value, TOSWBaseSceneObject));
    {$ELSE}
    FTargetObject := TOSWBaseSceneObject(Value);
    {$ENDIF}{$ENDIF}
end;
{ @end $87EC50 }

{ @routine $87EC88 TOSWBThorFX_SetFloatProperty }
procedure TOSWBThorFX.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'GlowSize') then
    FGlowSize := Value
  else if SameText(Key, 'CoreSize') then
    FCoreSize := Value
  else if SameText(Key, 'Vibrate') then
    FVibrate := Value
  else if SameText(Key, 'Wildness') then
    FWildness := Value;
end;
{ @end $87EC88 }

{ @routine $87ED44 TOSWBThorFX_SetStringProperty }
procedure TOSWBThorFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
var
  Mode: Byte;
begin
  if SameText(Value, 'bmOpaque') then
    Mode := 0
  else if SameText(Value, 'bmTransparency') then
    Mode := 1
  else if SameText(Value, 'bmAdditive') then
    Mode := 2
  else if SameText(Value, 'bmAlphaTest50') then
    Mode := 3
  else if SameText(Value, 'bmAlphaTest100') then
    Mode := 4
  else if SameText(Value, 'bmModulate') then
    Mode := 5
  else
    Mode := 0;
  if SameText(Key, 'CoreBlendingMode') then
    FCoreBlendingMode := TBlendingMode(Mode)
  else if SameText(Key, 'GlowBlendingMode') then
    FGlowBlendingMode := TBlendingMode(Mode)
  else if SameText(Key, 'OnCalcPointState') then
    FOnCalcPointState := Value;
end;
{ @end $87ED44 }

{ @routine $87EF28 TOSWBThorFX_SetVectorProperty }
procedure TOSWBThorFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'InnerColor') then
    FInnerColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'OuterColor') then
    FOuterColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'CoreColor') then
    FCoreColor.SetColor(X, Y, Z, W);
end;
{ @end $87EF28 }

{ @routine $87EFE4 TOSWBThorFX_SetAffineVectorProperty }
procedure TOSWBThorFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Target') then
    FTarget.SetPoint(X, Y, Z)
  else if SameText(Key, 'Offset') then
    FOffset.SetPoint(X, Y, Z);
end;
{ @end $87EFE4 }

{ @routine $87F058 TOSWBThorFX_GetBoolProperty }
function TOSWBThorFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Core') then
    Result := FCore
  else if SameText(Key, 'Glow') then
    Result := FGlow
  else if SameText(Key, 'ZWrite') then
    Result := FZWrite
  else if SameText(Key, 'ZTest') then
    Result := FZTest
  else
    Result := False;
end;
{ @end $87F058 }

{ @routine $87F0F8 TOSWBThorFX_GetIntProperty }
function TOSWBThorFX.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'TargetObject') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptObjToHandle(FTargetObject)
    {$ELSE}
    Result := Integer(FTargetObject)
    {$ENDIF}{$ENDIF}
  else
    Result := 0;
end;
{ @end $87F0F8 }

{ @routine $87F134 TOSWBThorFX_GetFloatProperty }
function TOSWBThorFX.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'GlowSize') then
    Result := FGlowSize
  else if SameText(Key, 'CoreSize') then
    Result := FCoreSize
  else if SameText(Key, 'Vibrate') then
    Result := FVibrate
  else if SameText(Key, 'Wildness') then
    Result := FWildness
  else
    Result := 0;
end;
{ @end $87F134 }

{ @routine $87F1F4 TOSWBThorFX_GetStringProperty }
function TOSWBThorFX.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'CoreBlendingMode') then
    Result := cTBlendingMode[Ord(FCoreBlendingMode)]
  else if SameText(Key, 'GlowBlendingMode') then
    Result := cTBlendingMode[Ord(FGlowBlendingMode)]
  else if SameText(Key, 'OnCalcPointState') then
    Result := FOnCalcPointState
  else
    Result := '';
end;
{ @end $87F1F4 }

{ @routine $87F2C8 TOSWBThorFX_GetVectorProperty }
procedure TOSWBThorFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'InnerColor') then
  begin
    X := FInnerColor.Channels[0];
    Y := FInnerColor.Channels[1];
    Z := FInnerColor.Channels[2];
    W := FInnerColor.Channels[3];
  end
  else if SameText(Key, 'OuterColor') then
  begin
    X := FOuterColor.Channels[0];
    Y := FOuterColor.Channels[1];
    Z := FOuterColor.Channels[2];
    W := FOuterColor.Channels[3];
  end
  else if SameText(Key, 'CoreColor') then
  begin
    X := FCoreColor.Channels[0];
    Y := FCoreColor.Channels[1];
    Z := FCoreColor.Channels[2];
    W := FCoreColor.Channels[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $87F2C8 }

{ @routine $87F3D8 TOSWBThorFX_GetAffineVectorProperty }
procedure TOSWBThorFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Target') then
  begin
    X := FTarget.FCoords[0];
    Y := FTarget.FCoords[1];
    Z := FTarget.FCoords[2];
  end
  else if SameText(Key, 'Offset') then
  begin
    X := FOffset.FCoords[0];
    Y := FOffset.FCoords[1];
    Z := FOffset.FCoords[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $87F3D8 }

{ @routine $87F47C TOSWBThorFX_LoadFromStruct }
function TOSWBThorFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Item: TXPFXItem;
  ManagerName: AnsiString;
  TargetChild: Boolean;
  ObjectName, PlayerName: AnsiString;
  ObjectID: Integer;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxThor) then
        SetManager(TOSWThorFXManager(Item.FManager));
    end;
    if Assigned(FTargetObject) and (FTargetObject is TXGameObject) then
    begin
      TargetChild := Node.ReadAsBoolean('TargetObjChild', not TXGameObject(FTargetObject).FActive);
      ObjectID := Node.ReadAsInteger('TargetObjUID', TXGameObject(FTargetObject).FUniqueID);
      ObjectName := Node.ReadAsString('TargetObjCustom', TXGameObject(FTargetObject).GetCustomName);
      PlayerName := Node.ReadAsString('TargetObjPlayer', TXGameObject(FTargetObject).GetPlayerName);
    end
    else
    begin
      TargetChild := Node.ReadAsBoolean('TargetObjChild', False);
      ObjectID := Node.ReadAsInteger('TargetObjUID', 0);
      ObjectName := Node.ReadAsString('TargetObjCustom', '');
      PlayerName := Node.ReadAsString('TargetObjPlayer', '');
    end;
    if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
    begin
      if (ObjectName <> '') and (Byte(TargetChild) <> 0) then
        FTargetObject := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(ObjectName, True)
      else if ObjectID > 0 then
        FTargetObject := gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID)
      else if ObjectName <> '' then
        FTargetObject := TOSWBaseSceneObject(gProject.FPlayers.GetGameObject(PlayerName, ObjectName))
      else
        FTargetObject := nil;
    end
    else
      FTargetObject := nil;
    FTarget.SetDirectAffine(Node.ReadAsAffineVector('Target', FTarget.GetDirectAffine, 3));
    FOffset.SetDirectAffine(Node.ReadAsAffineVector('Offset', FOffset.GetDirectAffine, 3));
    FGlowSize := Node.ReadAsSingle('GlowSize', FGlowSize);
    FCoreSize := Node.ReadAsSingle('CoreSize', FCoreSize);
    FVibrate := Node.ReadAsSingle('Vibrate', FVibrate);
    FWildness := Node.ReadAsSingle('Wildness', FWildness);
    FInnerColor.Channels := Node.ReadAsVector('InnerColor', FInnerColor.Channels, 4);
    FOuterColor.Channels := Node.ReadAsVector('OuterColor', FOuterColor.Channels, 4);
    FCoreColor.Channels := Node.ReadAsVector('CoreColor', FCoreColor.Channels, 4);
    FCore := Node.ReadAsBoolean('Core', FCore);
    FGlow := Node.ReadAsBoolean('Glow', FGlow);
    FZWrite := Node.ReadAsBoolean('ZWrite', FZWrite);
    FZTest := Node.ReadAsBoolean('ZTest', FZTest);
    FOnCalcPointState := Node.ReadAsString('OnCalcPointState', FOnCalcPointState);
    FCoreBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('CoreBlendingMode', ''), Ord(FCoreBlendingMode)));
    FGlowBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('GlowBlendingMode', ''), Ord(FGlowBlendingMode)));
    Result := True;
  end
  else
    Result := False;
end;
{ @end $87F47C }

{ @routine $87FA80 TOSWBThorFX_SaveToStruct }
function TOSWBThorFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    if Assigned(FTargetObject) and (FTargetObject is TXGameObject) then
    begin
      Node.WriteAsBoolean('TargetObjChild', not TXGameObject(FTargetObject).FActive);
      Node.WriteAsInteger('TargetObjUID', TXGameObject(FTargetObject).FUniqueID);
      Node.WriteAsString('TargetObjCustom', TXGameObject(FTargetObject).GetCustomName);
      Node.WriteAsString('TargetObjPlayer', TXGameObject(FTargetObject).GetPlayerName);
    end
    else
    begin
      Node.WriteAsBoolean('TargetObjChild', False);
      Node.WriteAsInteger('TargetObjUID', 0);
      Node.WriteAsString('TargetObjCustom', '');
      Node.WriteAsString('TargetObjPlayer', '');
    end;
    Node.WriteAsAffineVector('Target', FTarget.GetDirectAffine, 3);
    Node.WriteAsAffineVector('Offset', FOffset.GetDirectAffine, 3);
    Node.WriteAsSingle('GlowSize', FGlowSize);
    Node.WriteAsSingle('CoreSize', FCoreSize);
    Node.WriteAsSingle('Vibrate', FVibrate);
    Node.WriteAsSingle('Wildness', FWildness);
    Node.WriteAsVector('InnerColor', FInnerColor.Channels, 4);
    Node.WriteAsVector('OuterColor', FOuterColor.Channels, 4);
    Node.WriteAsVector('CoreColor', FCoreColor.Channels, 4);
    Node.WriteAsBoolean('Core', FCore);
    Node.WriteAsBoolean('Glow', FGlow);
    Node.WriteAsBoolean('ZWrite', FZWrite);
    Node.WriteAsBoolean('ZTest', FZTest);
    Node.WriteAsString('OnCalcPointState', FOnCalcPointState);
    Node.WriteAsString('CoreBlendingMode', cTBlendingMode[Ord(FCoreBlendingMode)]);
    Node.WriteAsString('GlowBlendingMode', cTBlendingMode[Ord(FGlowBlendingMode)]);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $87FA80 }

{ @routine $87FF38 TOSWBThorFX_WriteToFiler }
procedure TOSWBThorFX.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  if Assigned(FTargetObject) and (FTargetObject is TXGameObject) then
begin
  Writer.WriteBoolean(not TXGameObject(FTargetObject).FActive);
  Writer.WriteInteger(TXGameObject(FTargetObject).FUniqueID);
  Writer.WriteString(TXGameObject(FTargetObject).GetCustomName);
  Writer.WriteString(TXGameObject(FTargetObject).GetPlayerName);
end
else
begin
  Writer.WriteBoolean(False);
  Writer.WriteInteger(0);
  Writer.WriteString('');
  Writer.WriteString('');
end;
  FTarget.WriteToFiler(Writer);
  FOffset.WriteToFiler(Writer);
  Writer.WriteSingle(FGlowSize);
  Writer.WriteSingle(FCoreSize);
  Writer.WriteSingle(FVibrate);
  Writer.WriteSingle(FWildness);
  FInnerColor.WriteToFiler(Writer);
  FOuterColor.WriteToFiler(Writer);
  FCoreColor.WriteToFiler(Writer);
  Writer.WriteBoolean(FCore);
  Writer.WriteBoolean(FGlow);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteString(FOnCalcPointState);
  Writer.WriteInteger(Ord(FCoreBlendingMode));
  Writer.WriteInteger(Ord(FGlowBlendingMode));
end;
{ @end $87FF38 }

{ @routine $8800D8 TOSWBThorFX_ReadFromFiler }
procedure TOSWBThorFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
  TargetChild: Boolean;
  ObjectName, PlayerName: AnsiString;
  ObjectID: Integer;
begin
  inherited;
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxThor) then
      SetManager(TOSWThorFXManager(Item.FManager));
  end;
  TargetChild := Reader.ReadBoolean;
  ObjectID := Reader.ReadInteger;
  ObjectName := Reader.ReadString;
  PlayerName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if (ObjectName <> '') and (Byte(TargetChild) <> 0) then
      FTargetObject := TXGameObject(OwnerBaseSceneObject).FindChildGameObject(ObjectName, True)
    else if ObjectID > 0 then
      FTargetObject := gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID)
    else if ObjectName <> '' then
      FTargetObject := TOSWBaseSceneObject(gProject.FPlayers.GetGameObject(PlayerName, ObjectName))
    else
      FTargetObject := nil;
  end
  else
    FTargetObject := nil;
  FTarget.ReadFromFiler(Reader);
  FOffset.ReadFromFiler(Reader);
  FGlowSize := Reader.ReadSingle;
  FCoreSize := Reader.ReadSingle;
  FVibrate := Reader.ReadSingle;
  FWildness := Reader.ReadSingle;
  FInnerColor.ReadFromFiler(Reader);
  FOuterColor.ReadFromFiler(Reader);
  FCoreColor.ReadFromFiler(Reader);
  FCore := Reader.ReadBoolean;
  FGlow := Reader.ReadBoolean;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FOnCalcPointState := Reader.ReadString;
  FCoreBlendingMode := TBlendingMode(Reader.ReadInteger);
  FGlowBlendingMode := TBlendingMode(Reader.ReadInteger);
end;
{ @end $8800D8 }

{ @routine $8802F8 TOSWBThorFX_StoreGlowSize }
function TOSWBThorFX.StoreGlowSize: Boolean;
begin
  Result := FGlowSize <> 1;
end;
{ @end $8802F8 }

{ @routine $880310 TOSWBThorFX_StoreCoreSize }
function TOSWBThorFX.StoreCoreSize: Boolean;
begin
  Result := FCoreSize <> 1;
end;
{ @end $880310 }

{ @routine $880328 TOSWBThorFX_StoreVibrate }
function TOSWBThorFX.StoreVibrate: Boolean;
begin
  Result := FVibrate <> 1;
end;
{ @end $880328 }

{ @routine $880340 TOSWBThorFX_SetInnerColor }
procedure TOSWBThorFX.SetInnerColor(Value: TOSWColor);
begin
  if Value <> FInnerColor then
  begin
    FInnerColor.SetColorVector(Value.Channels);
  end;
end;
{ @end $880340 }

{ @routine $880354 TOSWBThorFX_SetOuterColor }
procedure TOSWBThorFX.SetOuterColor(Value: TOSWColor);
begin
  if Value <> FOuterColor then
  begin
    FOuterColor.SetColorVector(Value.Channels);
  end;
end;
{ @end $880354 }

{ @routine $880368 TOSWBThorFX_SetCoreColor }
procedure TOSWBThorFX.SetCoreColor(Value: TOSWColor);
begin
  if Value <> FCoreColor then
  begin
    FCoreColor.SetColorVector(Value.Channels);
  end;
end;
{ @end $880368 }

{ @routine $88037C TOSWBThorFX_AssignData }
procedure TOSWBThorFX.AssignData(Source: TPersistent);
begin
  if Source is TOSWBThorFX then
    with TOSWBThorFX(Source) do
    begin
      Self.FTargetObject := FTargetObject;
      Self.FTarget.Assign(FTarget);
      Self.FOffset.Assign(FOffset);
      Self.FGlowSize := FGlowSize;
      Self.FCoreSize := FCoreSize;
      Self.FVibrate := FVibrate;
      Self.FWildness := FWildness;
      Self.SetInnerColor(FInnerColor);
      Self.SetOuterColor(FOuterColor);
      Self.SetCoreColor(FCoreColor);
      Self.FCore := FCore;
      Self.FGlow := FGlow;
      Self.FZWrite := FZWrite;
      Self.FZTest := FZTest;
      Self.FOnCalcPointState := FOnCalcPointState;
      Self.OnCalcPoint := OnCalcPoint;
      Self.FCoreBlendingMode := FCoreBlendingMode;
      Self.FGlowBlendingMode := FGlowBlendingMode;
    end;
end;
{ @end $88037C }

{ @routine $88042C TOSWBThorFX_Assign }
procedure TOSWBThorFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBThorFX then
  begin
    SetManager(TOSWBThorFX(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $88042C }

{ @routine $880464 TOSWBThorFX_SetTarget }
procedure TOSWBThorFX.SetTarget(Value: TOSWCoordinates);
begin
  FTarget.Assign(Value);
end;
{ @end $880464 }

{ @routine $880470 TOSWBThorFX_SetOffset }
procedure TOSWBThorFX.SetOffset(Value: TOSWCoordinates);
begin
  FOffset.Assign(Value);
end;
{ @end $880470 }

{ @routine $88047C TOSWBThorFX_SetManager }
procedure TOSWBThorFX.SetManager(Value: TOSWThorFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $88047C }

{ @routine $8804A4 TOSWBThorFX_ApplyBlendingMode }
procedure TOSWBThorFX.ApplyBlendingMode(var RCI: TRenderContextInfo; Mode: TBlendingMode);
begin
  case Mode of
    bmOpaque:
      begin
        RCI.States.Disable(stBlend);
        RCI.States.Disable(stAlphaTest);
      end;
    bmTransparency:
      begin
        RCI.States.Enable(stBlend);
        RCI.States.Enable(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      end;
    bmAdditive:
      begin
        RCI.States.Enable(stBlend);
        RCI.States.Enable(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
      end;
    bmAlphaTest50:
      begin
        RCI.States.Disable(stBlend);
        RCI.States.Enable(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
      end;
    bmAlphaTest100:
      begin
        RCI.States.Disable(stBlend);
        RCI.States.Enable(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 1);
      end;
    bmModulate:
      begin
        RCI.States.Enable(stBlend);
        RCI.States.Enable(stAlphaTest);
        RCI.States.SetBlendFunc(bfDstColor, bfZero);
      end;
  end;
end;
{ @end $8804A4 }

{ @routine $88059C TOSWBThorFX_Render }
procedure TOSWBThorFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
type
  PThorPoint = ^TThorPoint;
var
  PointCount, I: Integer;
  Distances: TSingleList;
  SortedPoints: TList;
  Point: PThorPoint;
  Row: Integer;
  SavedBlendSource: TBlendFunction;
  SavedBlendDestination: TDstBlendFunction;
  SavedDepthFunc: TComparisonFunction;
  CurrentInnerColor: TVector;
  LastTranslation: TAffineVector;
  ModelView: TMatrix;
  GlowX, GlowY, CoreX, CoreY: TVector;
  InnerColor, OuterColor, CoreColor: TVector;
  Position, UnsortedPosition: TAffineVector;
  PreviousColor: TVector;
  SavedAlphaReference: Single;
  SavedAlphaFunc: TComparisonFunction;
  SavedCullFace, SavedTexture, SavedLighting, SavedBlend: Boolean;
  SavedDepthWrite, SavedDepthTest, SavedAlphaTest: Boolean;
begin
  if FManager = nil then Exit;
  if not OwnerHierarchicalVisibility then Exit;
  FManager.CalcThor(Self);
  PointCount := FManager.FPointCount;
  if PointCount > 1 then
  begin
    glGetFloatv($0B00, @PreviousColor);
    SavedCullFace := stCullFace in RCI.States.EnabledStates;
    SavedTexture := stTexture2D in RCI.States.EnabledStates;
    SavedLighting := stLighting in RCI.States.EnabledStates;
    SavedBlend := stBlend in RCI.States.EnabledStates;
    SavedBlendSource := RCI.States.BlendSourceAlpha;
    SavedBlendDestination := RCI.States.BlendDestinationAlpha;
    SavedDepthFunc := RCI.States.DepthFunc;
    SavedDepthWrite := RCI.States.DepthWriteMask;
    SavedDepthTest := stDepthTest in RCI.States.EnabledStates;
    SavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
    SavedAlphaFunc := RCI.States.AlphaFunction;
    SavedAlphaReference := RCI.States.AlphaReference;
    RCI.States.Disable(stCullFace);
    RCI.States.Disable(stTexture2D);
    RCI.States.Disable(stLighting);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
    RCI.States.Enable(stBlend);

    Distances := TSingleList.Create;
    SortedPoints := TList.Create;
    for I := 0 to PointCount - 1 do
    begin
      Point := @FManager.FPoints^[I];
      Distances.Add(VectorDotProduct(RCI.CameraDirection, Point^.Position));
      SortedPoints.Add(Point);
    end;
    QuickSortLists(0, PointCount - 1, Distances, SortedPoints);
    glGetFloatv($0BA6, @ModelView);
    for Row := 0 to 2 do
    begin
      GlowX[Row] := ModelView[Row, 0] * FGlowSize;
      GlowY[Row] := ModelView[Row, 1] * FGlowSize;
      CoreX[Row] := ModelView[Row, 0] * FCoreSize;
      CoreY[Row] := ModelView[Row, 1] * FCoreSize;
    end;
    LastTranslation := NullVector;
    SetVector(CurrentInnerColor, FInnerColor.Channels);
    RCI.States.Disable(stLighting);
    RCI.States.SetDepthFunc(cfLEqual);
    if not FZWrite then
      RCI.States.SetDepthWriteMask(False);
    if not FZTest then
      RCI.States.Disable(stDepthTest);
    InnerColor := FInnerColor.Channels;
    OuterColor := FOuterColor.Channels;
    CoreColor := FCoreColor.Channels;
    InnerColor[3] := ClampValue(GetOwnerAlphaBlend, 0, 1) * InnerColor[3];
    OuterColor[3] := ClampValue(GetOwnerAlphaBlend, 0, 1) * OuterColor[3];
    CoreColor[3] := ClampValue(GetOwnerAlphaBlend, 0, 1) * CoreColor[3];

    if FCore then
    begin
      ApplyBlendingMode(RCI, FCoreBlendingMode);
      for I := PointCount - 1 downto 0 do
      begin
        Point := SortedPoints[I];
        SetVector(Position, Point^.Position);
        Point := @FManager.FPoints^[I];
        SetVector(UnsortedPosition, Point^.Position);
        glBegin(6);
        glColor4fv(@CoreColor);
        glVertex3f(Position[0], Position[1], Position[2]);
        glColor4fv(@CoreColor);
        glVertex3f(CoreX[0] + CoreY[0] + Position[0],
          CoreX[1] + CoreY[1] + Position[1],
          CoreX[2] + CoreY[2] + Position[2]);
        glVertex3f(CoreX[0] * 1.4 + Position[0],
          CoreX[1] * 1.4 + Position[1],
          CoreX[2] * 1.4 + Position[2]);
        glVertex3f(CoreX[0] - CoreY[0] + Position[0],
          CoreX[1] - CoreY[1] + Position[1],
          CoreX[2] - CoreY[2] + Position[2]);
        glVertex3f(-CoreY[0] * 1.4 + Position[0],
          -CoreY[1] * 1.4 + Position[1],
          -CoreY[2] * 1.4 + Position[2]);
        glVertex3f(-CoreX[0] - CoreY[0] + Position[0],
          -CoreX[1] - CoreY[1] + Position[1],
          -CoreX[2] - CoreY[2] + Position[2]);
        glVertex3f(-CoreX[0] * 1.4 + Position[0],
          -CoreX[1] * 1.4 + Position[1],
          -CoreX[2] * 1.4 + Position[2]);
        glVertex3f(-CoreX[0] + CoreY[0] + Position[0],
          -CoreX[1] + CoreY[1] + Position[1],
          -CoreX[2] + CoreY[2] + Position[2]);
        glVertex3f(CoreY[0] * 1.4 + Position[0],
          CoreY[1] * 1.4 + Position[1],
          CoreY[2] * 1.4 + Position[2]);
        glVertex3f(CoreX[0] + CoreY[0] + Position[0],
          CoreX[1] + CoreY[1] + Position[1],
          CoreX[2] + CoreY[2] + Position[2]);
        glEnd;
      end;
    end;

    if FGlow then
    begin
      ApplyBlendingMode(RCI, FGlowBlendingMode);
      for I := PointCount - 1 downto 0 do
      begin
        Point := SortedPoints[I];
        SetVector(Position, Point^.Position);
        Point := @FManager.FPoints^[I];
        SetVector(UnsortedPosition, Point^.Position);
        glBegin(6);
        glColor4fv(@InnerColor);
        glVertex3f(Position[0], Position[1], Position[2]);
        glColor4fv(@OuterColor);
        glVertex3f(GlowX[0] + GlowY[0] + Position[0],
          GlowX[1] + GlowY[1] + Position[1],
          GlowX[2] + GlowY[2] + Position[2]);
        glVertex3f(GlowX[0] * 1.4 + Position[0],
          GlowX[1] * 1.4 + Position[1],
          GlowX[2] * 1.4 + Position[2]);
        glVertex3f(GlowX[0] - GlowY[0] + Position[0],
          GlowX[1] - GlowY[1] + Position[1],
          GlowX[2] - GlowY[2] + Position[2]);
        glVertex3f(-GlowY[0] * 1.4 + Position[0],
          -GlowY[1] * 1.4 + Position[1],
          -GlowY[2] * 1.4 + Position[2]);
        glVertex3f(-GlowX[0] - GlowY[0] + Position[0],
          -GlowX[1] - GlowY[1] + Position[1],
          -GlowX[2] - GlowY[2] + Position[2]);
        glVertex3f(-GlowX[0] * 1.4 + Position[0],
          -GlowX[1] * 1.4 + Position[1],
          -GlowX[2] * 1.4 + Position[2]);
        glVertex3f(-GlowX[0] + GlowY[0] + Position[0],
          -GlowX[1] + GlowY[1] + Position[1],
          -GlowX[2] + GlowY[2] + Position[2]);
        glVertex3f(GlowY[0] * 1.4 + Position[0],
          GlowY[1] * 1.4 + Position[1],
          GlowY[2] * 1.4 + Position[2]);
        glVertex3f(GlowX[0] + GlowY[0] + Position[0],
          GlowX[1] + GlowY[1] + Position[1],
          GlowX[2] + GlowY[2] + Position[2]);
        glEnd;
      end;
    end;

    SortedPoints.Free;
    Distances.Free;
    RCI.States.SetGLState(stAlphaTest, SavedAlphaTest);
    RCI.States.SetGLAlphaFunction(SavedAlphaFunc, SavedAlphaReference);
    RCI.States.SetGLState(stDepthTest, SavedDepthTest);
    RCI.States.SetDepthWriteMask(SavedDepthWrite);
    RCI.States.SetDepthFunc(SavedDepthFunc);
    RCI.States.SetGLState(stBlend, SavedBlend);
    RCI.States.SetBlendFunc(SavedBlendSource, SavedBlendDestination);
    RCI.States.SetGLState(stLighting, SavedLighting);
    RCI.States.SetGLState(stTexture2D, SavedTexture);
    RCI.States.SetGLState(stCullFace, SavedCullFace);
    glColor4fv(@PreviousColor);
  end;
end;
{ @end $88059C }

{ @routine $88114C TOSWBThorFX_PostRender }
procedure TOSWBThorFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $88114C }

{ @routine $881170 TOSWThorFXRenderer_RegisterManager }
procedure TOSWThorFXRenderer.RegisterManager(Manager: TOSWThorFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $881170 }

{ @routine $881198 TOSWThorFXRenderer_UnRegisterManager }
procedure TOSWThorFXRenderer.UnRegisterManager(Manager: TOSWThorFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $881198 }

{ @routine $8811A4 TOSWThorFXRenderer_UnRegisterAll }
procedure TOSWThorFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWThorFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $8811A4 }

{ @routine $8811D0 TOSWThorFXRenderer_Create }
constructor TOSWThorFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $8811D0 }

{ @routine $881228 TOSWThorFXRenderer_Destroy }
destructor TOSWThorFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $881228 }

{ @routine $881260 TOSWThorFXRenderer_BuildList }
procedure TOSWThorFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWThorFXManager;
  Effect: TOSWBThorFX;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWThorFXManager(FManagers.List^[I]);
    for J := Manager.FEffects.Count - 1 downto 0 do
    begin
      Effect := TOSWBThorFX(Manager.FEffects[J]);
      glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
      glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
      Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
    end;
  end;
  glPopMatrix;
end;
{ @end $881260 }

{ @routine $881310 GetOrCreateThorFX }
function GetOrCreateThorFX(SceneObject: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;
var
  Index: Integer;
begin
  with SceneObject.Effects do
  begin
    if Name = '' then
    begin
      Index := IndexOfClass(TOSWBThorFX);
      if Index >= 0 then
        Result := TOSWBThorFX(GetItems(Index))
      else
        Result := TOSWBThorFX.Create(SceneObject.Effects);
    end
    else
    begin
      Index := IndexOfName(Name);
      if Index >= 0 then
        Result := GetItems(Index) as TOSWBThorFX
      else
      begin
        Result := TOSWBThorFX.Create(SceneObject.Effects);
        Result.SetName(Name);
      end;
    end;
  end;
end;
{ @end $881310 }

{ @routine $8813AC GetThorFX }
function GetThorFX(SceneObject: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;
var
  Index: Integer;
begin
  with SceneObject.Effects do
    if Name = '' then
    begin
      Index := IndexOfClass(TOSWBThorFX);
      if Index >= 0 then
        Result := TOSWBThorFX(GetItems(Index))
      else
        Result := nil;
    end
    else
    begin
      Index := IndexOfName(Name, TOSWBThorFX);
      if Index >= 0 then
        Result := GetItems(Index) as TOSWBThorFX
      else
        Result := nil;
    end;
end;
{ @end $8813AC }

// @unit-finalization $881410

// @unit-initialization $88144C
initialization
  RegisterOSWCollectionItemClass(TOSWBThorFX);
finalization
  UnregisterOSWCollectionItemClass(TOSWBThorFX);
end.

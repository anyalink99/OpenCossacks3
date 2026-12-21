unit OSWThorFX;
{$I oc3.inc}

{ Native unit OSWThorFX (RTTI unit name): the lightning ("thor") effect of the OSW fork - the effect manager
  (TOSWThorFXManager, VMT 0x87DE24, size $4C), the scene object effect (TOSWBThorFX, VMT 0x87DF88, size $50) and the
  renderer that draws the managers' clients (TOSWThorFXRenderer, VMT 0x87E36C, size $A4). Written from the
  disassembly of decomp/game-g/cossacks.exe; layouts from port/decl/OSWThorFX.pas and the class RTTI of the game
  (published property names and offsets). The virtual overrides carry the names of the slots they replace, like
  OSWFireFX. Random numbers come from OC3Random (the game uses System.Random). }

interface

uses
  Classes, OSWScene, OSWPersistentClasses, OSWVectorTypes, OSWMisc, OSWTexture, OSWCadencer, OSWCollection,
  OSWSerializer;

type
  TOSWThorFXManager = class;
  TOSWBThorFX = class;

  TOSWThorFXRenderer = class(TOSWBaseSceneObject)
  public
    FManagerList: TPersistentObjectList;         { A0 }
    procedure RegisterManager(Manager: TOSWThorFXManager);       { 0x881170 }
    procedure UnRegisterManager(Manager: TOSWThorFXManager);     { 0x881198 }
    procedure UnRegisterAll;                                     { 0x8811A4 }
    constructor Create(AOwner: TComponent); override;            { 0x8811D0 }
    destructor Destroy; override;                                { 0x881228 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override; { 0x881260 BuildList }
  end;

  { The thor point record and array (element stride 20: 0x87E6F0). }
  PThorpoint = ^TThorpoint;
  TThorpoint = record
    Position: TVector;
    Size: Single;
  end;
  PThorpointArray = ^TThorpointArray;
  TThorpointArray = array[0..MAXINT shr 6] of TThorpoint;

  TCalcPointEvent = procedure(Sender: TObject; PointNo: Integer; var X, Y, Z: Single) of object;

  TOSWThorFXManager = class(TOSWCadenceAbleComponent)
  public
    FClients: TList;                             { 30 }
    FThorpoints: PThorpointArray;                { 34 }
    FCadencer: TOSWCadencer;                     { 38 }
    FMaxPoints: Integer;                         { 3C }
    NP: Integer;                                 { 40 }
    FRenderer: TOSWThorFXRenderer;               { 44 }
    FManagerName: String;                        { 48 }
    procedure dep_0087E678(Value: TOSWCadencer);                 { SetCadencer }
    procedure dep_0087E6A4(Value: Integer);                      { SetMaxPoints }
    procedure dep_0087E460(Value: TOSWThorFXRenderer);           { SetRenderer }
    procedure RegisterClient(Client: TOSWBThorFX);               { 0x87E608 }
    procedure UnRegisterClient(Client: TOSWBThorFX);             { 0x87E630 }
    procedure UnRegisterAll;                                     { 0x87E644 }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x87E6B4 }
    constructor Create(AOwner: TComponent); override;            { 0x87E48C }
    destructor Destroy; override;                                { 0x87E4F8 }
    procedure Assign(Source: TPersistent); override;             { 0x87E550 }
    procedure Sub_0087E6F0;                                      { ThorInit (resize the points) }
    procedure Sub_0087E704(B: TOSWBThorFX);                      { CalcThor }
    procedure Sub_0087E8BC(B: TOSWBThorFX; Left, Right: Integer; LH, RH: Single; Axis: Integer); { CalcFrac }
    function Sub_0087E598(Node: TOSWParserStruct): Boolean;      { LoadFromStruct }
    function Sub_0087E5D8(Node: TOSWParserStruct): Boolean;      { SaveToStruct }
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_0087E678;
    property MaxPoints: Integer read FMaxPoints write dep_0087E6A4 default 256;
    property Renderer: TOSWThorFXRenderer read FRenderer write dep_0087E460;
    property ManagerName: String read FManagerName write FManagerName;
  end;

  { TOSWBThorFX (VMT 0x87DF88) }
  TOSWBThorFX = class(TOSWObjectPostEffect)
  public
    FManager: TOSWThorFXManager;                 { 10 }
    FTarget: TOSWCoordinates;                    { 14 }
    FTargetObject: TOSWBaseSceneObject;          { 18 }
    FOffset: TOSWCoordinates;                    { 1C }
    FGlowSize: Single;                           { 20 }
    FCoreSize: Single;                           { 24 }
    FVibrate: Single;                            { 28 }
    FWildness: Single;                           { 2C }
    FInnerColor: TOSWColor;                      { 30 }
    FOuterColor: TOSWColor;                      { 34 }
    FCoreColor: TOSWColor;                       { 38 }
    FCore: Boolean;                              { 3C }
    FGlow: Boolean;                              { 3D }
    FZWrite: Boolean;                            { 3E }
    FZTest: Boolean;                             { 3F }
    FOnCalcPoint: TCalcPointEvent;               { 40 }
    FCoreBlendingMode: TBlendingMode;            { 48 }
    FGlowBlendingMode: TBlendingMode;            { 49 }
    FOnCalcPointState: String;                   { 4C }
    function IsStoredGlowSize: Boolean;                          { 0x8802F8 }
    function IsStoredCoreSize: Boolean;                          { 0x880310 }
    function IsStoredVibrate: Boolean;                           { 0x880328 }
    procedure SetInnerColor(Value: TOSWColor);                   { 0x880340 }
    procedure SetOuterColor(Value: TOSWColor);                   { 0x880354 }
    procedure SetCoreColor(Value: TOSWColor);                    { 0x880368 }
    procedure SetTarget(Value: TOSWCoordinates);                 { 0x880464 }
    procedure SetOffset(Value: TOSWCoordinates);                 { 0x880470 }
    procedure SetManager(Value: TOSWThorFXManager);              { 0x88047C }
    procedure Sub_0088037C(Source: TPersistent);                 { copy the settings }
    procedure Sub_008804A4(var rci: TRenderContextInfo; Mode: TBlendingMode); { apply a blending mode }
    constructor Create(AOwner: TOSWCollection); override;        { 0x87E9D0 }
    destructor Destroy; override;                                { 0x87EB10 }
    procedure Assign(Source: TPersistent); override;             { 0x88042C }
    procedure WriteToFiler(Writer: TWriter); override;           { 0x87FF38 }
    procedure ReadFromFiler(Reader: TReader); override;          { 0x8800D8 }
    class function FriendlyName: AnsiString; override;           { 0x87EB68 }
    class function FriendlyDescription: AnsiString; override;    { 0x87EB8C }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 0x87EBB0 }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); override;   { 0x87EC50 }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); override;    { 0x87EC88 }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); override; { 0x87ED44 }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); override; { 0x87EF28 }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); override;  { 0x87EFE4 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 0x87F058 }
    function Sub_004CC738(const AName: AnsiString): Integer; override;           { 0x87F0F8 }
    function Sub_004CC72C(const AName: AnsiString): Single; override;            { 0x87F134 }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; override;        { 0x87F1F4 }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); override; { 0x87F2C8 }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); override; { 0x87F3D8 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 0x87F47C LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 0x87FA80 SaveToStruct }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x88059C Render }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); override; { 0x88114C PostRender }
  published
    property Manager: TOSWThorFXManager read FManager write SetManager;
    property Target: TOSWCoordinates read FTarget write SetTarget;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write FTargetObject;
    property Offset: TOSWCoordinates read FOffset write SetOffset;
    property GlowSize: Single read FGlowSize write FGlowSize stored IsStoredGlowSize;
    property CoreSize: Single read FCoreSize write FCoreSize stored IsStoredCoreSize;
    property Vibrate: Single read FVibrate write FVibrate stored IsStoredVibrate;
    property InnerColor: TOSWColor read FInnerColor write SetInnerColor;
    property OuterColor: TOSWColor read FOuterColor write SetOuterColor;
    property CoreColor: TOSWColor read FCoreColor write SetCoreColor;
    property Core: Boolean read FCore write FCore;
    property Glow: Boolean read FGlow write FGlow;
    property Wildness: Single read FWildness write FWildness;
    property ZWrite: Boolean read FZWrite write FZWrite default False;
    property ZTest: Boolean read FZTest write FZTest default True;
    property OnCalcPoint: TCalcPointEvent read FOnCalcPoint write FOnCalcPoint;
    property OnCalcPointState: String read FOnCalcPointState write FOnCalcPointState;
    property CoreBlendingMode: TBlendingMode read FCoreBlendingMode write FCoreBlendingMode;
    property GlowBlendingMode: TBlendingMode read FGlowBlendingMode write FGlowBlendingMode;
  end;

function Sub_00881310(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;   { get or create }
function Sub_008813AC(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;   { get }

implementation

uses
  SysUtils, OC3Random, OSWOpenGL, OSWState, OSWGeometry, OSWVectorLists, XParticleFX, XGameObject, XProject, XPlayer,
  XSpacePartition;

const
  cK: Extended = 1.4;                            { 0x881140 }
  cNullVector: TAffineVector = (0, 0, 0);       { 0x8F4A98 }

{ ---------------------------------------------------------------------------------------------------------- }
{ unit routines                                                                                             }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x881310: with a name the effect is looked up by name only (no class check), as in the game }
function Sub_00881310(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;
var
  Effects: TOSWObjectEffects;
  I: Integer;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBThorFX);
    if I >= 0 then
      Result := TOSWBThorFX(Effects.Items[I])
    else
      Result := TOSWBThorFX.Create(Obj.Effects);
  end
  else
  begin
    I := Effects.IndexOfName(Name);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBThorFX
    else
    begin
      Result := TOSWBThorFX.Create(Obj.Effects);
      Result.Name := Name;
    end;
  end;
end;

{ 0x8813AC }
function Sub_008813AC(Obj: TOSWBaseSceneObject; const Name: AnsiString): TOSWBThorFX;
var
  Effects: TOSWObjectEffects;
  I: Integer;
begin
  Effects := Obj.Effects;
  if Name = '' then
  begin
    I := Effects.IndexOfClass(TOSWBThorFX);
    if I >= 0 then
      Result := TOSWBThorFX(Effects.Items[I])
    else
      Result := nil;
  end
  else
  begin
    I := Effects.IndexOfNameAndClass(Name, TOSWBThorFX);
    if I >= 0 then
      Result := Effects.Items[I] as TOSWBThorFX
    else
      Result := nil;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWThorFXManager                                                                                         }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x87E48C }
constructor TOSWThorFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FClients := TList.Create;
  Sub_0089072C(Self);                                   { RegisterManager }
  FMaxPoints := $40;
  FRenderer := nil;
  FCadencer := nil;
  FManagerName := '';
  Sub_0087E6F0;
end;

{ 0x87E4F8 }
destructor TOSWThorFXManager.Destroy;
begin
  dep_0087E678(nil);
  dep_0087E460(nil);
  UnRegisterAll;
  Sub_00890768(Self);                                   { DeRegisterManager }
  FreeMem(FThorpoints);
  FClients.Free;
  inherited Destroy;
end;

{ 0x87E550 (no inherited call, as in the game) }
procedure TOSWThorFXManager.Assign(Source: TPersistent);
var
  S: TOSWThorFXManager;
begin
  if Source is TOSWThorFXManager then
  begin
    S := TOSWThorFXManager(Source);
    dep_0087E678(S.FCadencer);
    dep_0087E6A4(S.FMaxPoints);
    dep_0087E460(S.FRenderer);
    FManagerName := S.FManagerName;
  end;
end;

{ 0x87E460 }
procedure TOSWThorFXManager.dep_0087E460(Value: TOSWThorFXRenderer);
begin
  if FRenderer <> Value then
  begin
    if FRenderer <> nil then
      FRenderer.UnRegisterManager(Self);
    FRenderer := Value;
    if FRenderer <> nil then
      FRenderer.RegisterManager(Self);
  end;
end;

{ 0x87E598 }
function TOSWThorFXManager.Sub_0087E598(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    dep_0087E6A4(Node.Sub_00896A8C('MaxPoints', $40));
    Result := True;
  end;
end;

{ 0x87E5D8 }
function TOSWThorFXManager.Sub_0087E5D8(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node <> nil then
  begin
    Node.Sub_008970B0('MaxPoints', FMaxPoints);
    Result := True;
  end;
end;

{ 0x87E608 }
procedure TOSWThorFXManager.RegisterClient(Client: TOSWBThorFX);
begin
  if Client = nil then Exit;
  if FClients.IndexOf(Client) >= 0 then Exit;
  FClients.Add(Client);
  Client.FManager := Self;
end;

{ 0x87E630 }
procedure TOSWThorFXManager.UnRegisterClient(Client: TOSWBThorFX);
begin
  if Client = nil then Exit;
  Client.FManager := nil;
  FClients.Remove(Client);
end;

{ 0x87E644 }
procedure TOSWThorFXManager.UnRegisterAll;
var
  I: Integer;
begin
  for I := 0 to FClients.Count - 1 do
    TOSWBThorFX(FClients[I]).FManager := nil;
  FClients.Clear;
end;

{ 0x87E678 }
procedure TOSWThorFXManager.dep_0087E678(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then
      FCadencer.Sub_0050ABEC(Self);                     { UnSubscribe }
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Sub_0050ABAC(Self);                     { Subscribe }
  end;
end;

{ 0x87E6A4 }
procedure TOSWThorFXManager.dep_0087E6A4(Value: Integer);
begin
  if Value <> FMaxPoints then
  begin
    FMaxPoints := Value;
    Sub_0087E6F0;
  end;
end;

{ 0x87E6B4 }
procedure TOSWThorFXManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FCadencer then
      dep_0087E678(nil)
    else if AComponent = FRenderer then
      dep_0087E460(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x87E6F0 }
procedure TOSWThorFXManager.Sub_0087E6F0;
begin
  ReallocMem(FThorpoints, FMaxPoints * 20);
end;

{ 0x87E704: the points between the owner and the target (the target object, else the Target coordinates), bent by
  the two random fractal passes on X and Y, then rotated toward the target }
procedure TOSWThorFXManager.Sub_0087E704(B: TOSWBThorFX);
var
  I: Integer;
  D, A1, A2, Len: Single;
  P, Axis, Dir, T: TVector;
begin
  for I := 0 to FMaxPoints - 1 do
    Sub_004A225C(FThorpoints^[I].Position, 0, 0, 0, 0);
  Sub_0087E8BC(B, 0, FMaxPoints - 1, 0, 0, 0);
  Sub_0087E8BC(B, 0, FMaxPoints - 1, 0, 0, 1);
  if (B.FTargetObject <> nil) and (B.Sub_004CC5C8 <> nil) then
  begin
    T := B.FTargetObject.Sub_004CA428;
    Dir := B.Sub_004CC5C8.Sub_004CA4D8(T);
  end
  else
    Sub_004A225C(Dir, B.FTarget.FCoords[0], B.FTarget.FCoords[1], B.FTarget.FCoords[2], 0);
  Len := Sub_004A3224(Dir);
  Sub_004A3418(Dir);
  A1 := Sub_004A67B8(Dir[2]);
  A2 := Sub_004A6838(Dir[0], Dir[1]);
  I := 0;
  while I < FMaxPoints do
  begin
    D := I / FMaxPoints * Len;
    P := FThorpoints^[I].Position;
    P[2] := D;
    if Assigned(B.FOnCalcPoint) then
      B.FOnCalcPoint(B, I, P[0], P[1], P[2]);
    Sub_004A225C(Axis, 1, 0, 0, 0);
    Sub_004A3AC4(P, PAffineVector(@Axis)^, A1);
    Sub_004A225C(Axis, 0, 0, 1, 0);
    Sub_004A3AC4(P, PAffineVector(@Axis)^, A2);
    FThorpoints^[I].Position := P;
    Inc(I);
  end;
  NP := FMaxPoints;
end;

{ 0x87E8BC: midpoint displacement on one axis of the points Left..Right }
procedure TOSWThorFXManager.Sub_0087E8BC(B: TOSWBThorFX; Left, Right: Integer; LH, RH: Single; Axis: Integer);
var
  Mid, Odd: Integer;
  Frac, Res: Single;
  R: Extended;
begin
  Mid := (Left + Right) div 2;
  Odd := (Left + Right) mod 2;
  Frac := (Right - Left) / FMaxPoints;
  R := Random;
  Res := R * (Frac * B.FWildness) + (LH + RH) / 2 - Frac * B.FWildness / 2;
  R := Random;
  FThorpoints^[Mid].Position[Axis] := R * B.FVibrate - B.FVibrate / 2 + Res;
  if Odd = 1 then
    FThorpoints^[Right - 1].Position[Axis] := FThorpoints^[Right].Position[Axis];
  if Mid - Left - 1 > 0 then
    Sub_0087E8BC(B, Left, Mid, LH, Res, Axis);
  if Right - Mid - 1 > 0 then
    Sub_0087E8BC(B, Mid, Right, Res, RH, Axis);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWBThorFX                                                                                               }
{ ---------------------------------------------------------------------------------------------------------- }

{ PORT: the target object is an integer given by the scripts and read at every render (its absolute position); the
  game does not forget it when the object is destroyed, so a destroyed target was read from freed memory (the
  original's heap kept the old contents). Every destroyed scene object is forgotten by every lightning
  (OSWScene.PortAddSceneObjectDestroyedHook). }
var
  PortThorEffects: TList = nil;

procedure PortThorForget(Obj: TObject);
var
  I: Integer;
begin
  if PortThorEffects <> nil then
    for I := 0 to PortThorEffects.Count - 1 do
      if Pointer(TOSWBThorFX(PortThorEffects[I]).FTargetObject) = Pointer(Obj) then
        TOSWBThorFX(PortThorEffects[I]).FTargetObject := nil;
end;

{ 0x87E9D0 }
constructor TOSWBThorFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  if PortThorEffects = nil then
  begin
    PortThorEffects := TList.Create;
    PortAddSceneObjectDestroyedHook(PortThorForget);
  end;
  PortThorEffects.Add(Self);
  FTargetObject := nil;
  FTarget := TOSWCoordinates.Create(Self, Sub_004A21E8(0, 1, 0, 0), TOSWCoordinatesStyle(2));
  FOffset := TOSWCoordinates.Create(Self, Sub_004A21E8(0, 0, 0, 0), TOSWCoordinatesStyle(2));
  FGlowSize := 0.2;
  FCoreSize := 0.05;
  FVibrate := 0;
  FWildness := 1;
  FInnerColor := TOSWColor.Create(Self);
  FInnerColor.Sub_004E9A58(clrWhite);
  FOuterColor := TOSWColor.Create(Self);
  FOuterColor.Sub_004E9A58(clrBlue);
  FOuterColor.dep_004E9A9C(3, 0);
  FCoreColor := TOSWColor.Create(Self);
  FCoreColor.Sub_004E9A58(clrWhite);
  FCore := True;
  FGlow := True;
  FZWrite := False;
  FZTest := True;
  FOnCalcPointState := '';
  FCoreBlendingMode := TBlendingMode(0);
  FGlowBlendingMode := TBlendingMode(2);
end;

{ 0x87EB10 }
destructor TOSWBThorFX.Destroy;
begin
  if PortThorEffects <> nil then
    PortThorEffects.Remove(Self);
  SetManager(nil);
  FInnerColor.Free;
  FOuterColor.Free;
  FCoreColor.Free;
  FTarget.Free;
  FOffset.Free;
  inherited Destroy;
end;

{ 0x87EB68 }
class function TOSWBThorFX.FriendlyName: AnsiString;
begin
  Result := 'ThorFX';
end;

{ 0x87EB8C }
class function TOSWBThorFX.FriendlyDescription: AnsiString;
begin
  Result := 'ThorFX';
end;

{ 0x87EBB0 }
procedure TOSWBThorFX.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Core') then
    FCore := Value
  else if SameText(AName, 'Glow') then
    FGlow := Value
  else if SameText(AName, 'ZWrite') then
    FZWrite := Value
  else if SameText(AName, 'ZTest') then
    FZTest := Value;
end;

{ 0x87EC50: the integer is stored as the target object, as in the game }
procedure TOSWBThorFX.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
  if SameText(AName, 'TargetObject') then
    FTargetObject := TOSWBaseSceneObject(Pointer(PtrInt(Value)));
end;

{ 0x87EC88 }
procedure TOSWBThorFX.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
  if SameText(AName, 'GlowSize') then
    FGlowSize := Value
  else if SameText(AName, 'CoreSize') then
    FCoreSize := Value
  else if SameText(AName, 'Vibrate') then
    FVibrate := Value
  else if SameText(AName, 'Wildness') then
    FWildness := Value;
end;

{ 0x87ED44 }
procedure TOSWBThorFX.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
var
  M: TBlendingMode;
begin
  if SameText(Value, 'bmOpaque') then
    M := TBlendingMode(0)
  else if SameText(Value, 'bmTransparency') then
    M := TBlendingMode(1)
  else if SameText(Value, 'bmAdditive') then
    M := TBlendingMode(2)
  else if SameText(Value, 'bmAlphaTest50') then
    M := TBlendingMode(3)
  else if SameText(Value, 'bmAlphaTest100') then
    M := TBlendingMode(4)
  else if SameText(Value, 'bmModulate') then
    M := TBlendingMode(5)
  else
    M := TBlendingMode(0);
  if SameText(AName, 'CoreBlendingMode') then
    FCoreBlendingMode := M
  else if SameText(AName, 'GlowBlendingMode') then
    FGlowBlendingMode := M
  else if SameText(AName, 'OnCalcPointState') then
    FOnCalcPointState := Value;
end;

{ 0x87EF28 }
procedure TOSWBThorFX.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(AName, 'InnerColor') then
    FInnerColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'OuterColor') then
    FOuterColor.Sub_004E9BF0(X, Y, Z, W)
  else if SameText(AName, 'CoreColor') then
    FCoreColor.Sub_004E9BF0(X, Y, Z, W);
end;

{ 0x87EFE4 }
procedure TOSWBThorFX.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
  if SameText(AName, 'Target') then
    FTarget.Sub_00890CA4(X, Y, Z)
  else if SameText(AName, 'Offset') then
    FOffset.Sub_00890CA4(X, Y, Z);
end;

{ 0x87F058 }
function TOSWBThorFX.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Core') then
    Result := FCore
  else if SameText(AName, 'Glow') then
    Result := FGlow
  else if SameText(AName, 'ZWrite') then
    Result := FZWrite
  else if SameText(AName, 'ZTest') then
    Result := FZTest
  else
    Result := False;
end;

{ 0x87F0F8 }
function TOSWBThorFX.Sub_004CC738(const AName: AnsiString): Integer;
begin
  if SameText(AName, 'TargetObject') then
    Result := Integer(PtrInt(FTargetObject))
  else
    Result := 0;
end;

{ 0x87F134 }
function TOSWBThorFX.Sub_004CC72C(const AName: AnsiString): Single;
begin
  if SameText(AName, 'GlowSize') then
    Result := FGlowSize
  else if SameText(AName, 'CoreSize') then
    Result := FCoreSize
  else if SameText(AName, 'Vibrate') then
    Result := FVibrate
  else if SameText(AName, 'Wildness') then
    Result := FWildness
  else
    Result := 0;
end;

{ 0x87F1F4 }
function TOSWBThorFX.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  if SameText(AName, 'CoreBlendingMode') then
    Result := cOSWBlendingModeNames[FCoreBlendingMode]
  else if SameText(AName, 'GlowBlendingMode') then
    Result := cOSWBlendingModeNames[FGlowBlendingMode]
  else if SameText(AName, 'OnCalcPointState') then
    Result := FOnCalcPointState
  else
    Result := '';
end;

{ 0x87F2C8 }
procedure TOSWBThorFX.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
var
  C: TOSWColor;
begin
  if SameText(AName, 'InnerColor') then
    C := FInnerColor
  else if SameText(AName, 'OuterColor') then
    C := FOuterColor
  else if SameText(AName, 'CoreColor') then
    C := FCoreColor
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
    Exit;
  end;
  X := C.FColor[0];
  Y := C.FColor[1];
  Z := C.FColor[2];
  W := C.FColor[3];
end;

{ 0x87F3D8 }
procedure TOSWBThorFX.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
var
  C: TOSWCoordinates;
begin
  if SameText(AName, 'Target') then
    C := FTarget
  else if SameText(AName, 'Offset') then
    C := FOffset
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    Exit;
  end;
  X := C.FCoords[0];
  Y := C.FCoords[1];
  Z := C.FCoords[2];
end;

{ The particle library item named LibManagerName becomes the manager when it is a thor manager (0x87F47C,
  0x8800D8). }
procedure AttachToLibManager(FX: TOSWBThorFX; const LibManagerName: AnsiString);
var
  Item: TXPFXItem;
begin
  if (LibManagerName <> '') and (FX.Sub_004CC5C8 <> nil) and (G008F4D4C <> nil) then
  begin
    Item := G008F4D4C.Sub_0076046C(LibManagerName);
    if (Item <> nil) and (Item.Manager <> nil) and (Item.Manager <> FX.FManager) and
      (Item.GetPFXType = TXPFXType(4)) then
      FX.SetManager(TOSWThorFXManager(Item.Manager));
  end;
end;

{ The target object found again after loading (0x87F608, 0x88018B): a named child of the owner, a game object by
  unique id, or a player's game object by name. }
procedure ResolveTargetObject(FX: TOSWBThorFX; Child: Boolean; UID: Integer; const Custom, Player: AnsiString);
begin
  if (FX.Sub_004CC5C8 <> nil) and (FX.Sub_004CC5C8 is TXGameObject) then
  begin
    if (Custom <> '') and Child then
      FX.FTargetObject := TXGameObject(FX.Sub_004CC5C8).Sub_007CCD38(Custom, True)
    else if UID > 0 then
      FX.FTargetObject := TOSWBaseSceneObject(G_008FA508.GetSpacePartition.Sub_00828528(UID))
    else if Custom <> '' then
      FX.FTargetObject := G_008FA508.FPlayers.Sub_0078F998(Player, Custom)
    else
      FX.FTargetObject := nil;
  end
  else
    FX.FTargetObject := nil;
end;

{ 0x87F47C }
function TOSWBThorFX.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  Child: Boolean;
  UID: Integer;
  Custom, Player: AnsiString;
  V: TAffineVector;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Name := Node.Sub_00896BAC('LibSourceName', Name);
  AttachToLibManager(Self, Node.Sub_00896BAC('LibManagerName', ''));
  if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
  begin
    Child := Node.Sub_008967B4('TargetObjChild', not TXGameObject(FTargetObject).FActive);
    UID := Node.Sub_00896A8C('TargetObjUID', TXGameObject(FTargetObject).FUniqueID);
    Custom := Node.Sub_00896BAC('TargetObjCustom', TXGameObject(FTargetObject).Sub_007C7D48);
    Player := Node.Sub_00896BAC('TargetObjPlayer', TXGameObject(FTargetObject).Sub_007C7E58);
  end
  else
  begin
    Child := Node.Sub_008967B4('TargetObjChild', False);
    UID := Node.Sub_00896A8C('TargetObjUID', 0);
    Custom := Node.Sub_00896BAC('TargetObjCustom', '');
    Player := Node.Sub_00896BAC('TargetObjPlayer', '');
  end;
  ResolveTargetObject(Self, Child, UID, Custom, Player);
  V := Node.Sub_008974F4('Target', FTarget.Sub_00890C98, 3);
  FTarget.Sub_00890C7C(V);
  V := Node.Sub_008974F4('Offset', FOffset.Sub_00890C98, 3);
  FOffset.Sub_00890C7C(V);
  FGlowSize := Node.Sub_00896B1C('GlowSize', FGlowSize);
  FCoreSize := Node.Sub_00896B1C('CoreSize', FCoreSize);
  FVibrate := Node.Sub_00896B1C('Vibrate', FVibrate);
  FWildness := Node.Sub_00896B1C('Wildness', FWildness);
  FInnerColor.FColor := Node.Sub_00896CD4('InnerColor', @FInnerColor.FColor, 4);
  FOuterColor.FColor := Node.Sub_00896CD4('OuterColor', @FOuterColor.FColor, 4);
  FCoreColor.FColor := Node.Sub_00896CD4('CoreColor', @FCoreColor.FColor, 4);
  FCore := Node.Sub_008967B4('Core', FCore);
  FGlow := Node.Sub_008967B4('Glow', FGlow);
  FZWrite := Node.Sub_008967B4('ZWrite', FZWrite);
  FZTest := Node.Sub_008967B4('ZTest', FZTest);
  FOnCalcPointState := Node.Sub_00896BAC('OnCalcPointState', FOnCalcPointState);
  FCoreBlendingMode := TBlendingMode(Sub_00895358(cOSWBlendingModeNames,
    Node.Sub_00896BAC('CoreBlendingMode', ''), Ord(FCoreBlendingMode)));
  FGlowBlendingMode := TBlendingMode(Sub_00895358(cOSWBlendingModeNames,
    Node.Sub_00896BAC('GlowBlendingMode', ''), Ord(FGlowBlendingMode)));
  Result := True;
end;

{ 0x87FA80 }
function TOSWBThorFX.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node = nil then
  begin
    Result := False;
    Exit;
  end;
  Node.Sub_008971C4('ClassName', ClassName);
  Node.Sub_008971C4('Name', Name);
  Node.Sub_008971C4('LibSourceName', Name);
  if FManager <> nil then
    Node.Sub_008971C4('LibManagerName', FManager.FManagerName);
  if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
  begin
    Node.Sub_00896E90('TargetObjChild', not TXGameObject(FTargetObject).FActive);
    Node.Sub_008970B0('TargetObjUID', TXGameObject(FTargetObject).FUniqueID);
    Node.Sub_008971C4('TargetObjCustom', TXGameObject(FTargetObject).Sub_007C7D48);
    Node.Sub_008971C4('TargetObjPlayer', TXGameObject(FTargetObject).Sub_007C7E58);
  end
  else
  begin
    Node.Sub_00896E90('TargetObjChild', False);
    Node.Sub_008970B0('TargetObjUID', 0);
    Node.Sub_008971C4('TargetObjCustom', '');
    Node.Sub_008971C4('TargetObjPlayer', '');
  end;
  Node.Sub_00897600('Target', FTarget.Sub_00890C98, 3);
  Node.Sub_00897600('Offset', FOffset.Sub_00890C98, 3);
  Node.Sub_0089713C('GlowSize', FGlowSize);
  Node.Sub_0089713C('CoreSize', FCoreSize);
  Node.Sub_0089713C('Vibrate', FVibrate);
  Node.Sub_0089713C('Wildness', FWildness);
  Node.Sub_008972DC('InnerColor', FInnerColor.FColor, 4);
  Node.Sub_008972DC('OuterColor', FOuterColor.FColor, 4);
  Node.Sub_008972DC('CoreColor', FCoreColor.FColor, 4);
  Node.Sub_00896E90('Core', FCore);
  Node.Sub_00896E90('Glow', FGlow);
  Node.Sub_00896E90('ZWrite', FZWrite);
  Node.Sub_00896E90('ZTest', FZTest);
  Node.Sub_008971C4('OnCalcPointState', FOnCalcPointState);
  Node.Sub_008971C4('CoreBlendingMode', cOSWBlendingModeNames[FCoreBlendingMode]);
  Node.Sub_008971C4('GlowBlendingMode', cOSWBlendingModeNames[FGlowBlendingMode]);
  Result := True;
end;

{ 0x87FF38 }
procedure TOSWBThorFX.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  if FManager <> nil then
    Writer.WriteString(FManager.FManagerName)
  else
    Writer.WriteString('');
  if (FTargetObject <> nil) and (FTargetObject is TXGameObject) then
  begin
    Writer.WriteBoolean(not TXGameObject(FTargetObject).FActive);
    Writer.WriteInteger(TXGameObject(FTargetObject).FUniqueID);
    Writer.WriteString(TXGameObject(FTargetObject).Sub_007C7D48);
    Writer.WriteString(TXGameObject(FTargetObject).Sub_007C7E58);
  end
  else
  begin
    Writer.WriteBoolean(False);
    Writer.WriteInteger(0);
    Writer.WriteString('');
    Writer.WriteString('');
  end;
  FTarget.Sub_00890980(Writer);
  FOffset.Sub_00890980(Writer);
  Writer.WriteSingle(FGlowSize);
  Writer.WriteSingle(FCoreSize);
  Writer.WriteSingle(FVibrate);
  Writer.WriteSingle(FWildness);
  FInnerColor.Sub_004E9AF0(Writer);
  FOuterColor.Sub_004E9AF0(Writer);
  FCoreColor.Sub_004E9AF0(Writer);
  Writer.WriteBoolean(FCore);
  Writer.WriteBoolean(FGlow);
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteString(FOnCalcPointState);
  Writer.WriteInteger(Ord(FCoreBlendingMode));
  Writer.WriteInteger(Ord(FGlowBlendingMode));
end;

{ 0x8800D8 }
procedure TOSWBThorFX.ReadFromFiler(Reader: TReader);
var
  S, Custom, Player: AnsiString;
  Child: Boolean;
  UID: Integer;
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;
  S := Reader.ReadString;
  AttachToLibManager(Self, S);
  Child := Reader.ReadBoolean;
  UID := Reader.ReadInteger;
  Custom := Reader.ReadString;
  Player := Reader.ReadString;
  ResolveTargetObject(Self, Child, UID, Custom, Player);
  FTarget.Sub_008909D0(Reader);
  FOffset.Sub_008909D0(Reader);
  FGlowSize := Reader.ReadSingle;
  FCoreSize := Reader.ReadSingle;
  FVibrate := Reader.ReadSingle;
  FWildness := Reader.ReadSingle;
  FInnerColor.Sub_004E9B14(Reader);
  FOuterColor.Sub_004E9B14(Reader);
  FCoreColor.Sub_004E9B14(Reader);
  FCore := Reader.ReadBoolean;
  FGlow := Reader.ReadBoolean;
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FOnCalcPointState := Reader.ReadString;
  FCoreBlendingMode := TBlendingMode(Byte(Reader.ReadInteger));
  FGlowBlendingMode := TBlendingMode(Byte(Reader.ReadInteger));
end;

{ 0x8802F8 (compared with 1.0, as in the game) }
function TOSWBThorFX.IsStoredGlowSize: Boolean;
begin
  Result := FGlowSize <> 1.0;
end;

{ 0x880310 }
function TOSWBThorFX.IsStoredCoreSize: Boolean;
begin
  Result := FCoreSize <> 1.0;
end;

{ 0x880328 }
function TOSWBThorFX.IsStoredVibrate: Boolean;
begin
  Result := FVibrate <> 1.0;
end;

{ 0x880340 }
procedure TOSWBThorFX.SetInnerColor(Value: TOSWColor);
begin
  if Value <> FInnerColor then
    FInnerColor.Sub_004E9A90(Value.FColor);
end;

{ 0x880354 }
procedure TOSWBThorFX.SetOuterColor(Value: TOSWColor);
begin
  if Value <> FOuterColor then
    FOuterColor.Sub_004E9A90(Value.FColor);
end;

{ 0x880368 }
procedure TOSWBThorFX.SetCoreColor(Value: TOSWColor);
begin
  if Value <> FCoreColor then
    FCoreColor.Sub_004E9A90(Value.FColor);
end;

{ 0x88037C }
procedure TOSWBThorFX.Sub_0088037C(Source: TPersistent);
var
  S: TOSWBThorFX;
begin
  if not (Source is TOSWBThorFX) then Exit;
  S := TOSWBThorFX(Source);
  FTargetObject := S.FTargetObject;
  FTarget.Assign(S.FTarget);
  FOffset.Assign(S.FOffset);
  FGlowSize := S.FGlowSize;
  FCoreSize := S.FCoreSize;
  FVibrate := S.FVibrate;
  FWildness := S.FWildness;
  SetInnerColor(S.FInnerColor);
  SetOuterColor(S.FOuterColor);
  SetCoreColor(S.FCoreColor);
  FCore := S.FCore;
  FGlow := S.FGlow;
  FZWrite := S.FZWrite;
  FZTest := S.FZTest;
  FOnCalcPointState := S.FOnCalcPointState;
  FOnCalcPoint := S.FOnCalcPoint;
  FCoreBlendingMode := S.FCoreBlendingMode;
  FGlowBlendingMode := S.FGlowBlendingMode;
end;

{ 0x88042C }
procedure TOSWBThorFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBThorFX then
  begin
    SetManager(TOSWBThorFX(Source).FManager);
    Sub_0088037C(Source);
  end;
  inherited Assign(Source);
end;

{ 0x880464 }
procedure TOSWBThorFX.SetTarget(Value: TOSWCoordinates);
begin
  FTarget.Assign(Value);
end;

{ 0x880470 }
procedure TOSWBThorFX.SetOffset(Value: TOSWCoordinates);
begin
  FOffset.Assign(Value);
end;

{ 0x88047C }
procedure TOSWBThorFX.SetManager(Value: TOSWThorFXManager);
begin
  if FManager = Value then Exit;
  if FManager <> nil then
    FManager.UnRegisterClient(Self);
  if Value <> nil then
    Value.RegisterClient(Self);
end;

{ 0x8804A4 }
procedure TOSWBThorFX.Sub_008804A4(var rci: TRenderContextInfo; Mode: TBlendingMode);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  case Ord(Mode) of
    0: begin States.Sub_0088EFE8(2); States.Sub_0088EFE8(0); end;
    1: begin States.Sub_0088EF90(2); States.Sub_0088EF90(0); States.Sub_0088FB78(6, 7); end;
    2: begin States.Sub_0088EF90(2); States.Sub_0088EF90(0); States.Sub_0088FB78(6, 1); end;
    3: begin States.Sub_0088EFE8(2); States.Sub_0088EF90(0); States.Sub_0088FB34(7, 0.5); end;
    4: begin States.Sub_0088EFE8(2); States.Sub_0088EF90(0); States.Sub_0088FB34(7, 1.0); end;
    5: begin States.Sub_0088EF90(2); States.Sub_0088EF90(0); States.Sub_0088FB78(4, 0); end;
  end;
end;

{ 0x88059C: the core and the glow of every point, drawn back to front as fans of 8 around the point. LastTr,
  LocalInner and B are filled but not used, as in the game. }
procedure TOSWBThorFX.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  N, I: Integer;
  States: TOSWStateCache;
  SavedColor: TVector;
  SavedCullFace, SavedTexture2D, SavedLighting, SavedBlend, SavedDepthMask, SavedDepthTest,
    SavedAlphaTest: Boolean;
  SavedBlendSrc, SavedBlendDst, SavedDepthFunc, SavedAlphaFunc: Byte;
  SavedAlphaRef: Single;
  DistList: TSingleList;
  ObjList: TList;
  Mat: TMatrix;
  vx, vy, cx, cy: TAffineVector;
  LocalInner, InnerC, OuterC, CoreC: TVector;
  LastTr, A, B: TAffineVector;
  P: PThorpoint;
begin
  if FManager = nil then Exit;
  if not Sub_004CC5D8 then Exit;
  FManager.Sub_0087E704(Self);
  N := FManager.NP;
  if N <= 1 then Exit;
  glGetFloatv(GL_CURRENT_COLOR, @SavedColor);
  States := TOSWStateCache(rci.GLStates);
  SavedCullFace := TOSWState(4) in States.States;
  SavedTexture2D := TOSWState(20) in States.States;
  SavedLighting := TOSWState(8) in States.States;
  SavedBlend := TOSWState(2) in States.States;
  SavedBlendSrc := Ord(States.BlendSrcAlpha);           { +131 }
  SavedBlendDst := Ord(States.BlendDstAlpha);           { +133 }
  SavedDepthFunc := Ord(States.DepthFunc);              { +115 }
  SavedDepthMask := States.DepthWriteMask;              { +114 }
  SavedDepthTest := TOSWState(5) in States.States;
  SavedAlphaTest := TOSWState(0) in States.States;
  SavedAlphaFunc := Ord(States.AlphaFunc);              { +128 }
  SavedAlphaRef := States.AlphaRef;                     { +12C }
  States.Sub_0088EFE8(4);
  States.Sub_0088EFE8(20);
  States.Sub_0088EFE8(8);
  States.Sub_0088FB78(6, 1);
  States.Sub_0088EF90(2);

  DistList := TSingleList.Create;
  ObjList := TList.Create;
  for I := 0 to N - 1 do
  begin
    P := @FManager.FThorpoints^[I];
    DistList.Sub_004AA7AC(Sub_004A29E8(rci.cameraDirection, P^.Position));
    ObjList.Add(P);
  end;
  Sub_004A917C(0, N - 1, DistList, ObjList);

  glGetFloatv(GL_MODELVIEW_MATRIX, @Mat);
  for I := 0 to 2 do
  begin
    vx[I] := Mat[I][0] * FGlowSize;
    vy[I] := Mat[I][1] * FGlowSize;
    cx[I] := Mat[I][0] * FCoreSize;
    cy[I] := Mat[I][1] * FCoreSize;
  end;
  LastTr := cNullVector;
  Sub_004A229C(LocalInner, FInnerColor.FColor);
  States.Sub_0088EFE8(8);
  States.Sub_0088FB14(3);
  if not FZWrite then
    States.Sub_0088FAF8(False);
  if not FZTest then
    States.Sub_0088EFE8(5);
  InnerC := FInnerColor.FColor;
  OuterC := FOuterColor.FColor;
  CoreC := FCoreColor.FColor;
  InnerC[3] := Sub_004A6E64(Sub_004CCB68, 0, 1) * InnerC[3];
  OuterC[3] := Sub_004A6E64(Sub_004CCB68, 0, 1) * OuterC[3];
  CoreC[3] := Sub_004A6E64(Sub_004CCB68, 0, 1) * CoreC[3];

  if FCore then
  begin
    Sub_008804A4(rci, FCoreBlendingMode);
    for I := N - 1 downto 0 do
    begin
      Sub_004A21A0(A, PThorpoint(ObjList[I])^.Position);
      Sub_004A21A0(B, FManager.FThorpoints^[I].Position);
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@CoreC);
      glVertex3f(A[0], A[1], A[2]);
      glColor4fv(@CoreC);
      glVertex3f(cx[0] + cy[0] + A[0], cx[1] + cy[1] + A[1], cx[2] + cy[2] + A[2]);
      glVertex3f(cK * cx[0] + A[0], cK * cx[1] + A[1], cK * cx[2] + A[2]);
      glVertex3f(cx[0] - cy[0] + A[0], cx[1] - cy[1] + A[1], cx[2] - cy[2] + A[2]);
      glVertex3f(-cy[0] * cK + A[0], -cy[1] * cK + A[1], -cy[2] * cK + A[2]);
      glVertex3f(-cx[0] - cy[0] + A[0], -cx[1] - cy[1] + A[1], -cx[2] - cy[2] + A[2]);
      glVertex3f(-cx[0] * cK + A[0], -cx[1] * cK + A[1], -cx[2] * cK + A[2]);
      glVertex3f(-cx[0] + cy[0] + A[0], -cx[1] + cy[1] + A[1], -cx[2] + cy[2] + A[2]);
      glVertex3f(cK * cy[0] + A[0], cK * cy[1] + A[1], cK * cy[2] + A[2]);
      glVertex3f(cx[0] + cy[0] + A[0], cx[1] + cy[1] + A[1], cx[2] + cy[2] + A[2]);
      glEnd;
    end;
  end;

  if FGlow then
  begin
    Sub_008804A4(rci, FGlowBlendingMode);
    for I := N - 1 downto 0 do
    begin
      Sub_004A21A0(A, PThorpoint(ObjList[I])^.Position);
      Sub_004A21A0(B, FManager.FThorpoints^[I].Position);
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@InnerC);
      glVertex3f(A[0], A[1], A[2]);
      glColor4fv(@OuterC);
      glVertex3f(vx[0] + vy[0] + A[0], vx[1] + vy[1] + A[1], vx[2] + vy[2] + A[2]);
      glVertex3f(cK * vx[0] + A[0], cK * vx[1] + A[1], cK * vx[2] + A[2]);
      glVertex3f(vx[0] - vy[0] + A[0], vx[1] - vy[1] + A[1], vx[2] - vy[2] + A[2]);
      glVertex3f(-vy[0] * cK + A[0], -vy[1] * cK + A[1], -vy[2] * cK + A[2]);
      glVertex3f(-vx[0] - vy[0] + A[0], -vx[1] - vy[1] + A[1], -vx[2] - vy[2] + A[2]);
      glVertex3f(-vx[0] * cK + A[0], -vx[1] * cK + A[1], -vx[2] * cK + A[2]);
      glVertex3f(-vx[0] + vy[0] + A[0], -vx[1] + vy[1] + A[1], -vx[2] + vy[2] + A[2]);
      glVertex3f(cK * vy[0] + A[0], cK * vy[1] + A[1], cK * vy[2] + A[2]);
      glVertex3f(vx[0] + vy[0] + A[0], vx[1] + vy[1] + A[1], vx[2] + vy[2] + A[2]);
      glEnd;
    end;
  end;

  ObjList.Free;
  DistList.Free;
  States.Sub_0088F0E0(0, SavedAlphaTest);
  States.Sub_0088FB34(SavedAlphaFunc, SavedAlphaRef);
  States.Sub_0088F0E0(5, SavedDepthTest);
  States.Sub_0088FAF8(SavedDepthMask);
  States.Sub_0088FB14(SavedDepthFunc);
  States.Sub_0088F0E0(2, SavedBlend);
  States.Sub_0088FB78(SavedBlendSrc, SavedBlendDst);
  States.Sub_0088F0E0(8, SavedLighting);
  States.Sub_0088F0E0(20, SavedTexture2D);
  States.Sub_0088F0E0(4, SavedCullFace);
  glColor4fv(@SavedColor);
end;

{ 0x88114C }
procedure TOSWBThorFX.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
  if (FManager <> nil) and (FManager.FRenderer = nil) then
    Sub_004CCB4C(SceneBuffer, rci);
end;

{ ---------------------------------------------------------------------------------------------------------- }
{ TOSWThorFXRenderer                                                                                        }
{ ---------------------------------------------------------------------------------------------------------- }

{ 0x8811D0 }
constructor TOSWThorFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling]; { or $09 }
  FManagerList := TPersistentObjectList.Create;
end;

{ 0x881228 }
destructor TOSWThorFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagerList.Free;
  inherited Destroy;
end;

{ 0x881170 }
procedure TOSWThorFXRenderer.RegisterManager(Manager: TOSWThorFXManager);
begin
  if FManagerList.IndexOf(Manager) = -1 then
    FManagerList.Add(Manager);
end;

{ 0x881198 }
procedure TOSWThorFXRenderer.UnRegisterManager(Manager: TOSWThorFXManager);
begin
  FManagerList.Remove(Manager);
end;

{ 0x8811A4 }
procedure TOSWThorFXRenderer.UnRegisterAll;
begin
  while FManagerList.Count > 0 do
    TOSWThorFXManager(FManagerList[FManagerList.Count - 1]).dep_0087E460(nil);
end;

{ 0x881260 }
procedure TOSWThorFXRenderer.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWThorFXManager;
  FX: TOSWBThorFX;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for I := FManagerList.Count - 1 downto 0 do
  begin
    Manager := TOSWThorFXManager(FManagerList.List^[I]);
    for J := Manager.FClients.Count - 1 downto 0 do
    begin
      FX := TOSWBThorFX(Manager.FClients[J]);
      glLoadMatrixf(PGLfloat(rci.modelViewMatrix));
      glMultMatrixf(PGLfloat(FX.Sub_004CC5C8.Sub_004CA154));
      FX.Sub_004CCB4C(TOSWScene(rci.scene).CurrentBuffer, rci);
    end;
  end;
  glPopMatrix;
end;

initialization
  { 0x88144C }
  RegisterOSWCollectionItemClass(TOSWBThorFX);

finalization
  { 0x881410 }
  UnregisterOSWCollectionItemClass(TOSWBThorFX);

end.

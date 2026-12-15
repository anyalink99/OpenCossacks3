unit OSWFountainFX;

interface

uses OSWPersistentClasses, Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWTexture, OSWCadencer, OSWGeometry, OSWParticleFX, SysUtils, OSWState;

type
  TOSWFountainFXManager = class;
  TOSWFountainFXRenderer = class;
  TOSWBFountainFX = class;

  TFountainTexCoords = array[0..3] of TTexPoint;
  PFountainTexCoords = ^TFountainTexCoords;

  PListSPTRItem = ^TListSPTRItem;
  TListSPTRItem = record // @size $8
    Data: Pointer; // @offset $0
    Next: PListSPTRItem; // @offset $4
  end;

  TFctCondition = function(Data: Pointer): Boolean;

  TListSPTR = class(TObject) // @size $18
  private
    FHead: PListSPTRItem; // @offset $04
    FTail: PListSPTRItem; // @offset $08
    FCurrent: PListSPTRItem; // @offset $0C
    FCount: Cardinal; // @offset $10
    FElementSize: Cardinal; // @offset $14
  public
    constructor Create(ElementSize: Cardinal); // @addr $87999C
    destructor Destroy; override; // @addr $8799E0
    function Add(Data: Pointer): Boolean; // @addr $879A0C
    function CurrentModify(Data: Pointer): Boolean; // @addr $879A7C
    function DeleteCurrent: Boolean; // @addr $879AA8
    function DeleteIf(Filter: TFctCondition): Integer; // @addr $879B2C
    procedure Clear; // @addr $879B74
    function GetFirst(Data: Pointer): Boolean; // @addr $879BB8
    function GetNext(Data: Pointer): Boolean; // @addr $879BE8
    function GetNbCount: Cardinal; // @unbound
    function GetCurrent(Data: Pointer): Boolean; // @unbound
    function GetLast(Data: Pointer): Boolean; // @unbound
  end;

  TParticle = record // @size $80
    ID: Integer; // @offset $00
    Position: TAffineVector; // @offset $04
    Velocity: TAffineVector; // @offset $10
    Speed: Single; // @offset $1C
    Age: Double; // @offset $20
    Life: Single; // @offset $28
    Angle: Single; // @offset $2C
    BounceCount: Integer; // @offset $30
    Size: Single; // @offset $34
    Color: TVector; // @offset $38
    ColorStart: TVector; // @offset $48
    ColorEnd: TVector; // @offset $58
    Mass: Single; // @offset $68
    BoundingFactor: Single; // @offset $6C
    TimeFactor: Double; // @offset $70
    LifeFactor: Single; // @offset $78
  end;
  PParticle = ^TParticle;

  TCalcFloorEvent = procedure(Sender: TObject; Particle: PParticle; var Height: Single) of object;


  TOSWFountainFXManager = class(TOSWCadenceAbleComponent) // @size $54
  public
    FEffects: TList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FRenderer: TOSWFountainFXRenderer; // @offset $38
    LibManagerName: AnsiString; // @offset $3C
    FProgressTimes: TProgressTimes; // @offset $40
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $50
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $879E5C @slot $30
    destructor Destroy; override; // @addr $879DC4
    procedure UnRegisterAllClients; // @addr $879C90
    procedure UnRegisterClient(Effect: TOSWBFountainFX); // @addr $879C7C
    procedure RegisterClient(Effect: TOSWBFountainFX); // @addr $879C54
    procedure SetRenderer(Value: TOSWFountainFXRenderer); // @addr $879C28
    procedure SetCadencer(Value: TOSWCadencer); // @addr $879CC4
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $879CF0
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $879E6C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $879E78
    procedure Assign(Source: TPersistent); override; // @addr $879E14 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $879D24 @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $879D60 @slot $2C
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWFountainFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
  end;

  TOSWBFountainFX = class(TOSWObjectPostEffect) // @size $128
  public
    FManager: TOSWFountainFXManager; // @offset $10
    FNextID: Integer; // @offset $14
    FActived: Boolean; // @offset $18
    FNbParticles: Integer; // @offset $1C
    FMaxParticles: Integer; // @offset $20
    FAddPerTime: Integer; // @offset $24
    FDelPerTime: Integer; // @offset $28
    FVelocityMax: Integer; // @offset $2C
    FVelocityMin: Integer; // @offset $30
    FAngleStartMax: Integer; // @offset $34
    FAngleStartMin: Integer; // @offset $38
    FFloor: Single; // @offset $3C
    FPositionDispersion: Single; // @offset $40
    FPositionDispersionRange: TAffineVector; // @offset $44
    FOffset: TAffineVector; // @offset $50
    FScaleFactor: TAffineVector; // @offset $5C
    FDirection: TVector; // @offset $68
    FUp: TVector; // @offset $78
    FFountainSizeMin: Single; // @offset $88
    FFountainSizeMax: Single; // @offset $8C
    FParticlesSizeMax: Integer; // @offset $90
    FParticlesSizeMin: Integer; // @offset $94
    FBoundingFactorMax: Single; // @offset $98
    FBoundingFactorMin: Single; // @offset $9C
    FParticleMassMin: Single; // @offset $A0
    FParticleMassMax: Single; // @offset $A4
    FTimesFactorMin: Double; // @offset $A8
    FTimesFactorMax: Double; // @offset $B0
    FLifeFactorMin: Single; // @offset $B8
    FLifeFactorMax: Single; // @offset $BC
    FBounding: Boolean; // @offset $C0
    FRelative: Boolean; // @offset $C1
    FColorStart: TVector; // @offset $C4
    FColorEnd: TVector; // @offset $D4
    FZWrite: Boolean; // @offset $E4
    FZTest: Boolean; // @offset $E5
    FBlendingMode: TBlendingMode; // @offset $E6
    FSpritesPerTexture: TSpritesPerTexture; // @offset $E7
    FLibMaterialName: AnsiString; // @offset $E8
    FLibMaterial: TOSWLibMaterial; // @offset $EC
    FGravity: Single; // @offset $F0
    FStartScale: Single; // @offset $F4
    FStopScale: Single; // @offset $F8
    FPowerScale: Single; // @offset $FC
    FPowerColor: Single; // @offset $100
    FNewTime: Double; // @offset $108
    FDeltaTime: Double; // @offset $110
    FParticles: TListSPTR; // @offset $118
    OnRayCast: TCalcFloorEvent; // @offset $120
    procedure AssignData(Source: TPersistent); // @addr $87B47C
    procedure SetManager(Value: TOSWFountainFXManager); // @addr $87A3B4
    procedure SetLibMaterialName(const Value: AnsiString); // @addr $87A3DC
    procedure InitFountain; // @addr $87A3FC
    procedure RandVector(var Dest: TAffineVector; var Dispersion: Single; Range: TAffineVector); // @addr $87A45C @ida "void __userpurge $name(TOSWBFountainFX *Self@<eax>, TAffineVector *Dest@<edx>, float *Dispersion@<ecx>, const TAffineVector *Range@<^0.4>);"
    function AddParticle: Boolean; // @addr $87A4D4
    procedure DeleteParticle; // @addr $87A790
    procedure CalculBoundPosParticles; // @addr $87A7B0
    procedure CalculPosParticles; // @addr $87A938
    procedure DoRenderParticles(RCI: TRenderContextInfo); // @addr $87AA58
    procedure ApplyBlendingMode(Mode: TBlendingMode; var RCI: TRenderContextInfo); // @addr $87ADB4
    procedure UpdateFountain; // @addr $87A434
    function GetFloor(Particle: PParticle): Single; // @addr $87B1C0
    procedure WriteToFiler(Writer: TWriter); override; // @addr $879E84 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $87A0D8 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $87B200 @slot $1C
    destructor Destroy; override; // @addr $87B434
    procedure Assign(Source: TPersistent); override; // @addr $87B6A8 @slot $08
    class function FriendlyName: AnsiString; override; // @addr $87B720 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $87B748 @slot $24
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $87B770 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $87B884 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $87BA2C @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $87BE0C @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $87BF24 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $87C04C @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $87C144 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $87C250 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $87C424 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $87C804 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $87C8D0 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $87CA08 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $87CAD4 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $87D3F8 @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $87AEAC @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $87B1A0 @slot $90
    procedure SetAngleStartMax(Value: Integer); // @unbound
    procedure SetAngleStartMin(Value: Integer); // @unbound
    function LifeCheckParticle(Data: Pointer): Boolean; // @unbound
  end;

  TOSWFountainFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    FManagers: TPersistentObjectList; // @offset $A0
    destructor Destroy; override; // @addr $87DC24
    procedure UnRegisterAll; // @addr $87DBA0
    procedure UnRegisterManager(Manager: TOSWFountainFXManager); // @addr $87DB94
    procedure RegisterManager(Manager: TOSWFountainFXManager); // @addr $87DB6C
    constructor Create(AOwner: TComponent); override; // @addr $87DBCC @slot $2C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $87DC5C @slot $90
  end;

function GetOrCreateFountainFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX; overload; // @addr $879910

function GetFountainFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX; // @addr $879928

function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFountainFX; overload; // @addr $879884 @identity GetOrCreateFountainEffectInCollection


implementation

uses XParticleFX, OSWOpenGL;

const
  FountainTexCoords: TFountainTexCoords =
    ((S: 0; T: 0), (S: 1; T: 0), (S: 1; T: 1), (S: 0; T: 1)); // @addr $8FAEC0
  FountainAtlasTexCoords: array[0..3] of TFountainTexCoords = (
    ((S: 0.5; T: 0.5), (S: 1; T: 0.5), (S: 1; T: 1), (S: 0.5; T: 1)),
    ((S: 0; T: 0.5), (S: 0.5; T: 0.5), (S: 0.5; T: 1), (S: 0; T: 1)),
    ((S: 0.5; T: 0), (S: 1; T: 0), (S: 1; T: 0.5), (S: 0.5; T: 0.5)),
    ((S: 0; T: 0), (S: 0.5; T: 0), (S: 0.5; T: 0.5), (S: 0; T: 0.5))); // @addr $8FAEE0







{ @routine $879884 GetOrCreateFountainEffectInCollection }
function GetOrCreateFountainFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBFountainFX; // @identity GetOrCreateFountainEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBFountainFX);
    if Index >= 0 then
      Result := TOSWBFountainFX(Effects.GetEffect(Index))
    else
      Result := TOSWBFountainFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBFountainFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBFountainFX
    else
    begin
      Result := TOSWBFountainFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $879884 }

{ @routine $879910 GetOrCreateFountainFX }
function GetOrCreateFountainFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
begin
  Result := GetOrCreateFountainFX(Owner.Effects, Name);
end;
{ @end $879910 }

{ @routine $879928 GetFountainFX }
function GetFountainFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBFountainFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBFountainFX);
    if Index >= 0 then
      Result := TOSWBFountainFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBFountainFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBFountainFX
    else
      Result := nil;
  end;
end;
{ @end $879928 }

{ @routine $87999C TListSPTR_Create }
constructor TListSPTR.Create(ElementSize: Cardinal);
begin
  inherited Create;
  Clear;
  FElementSize := ElementSize;
end;
{ @end $87999C }

{ @routine $8799E0 TListSPTR_Destroy }
destructor TListSPTR.Destroy;
begin
  Clear;
  inherited Destroy;
end;
{ @end $8799E0 }

{ @routine $879A0C TListSPTR_Add }
function TListSPTR.Add(Data: Pointer): Boolean;
var
  Item: PListSPTRItem;
begin
  GetMem(Item, SizeOf(TListSPTRItem));
  FillChar(Item^, SizeOf(TListSPTRItem), 0);
  Result := Assigned(Item);
  if Result then
  begin
    GetMem(Item^.Data, FElementSize);
    FillChar(Item^.Data^, FElementSize, 0);
    Result := Assigned(Item^.Data);
    if Result then
    begin
      Item^.Next := FHead;
      FHead := Item;
      FCurrent := Item;
      Move(Data^, Item^.Data^, FElementSize);
      Inc(FCount);
    end;
  end;
end;
{ @end $879A0C }

{ @routine $879A7C TListSPTR_CurrentModify }
function TListSPTR.CurrentModify(Data: Pointer): Boolean;
begin
  Result := Assigned(FCurrent) and Assigned(Data);
  if Result then
    Move(Data^, FCurrent^.Data^, FElementSize);
end;
{ @end $879A7C }

{ @routine $879AA8 TListSPTR_DeleteCurrent }
function TListSPTR.DeleteCurrent: Boolean;
var
  Current, Previous: PListSPTRItem;
begin
  Result := Assigned(FCurrent) and (FCount > 0);
  if Result then
  begin
    Current := FCurrent;
    if FHead = Current then
    begin
      FHead := Current^.Next;
      FCurrent := FCurrent^.Next;
      FreeMem(Current^.Data, FElementSize);
      FreeMem(Current, SizeOf(TListSPTRItem));
      Dec(FCount);
    end
    else
    begin
      Previous := FHead;
      while Assigned(Previous) and (Current <> Previous^.Next) do
        Previous := Previous^.Next;
      if Assigned(Previous) then
      begin
        Previous^.Next := Current^.Next;
        FCurrent := FCurrent^.Next;
        FreeMem(Current^.Data, FElementSize);
        FreeMem(Current, SizeOf(TListSPTRItem));
        Dec(FCount);
      end;
    end;
  end;
end;
{ @end $879AA8 }

{ @routine $879B2C TListSPTR_DeleteIf }
function TListSPTR.DeleteIf(Filter: TFctCondition): Integer;
var
  SavedCurrent, Item: PListSPTRItem;
begin
  Result := 0;
  SavedCurrent := FCurrent;
  Item := FHead;
  while Assigned(Item) do
  begin
    if Filter(Item^.Data) then
    begin
      FCurrent := Item;
      DeleteCurrent;
      Item := FCurrent;
      Inc(Result);
    end
    else
      Item := Item^.Next;
  end;
  FCurrent := SavedCurrent;
end;
{ @end $879B2C }

{ @routine $879B74 TListSPTR_Clear }
procedure TListSPTR.Clear;
var
  Item: PListSPTRItem;
begin
  if Assigned(FHead) then
    while Assigned(FHead) do
    begin
      Item := FHead;
      FHead := Item^.Next;
      FreeMem(Item^.Data, FElementSize);
      FreeMem(Item, SizeOf(TListSPTRItem));
    end;
  FHead := nil;
  FTail := nil;
  FCurrent := nil;
  FCount := 0;
end;
{ @end $879B74 }

function TListSPTR.GetNbCount: Cardinal;
begin
  Result := FCount;
end;

function TListSPTR.GetCurrent(Data: Pointer): Boolean;
begin
  Result := Assigned(FHead) and Assigned(Data) and Assigned(FCurrent);
  if Result then
    Move(FCurrent^.Data^, Data^, FElementSize);
end;

{ @routine $879BB8 TListSPTR_GetFirst }
function TListSPTR.GetFirst(Data: Pointer): Boolean;
begin
  Result := Assigned(FHead) and Assigned(Data);
  if Result then
  begin
    Move(FHead^.Data^, Data^, FElementSize);
    FCurrent := FHead;
  end;
end;
{ @end $879BB8 }

function TListSPTR.GetLast(Data: Pointer): Boolean;
begin
  Result := Assigned(FTail) and Assigned(Data);
  if Result then
  begin
    Move(FTail^.Data^, Data^, FElementSize);
    FCurrent := FTail;
  end;
end;

{ @routine $879BE8 TListSPTR_GetNext }
function TListSPTR.GetNext(Data: Pointer): Boolean;
begin
  Result := (FCount > 0) and Assigned(FCurrent^.Next) and Assigned(Data);
  if Result then
  begin
    Move(FCurrent^.Next^.Data^, Data^, FElementSize);
    FCurrent := FCurrent^.Next;
  end;
end;
{ @end $879BE8 }

{ @routine $879C28 TOSWFountainFXManager_SetRenderer }
procedure TOSWFountainFXManager.SetRenderer(Value: TOSWFountainFXRenderer);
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
{ @end $879C28 }

{ @routine $879C54 TOSWFountainFXManager_RegisterClient }
procedure TOSWFountainFXManager.RegisterClient(Effect: TOSWBFountainFX);
begin
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
  end;
end;
{ @end $879C54 }

{ @routine $879C7C TOSWFountainFXManager_UnRegisterClient }
procedure TOSWFountainFXManager.UnRegisterClient(Effect: TOSWBFountainFX);
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    FEffects.Remove(Effect);
  end;
end;
{ @end $879C7C }

{ @routine $879C90 TOSWFountainFXManager_UnRegisterAllClients }
procedure TOSWFountainFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
    TOSWBFountainFX(FEffects[I]).FManager := nil;
  FEffects.Clear;
end;
{ @end $879C90 }

{ @routine $879CC4 TOSWFountainFXManager_SetCadencer }
procedure TOSWFountainFXManager.SetCadencer(Value: TOSWCadencer);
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
{ @end $879CC4 }

{ @routine $879CF0 TOSWFountainFXManager_SetMaterialLibrary }
procedure TOSWFountainFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to FEffects.Count - 1 do
    with TOSWBFountainFX(FEffects[I]) do
      SetLibMaterialName(FLibMaterialName);
end;
{ @end $879CF0 }

{ @routine $879D24 TOSWFountainFXManager_Notification }
procedure TOSWFountainFXManager.Notification(AComponent: TComponent; Operation: TOperation);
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
{ @end $879D24 }

{ @routine $879D60 TOSWFountainFXManager_Create }
constructor TOSWFountainFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FCadencer := nil;
  FRenderer := nil;
  LibManagerName := '';
  FMaterialLibrary := nil;
end;
{ @end $879D60 }

{ @routine $879DC4 TOSWFountainFXManager_Destroy }
destructor TOSWFountainFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FEffects.Free;
  inherited Destroy;
end;
{ @end $879DC4 }

{ @routine $879E14 TOSWFountainFXManager_Assign }
procedure TOSWFountainFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWFountainFXManager then
    with TOSWFountainFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
      Self.SetMaterialLibrary(FMaterialLibrary);
    end;
end;
{ @end $879E14 }

{ @routine $879E5C TOSWFountainFXManager_DoProgress }
procedure TOSWFountainFXManager.DoProgress(const Times: TProgressTimes);
begin
  FProgressTimes := Times;
end;
{ @end $879E5C }

{ @routine $879E6C TOSWFountainFXManager_LoadFromStruct }
function TOSWFountainFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
    Result := True;
end;
{ @end $879E6C }

{ @routine $879E78 TOSWFountainFXManager_SaveToStruct }
function TOSWFountainFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
    Result := True;
end;
{ @end $879E78 }

{ @routine $879E84 TOSWBFountainFX_WriteToFiler }
procedure TOSWBFountainFX.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  Writer.WriteBoolean(FActived);
  Writer.WriteInteger(FMaxParticles);
  Writer.WriteInteger(FAddPerTime);
  Writer.WriteInteger(FDelPerTime);
  Writer.WriteInteger(FVelocityMax);
  Writer.WriteInteger(FVelocityMin);
  Writer.WriteInteger(FAngleStartMin);
  Writer.WriteInteger(FAngleStartMax);
  Writer.WriteSingle(FFloor);
  Writer.WriteSingle(FPositionDispersion);
  Writer.Write(FPositionDispersionRange, SizeOf(FPositionDispersionRange));
  Writer.Write(FOffset, SizeOf(FOffset));
  Writer.Write(FScaleFactor, SizeOf(FScaleFactor));
  Writer.Write(FDirection, SizeOf(FDirection));
  Writer.Write(FUp, SizeOf(FUp));
  Writer.WriteSingle(FFountainSizeMin);
  Writer.WriteSingle(FFountainSizeMax);
  Writer.WriteInteger(FParticlesSizeMax);
  Writer.WriteInteger(FParticlesSizeMin);
  Writer.WriteSingle(FBoundingFactorMin);
  Writer.WriteSingle(FBoundingFactorMax);
  Writer.WriteSingle(FParticleMassMin);
  Writer.WriteSingle(FParticleMassMax);
  Writer.WriteSingle(FTimesFactorMin);
  Writer.WriteSingle(FTimesFactorMax);
  Writer.WriteSingle(FLifeFactorMin);
  Writer.WriteSingle(FLifeFactorMax);
  Writer.WriteBoolean(FBounding);
  Writer.WriteBoolean(FRelative);
  Writer.Write(FColorStart, SizeOf(FColorStart));
  Writer.Write(FColorEnd, SizeOf(FColorEnd));
  Writer.WriteBoolean(FZWrite);
  Writer.WriteBoolean(FZTest);
  Writer.WriteInteger(Ord(FBlendingMode));
  Writer.WriteInteger(Ord(FSpritesPerTexture));
  Writer.WriteString(FLibMaterialName);
  Writer.WriteSingle(FGravity);
  Writer.WriteSingle(FStartScale);
  Writer.WriteSingle(FStopScale);
  Writer.WriteSingle(FPowerScale);
  Writer.WriteSingle(FPowerColor);
end;
{ @end $879E84 }

{ @routine $87A0D8 TOSWBFountainFX_ReadFromFiler }
procedure TOSWBFountainFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  inherited;
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxFountain) then
      SetManager(TOSWFountainFXManager(Item.FManager));
  end;
  FActived := Reader.ReadBoolean;
  FMaxParticles := Reader.ReadInteger;
  FAddPerTime := Reader.ReadInteger;
  FDelPerTime := Reader.ReadInteger;
  FVelocityMax := Reader.ReadInteger;
  FVelocityMin := Reader.ReadInteger;
  FAngleStartMin := Reader.ReadInteger;
  FAngleStartMax := Reader.ReadInteger;
  FFloor := Reader.ReadSingle;
  FPositionDispersion := Reader.ReadSingle;
  Reader.Read(FPositionDispersionRange, SizeOf(FPositionDispersionRange));
  Reader.Read(FOffset, SizeOf(FOffset));
  Reader.Read(FScaleFactor, SizeOf(FScaleFactor));
  Reader.Read(FDirection, SizeOf(FDirection));
  Reader.Read(FUp, SizeOf(FUp));
  FFountainSizeMin := Reader.ReadSingle;
  FFountainSizeMax := Reader.ReadSingle;
  FParticlesSizeMax := Reader.ReadInteger;
  FParticlesSizeMin := Reader.ReadInteger;
  FBoundingFactorMin := Reader.ReadSingle;
  FBoundingFactorMax := Reader.ReadSingle;
  FParticleMassMin := Reader.ReadSingle;
  FParticleMassMax := Reader.ReadSingle;
  FTimesFactorMin := Reader.ReadSingle;
  FTimesFactorMax := Reader.ReadSingle;
  FLifeFactorMin := Reader.ReadSingle;
  FLifeFactorMax := Reader.ReadSingle;
  FBounding := Reader.ReadBoolean;
  FRelative := Reader.ReadBoolean;
  Reader.Read(FColorStart, SizeOf(FColorStart));
  Reader.Read(FColorEnd, SizeOf(FColorEnd));
  FZWrite := Reader.ReadBoolean;
  FZTest := Reader.ReadBoolean;
  FBlendingMode := TBlendingMode(Reader.ReadInteger);
  FSpritesPerTexture := TSpritesPerTexture(Reader.ReadInteger);
  SetLibMaterialName(Reader.ReadString);
  FGravity := Reader.ReadSingle;
  FStartScale := Reader.ReadSingle;
  FStopScale := Reader.ReadSingle;
  FPowerScale := Reader.ReadSingle;
  FPowerColor := Reader.ReadSingle;
  UpdateFountain;
end;
{ @end $87A0D8 }

{ @routine $87A3B4 TOSWBFountainFX_SetManager }
procedure TOSWBFountainFX.SetManager(Value: TOSWFountainFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $87A3B4 }

procedure TOSWBFountainFX.SetAngleStartMax(Value: Integer);
begin
  FAngleStartMax := ClampValue(Value, 0, 360);
end;

procedure TOSWBFountainFX.SetAngleStartMin(Value: Integer);
begin
  FAngleStartMin := ClampValue(Value, 0, 360);
end;

{ @routine $87A3DC TOSWBFountainFX_SetLibMaterialName }
procedure TOSWBFountainFX.SetLibMaterialName(const Value: AnsiString);
begin
  FLibMaterialName := Value;
  FLibMaterial := nil;
end;
{ @end $87A3DC }

{ @routine $87A3FC TOSWBFountainFX_InitFountain }
procedure TOSWBFountainFX.InitFountain;
begin
  if Assigned(FParticles) then
  begin
    FNbParticles := 0;
    FreeAndNil(FParticles);
  end;
  FParticles := TListSPTR.Create(SizeOf(TParticle));
end;
{ @end $87A3FC }

{ @routine $87A434 TOSWBFountainFX_UpdateFountain }
procedure TOSWBFountainFX.UpdateFountain;
begin
  if Assigned(FParticles) then
  begin
    FNbParticles := 0;
    FreeAndNil(FParticles);
  end;
  InitFountain;
end;
{ @end $87A434 }

{ @routine $87A45C TOSWBFountainFX_RandVector }
procedure TOSWBFountainFX.RandVector(var Dest: TAffineVector; var Dispersion: Single;
  Range: TAffineVector);
var
  Scaled: TAffineVector;
begin
  Scaled := VectorScale(Range, 2 * Dispersion);
  Dest[0] := (Random - 0.5) * Scaled[0];
  Dest[1] := (Random - 0.5) * Scaled[1];
  Dest[2] := (Random - 0.5) * Scaled[2];
end;
{ @end $87A45C }

{ @routine $87A4D4 TOSWBFountainFX_AddParticle }
function TOSWBFountainFX.AddParticle: Boolean;
var
  Particle: TParticle;
  Dispersion: TAffineVector;
  Scale, Floor: Single;
begin
  with Particle do
  begin
    Result := FActived and (FNbParticles < FMaxParticles);
    if Result then
    begin
      ID := FNextID;
      if FRelative then
      begin
        Position[0] := 0 + FOffset[0];
        Position[2] := 0 + FOffset[2];
        Position[1] := GetFloor(@Particle) + FOffset[1];
      end
      else
      begin
        SetVector(Position, OwnerBaseSceneObject.GetAbsolutePosition);
        AddVector(Position, FOffset);
      end;
      RandVector(Dispersion, FPositionDispersion, FPositionDispersionRange);
      VectorAdd(Position, Dispersion, Position);
      Floor := GetFloor(@Particle);
      if Position[1] < Floor then Position[1] := Floor;
      Angle := Random(FAngleStartMax - FAngleStartMin) + FAngleStartMin;
      Speed := (Random(FVelocityMax - FVelocityMin) + FVelocityMin) * 0.1;
      Scale := Random * (FFountainSizeMax - FFountainSizeMin) + FFountainSizeMin;
      Velocity[0] := Cos(DegToRad(Angle)) * Speed * Scale;
      Velocity[1] := 0;
      Velocity[2] := Sin(DegToRad(Angle)) * Speed * Scale;
      Age := 0;
      Life := 1;
      if FBounding then BounceCount := 0 else BounceCount := 1;
      Size := (Random(FParticlesSizeMax - FParticlesSizeMin) + FParticlesSizeMin) * 0.1;
      TimeFactor := Random * (FTimesFactorMax - FTimesFactorMin) + FTimesFactorMin;
      LifeFactor := Random * (FLifeFactorMax - FLifeFactorMin) + FLifeFactorMin;
      Color := FColorStart;
      ColorStart := FColorStart;
      ColorEnd := FColorEnd;
      Mass := Random * (FParticleMassMax - FParticleMassMin) + FParticleMassMin;
      BoundingFactor := Random * (FBoundingFactorMax - FBoundingFactorMin) + FBoundingFactorMin;
      Result := FParticles.Add(@Particle);
      if Result then
      begin
        Inc(FNbParticles);
        Inc(FNextID);
      end;
    end;
  end;
end;
{ @end $87A4D4 }

function TOSWBFountainFX.LifeCheckParticle(Data: Pointer): Boolean;
begin
  with PParticle(Data)^ do
    Result := (BounceCount > 0) and (Life <= 0);
end;

{ @routine $87A790 TOSWBFountainFX_DeleteParticle }
procedure TOSWBFountainFX.DeleteParticle;
  // @nested $87A770 LifeCheckParticle
  function LifeCheckParticle(Data: Pointer): Boolean; // @addr $87A770
  begin
    with PParticle(Data)^ do
      Result := (BounceCount > 0) and (Life <= 0);
  end;
begin
  if FActived then Dec(FNbParticles, FParticles.DeleteIf(@LifeCheckParticle));
end;
{ @end $87A790 }

{ @routine $87A7B0 TOSWBFountainFX_CalculBoundPosParticles }
procedure TOSWBFountainFX.CalculBoundPosParticles;
var
  Particle: TParticle;
  SpeedLoss, Floor: Single;
begin
  if FActived then
  begin
    if FParticles.GetFirst(@Particle) then
      repeat
        Floor := GetFloor(@Particle);
        if Particle.Position[1] < Floor then
        begin
          if Particle.Life > 0 then
          begin
            Particle.Age := 0;
            SpeedLoss := Particle.Speed * Particle.BoundingFactor * 0.01;
            Particle.Speed := Particle.Speed - SpeedLoss;
            Particle.Position[0] := Particle.Position[0] + Particle.Velocity[0] - SpeedLoss;
            Particle.Position[2] := Particle.Position[2] + Particle.Velocity[2] - SpeedLoss;
            Particle.Position[1] := Floor;
            Inc(Particle.BounceCount);
          end;
        end
        else
        begin
          if Particle.BounceCount > 0 then Particle.Life := Particle.Life - Particle.LifeFactor;
          Particle.Position[0] := Particle.Position[0] + Particle.Velocity[0];
          Particle.Position[1] := Particle.Position[1] + Particle.Age + Particle.Speed -
            (FGravity + Particle.Mass) * Sqr(Particle.Age);
          Particle.Position[2] := Particle.Position[2] + Particle.Velocity[2];
        end;
        Particle.Color := VectorLerp(Particle.ColorStart, Particle.ColorEnd,
          OSWGeometry.Power(ClampValue(1 - Particle.Life, 0, 1), FPowerColor));
        Particle.Age := Particle.Age + Particle.TimeFactor;
        FParticles.CurrentModify(@Particle);
      until not FParticles.GetNext(@Particle);
  end;
end;
{ @end $87A7B0 }

{ @routine $87A938 TOSWBFountainFX_CalculPosParticles }
procedure TOSWBFountainFX.CalculPosParticles;
var
  Particle: TParticle;
  Floor: Single;
begin
  if FActived then
  begin
    if FParticles.GetFirst(@Particle) then
      repeat
        Floor := GetFloor(@Particle);
        if Particle.Position[1] >= Floor then
        begin
          Particle.Life := Particle.Life - Particle.LifeFactor;
          Particle.Position[0] := Particle.Position[0] + Particle.Velocity[0];
          Particle.Position[1] := Particle.Position[1] + Particle.Age + Particle.Speed -
            (FGravity + Particle.Mass) * Sqr(Particle.Age);
          Particle.Position[2] := Particle.Position[2] + Particle.Velocity[2];
        end
        else
          Particle.Life := Particle.Life - Particle.LifeFactor;
        Particle.Color := VectorLerp(Particle.ColorStart, Particle.ColorEnd,
          OSWGeometry.Power(ClampValue(1 - Particle.Life, 0, 1), FPowerColor));
        Particle.Age := Particle.Age + Particle.TimeFactor;
        FParticles.CurrentModify(@Particle);
      until not FParticles.GetNext(@Particle);
  end;
end;
{ @end $87A938 }

{ @routine $87AA58 TOSWBFountainFX_DoRenderParticles }
procedure TOSWBFountainFX.DoRenderParticles(RCI: TRenderContextInfo);
var
  Particle: TParticle;
  Matrix: TMatrix;
  Right, Up, Horizontal, Vertical, A, B, C, D: TAffineVector;
  Coords: PFountainTexCoords;
  Scale, OwnerAlpha: Single;
begin
  if FParticles.GetFirst(@Particle) then
  begin
    OwnerAlpha := ClampValue(GetOwnerAlphaBlend, 0, 1);
    glGetFloatv($0BA6, @Matrix);
    Right := AffineVectorMake(Matrix[0][0], Matrix[1][0], Matrix[2][0]);
    Up := AffineVectorMake(Matrix[0][1], Matrix[1][1], Matrix[2][1]);
    NormalizeVector(Right);
    NormalizeVector(Up);
    glBegin(7);
    repeat
      case FSpritesPerTexture of
        sptFour: Coords := @FountainAtlasTexCoords[Particle.ID and 3];
      else
        Coords := Pointer(@FountainTexCoords[0]);
      end;
      VectorScale(Right, Particle.Size * 0.5, Horizontal);
      VectorScale(Up, Particle.Size * 0.5, Vertical);
      Scale := OSWGeometry.Lerp(FStartScale, FStopScale,
        OSWGeometry.Power(ClampValue(1 - Particle.Life, 0, 1), FPowerScale));
      VectorScale(Horizontal, Scale, Horizontal);
      VectorScale(Vertical, Scale, Vertical);
      SetVector(A, Particle.Position[0] - (Horizontal[0] + Vertical[0]),
        Particle.Position[1] - (Horizontal[1] + Vertical[1]),
        Particle.Position[2] - (Horizontal[2] + Vertical[2]));
      SetVector(B, Horizontal[0] - Vertical[0] + Particle.Position[0],
        Horizontal[1] - Vertical[1] + Particle.Position[1],
        Horizontal[2] - Vertical[2] + Particle.Position[2]);
      SetVector(C, Horizontal[0] + Vertical[0] + Particle.Position[0],
        Horizontal[1] + Vertical[1] + Particle.Position[1],
        Horizontal[2] + Vertical[2] + Particle.Position[2]);
      SetVector(D, Particle.Position[0] - (Horizontal[0] - Vertical[0]),
        Particle.Position[1] - (Horizontal[1] - Vertical[1]),
        Particle.Position[2] - (Horizontal[2] - Vertical[2]));
      glColor4f(Particle.Color[0], Particle.Color[1], Particle.Color[2],
        Particle.Life * Particle.Color[3] * OwnerAlpha);
      glTexCoord2fv(@Coords^[0]);
      glVertex3fv(@A);
      glTexCoord2fv(@Coords^[1]);
      glVertex3fv(@B);
      glTexCoord2fv(@Coords^[2]);
      glVertex3fv(@C);
      glTexCoord2fv(@Coords^[3]);
      glVertex3fv(@D);
      FParticles.CurrentModify(@Particle);
    until not FParticles.GetNext(@Particle);
    glEnd;
  end;
end;
{ @end $87AA58 }

{ @routine $87ADB4 TOSWBFountainFX_ApplyBlendingMode }
procedure TOSWBFountainFX.ApplyBlendingMode(Mode: TBlendingMode; var RCI: TRenderContextInfo);
begin
  case Mode of
    bmOpaque:
      begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.UnSetGLState(stAlphaTest);
      end;
    bmTransparency:
      begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
      end;
    bmAdditive:
      begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
      end;
    bmAlphaTest50:
      begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
      end;
    bmAlphaTest100:
      begin
        RCI.States.UnSetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetGLAlphaFunction(cfGEqual, 1);
      end;
    bmModulate:
      begin
        RCI.States.SetGLState(stBlend);
        RCI.States.SetGLState(stAlphaTest);
        RCI.States.SetBlendFunc(bfDstColor, bfZero);
      end;
  end;
end;
{ @end $87ADB4 }

{ @routine $87AEAC TOSWBFountainFX_Render }
procedure TOSWBFountainFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  I: Integer;
  AlphaFunc: TComparisonFunction;
  AlphaReference: Single;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  CullFace: TCullFaceMode;
  Cull, Lighting, Blend, AlphaTest, DepthTest, DepthWrite: Boolean;
  Matrix: TMatrix;
begin
  if Assigned(FManager) and FActived and OwnerHierarchicalVisibility then
  begin
    FNewTime := FManager.FProgressTimes.NewTime;
    FDeltaTime := FManager.FProgressTimes.DeltaTime;
    for I := 0 to FAddPerTime - 1 do AddParticle;
    for I := 0 to FDelPerTime - 1 do DeleteParticle;
    if FBounding then CalculBoundPosParticles else CalculPosParticles;

    DepthWrite := RCI.States.DepthWriteMask;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    Blend := stBlend in RCI.States.EnabledStates;
    AlphaTest := stAlphaTest in RCI.States.EnabledStates;
    BlendSource := RCI.States.BlendSourceAlpha;
    BlendDestination := RCI.States.BlendDestinationAlpha;
    AlphaReference := RCI.States.AlphaReference;
    AlphaFunc := RCI.States.AlphaFunction;
    CullFace := RCI.States.FCullFace;
    Cull := stCullFace in RCI.States.EnabledStates;
    Lighting := stLighting in RCI.States.EnabledStates;

    glPushMatrix;
    if not FZWrite then RCI.States.SetDepthWriteMask(False);
    if not FZTest then RCI.States.UnSetGLState(stDepthTest);
    ApplyBlendingMode(FBlendingMode, RCI);
    RCI.States.SetCullFaceMode(cmBack);
    RCI.States.SetGLState(stCullFace);
    RCI.States.UnSetGLState(stLighting);

    if not Assigned(FLibMaterial) and (FLibMaterialName <> '') and Assigned(FManager.FMaterialLibrary) then
      FLibMaterial := FManager.FMaterialLibrary.LibMaterialByName(FLibMaterialName);
    if Assigned(FLibMaterial) then
    begin
      RCI.States.SetGLCurrentTexture(0, $0DE1, FLibMaterial.Material.GetTexture.GetHandle);
      RCI.States.Enable(stTexture2D);
    end
    else
    begin
      RCI.States.SetGLCurrentTexture(0, $0DE1, 0);
      RCI.States.Disable(stTexture2D);
    end;

    VectorScale(VectorCrossProduct(FUp, FDirection), FScaleFactor[0], Matrix[0]);
    VectorScale(FUp, FScaleFactor[1], Matrix[1]);
    VectorScale(FDirection, FScaleFactor[2], Matrix[2]);
    SetVector(Matrix[3], WHmgVector);
    glMultMatrixf(@Matrix);
    DoRenderParticles(RCI);
    if not FZTest then RCI.States.SetGLState(stDepthTest, DepthTest);
    if not FZWrite then RCI.States.SetDepthWriteMask(DepthWrite);
    glPopMatrix;
    RCI.States.SetGLState(stLighting, Lighting);
    RCI.States.SetGLState(stCullFace, Cull);
    RCI.States.SetCullFaceMode(CullFace);
    RCI.States.SetGLState(stBlend, Blend);
    RCI.States.SetGLState(stAlphaTest, AlphaTest);
    RCI.States.SetBlendFunc(BlendSource, BlendDestination);
    RCI.States.SetGLAlphaFunction(AlphaFunc, AlphaReference);
  end;
end;
{ @end $87AEAC }

{ @routine $87B1A0 TOSWBFountainFX_PostRender }
procedure TOSWBFountainFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $87B1A0 }

{ @routine $87B1C0 TOSWBFountainFX_GetFloor }
function TOSWBFountainFX.GetFloor(Particle: PParticle): Single;
var
  Height: Single;
begin
  if Assigned(OnRayCast) then
  begin
    OnRayCast(Self, Particle, Height);
    Result := Height + FFloor;
  end
  else
    Result := FFloor;
end;
{ @end $87B1C0 }

{ @routine $87B200 TOSWBFountainFX_Create }
constructor TOSWBFountainFX.Create(AOwner: TOSWCollection);
begin
  inherited;
  FNewTime := 0;
  FDeltaTime := 0;
  FActived := True;
  FNbParticles := 0;
  FMaxParticles := 150;
  FAddPerTime := 1;
  FDelPerTime := 1;
  FVelocityMin := 14;
  FVelocityMax := 15;
  FAngleStartMin := 0;
  FAngleStartMax := 360;
  FFloor := 0;
  FPositionDispersion := 0;
  FPositionDispersionRange := XYZVector;
  FOffset := NullVector;
  FScaleFactor := XYZVector;
  FDirection := ZHmgVector;
  FUp := YHmgVector;
  FFountainSizeMin := 0.2;
  FFountainSizeMax := 0.2;
  FParticlesSizeMin := 20;
  FParticlesSizeMax := 40;
  FBoundingFactorMin := 55;
  FBoundingFactorMax := 55;
  FParticleMassMin := 5;
  FParticleMassMax := 5;
  FTimesFactorMin := 0.005;
  FTimesFactorMax := 0.005;
  FLifeFactorMin := 0.005;
  FLifeFactorMax := 0.005;
  FBounding := False;
  FRelative := False;
  FColorStart := clrWhite;
  FColorEnd := clrWhite;
  FZWrite := False;
  FZTest := True;
  FBlendingMode := bmAdditive;
  FSpritesPerTexture := sptOne;
  FLibMaterialName := '';
  FLibMaterial := nil;
  FGravity := 9.81;
  FStartScale := 1;
  FStopScale := 1;
  FPowerScale := 0.5;
  FPowerColor := 0.5;
  FNextID := 0;
  OnRayCast := nil;
  InitFountain;
end;
{ @end $87B200 }

{ @routine $87B434 TOSWBFountainFX_Destroy }
destructor TOSWBFountainFX.Destroy;
begin
  FNbParticles := 0;
  if Assigned(FParticles) then FreeAndNil(FParticles);
  SetManager(nil);
  inherited Destroy;
end;
{ @end $87B434 }

{ @routine $87B47C TOSWBFountainFX_AssignData }
procedure TOSWBFountainFX.AssignData(Source: TPersistent);
begin
  if Source is TOSWBFountainFX then
    with TOSWBFountainFX(Source) do
    begin
      Self.FActived := FActived;
      Self.FMaxParticles := FMaxParticles;
      Self.FAddPerTime := FAddPerTime;
      Self.FDelPerTime := FDelPerTime;
      Self.FVelocityMax := FVelocityMax;
      Self.FVelocityMin := FVelocityMin;
      Self.FAngleStartMin := FAngleStartMin;
      Self.FAngleStartMax := FAngleStartMax;
      Self.FFloor := FFloor;
      Self.FPositionDispersion := FPositionDispersion;
      Self.FPositionDispersionRange := FPositionDispersionRange;
      Self.FOffset := FOffset;
      Self.FScaleFactor := FScaleFactor;
      Self.FDirection := FDirection;
      Self.FUp := FUp;
      Self.FFountainSizeMin := FFountainSizeMin;
      Self.FFountainSizeMax := FFountainSizeMax;
      Self.FParticlesSizeMax := FParticlesSizeMax;
      Self.FParticlesSizeMin := FParticlesSizeMin;
      Self.FBoundingFactorMin := FBoundingFactorMin;
      Self.FBoundingFactorMax := FBoundingFactorMax;
      Self.FParticleMassMin := FParticleMassMin;
      Self.FParticleMassMax := FParticleMassMax;
      Self.FTimesFactorMin := FTimesFactorMin;
      Self.FTimesFactorMax := FTimesFactorMax;
      Self.FLifeFactorMin := FLifeFactorMin;
      Self.FLifeFactorMax := FLifeFactorMax;
      Self.FBounding := FBounding;
      Self.FRelative := FRelative;
      Self.FColorStart := FColorStart;
      Self.FColorEnd := FColorEnd;
      Self.FZWrite := FZWrite;
      Self.FZTest := FZTest;
      Self.FBlendingMode := FBlendingMode;
      Self.FSpritesPerTexture := FSpritesPerTexture;
      Self.SetLibMaterialName(FLibMaterialName);
      Self.FGravity := FGravity;
      Self.FStartScale := FStartScale;
      Self.FStopScale := FStopScale;
      Self.FPowerScale := FPowerScale;
      Self.FPowerColor := FPowerColor;
      Self.OnRayCast := OnRayCast;
    end;
end;
{ @end $87B47C }

{ @routine $87B6A8 TOSWBFountainFX_Assign }
procedure TOSWBFountainFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBFountainFX then
    with TOSWBFountainFX(Source) do
    begin
      Self.SetManager(FManager);
      Self.AssignData(Source);
      Self.FNextID := FNextID;
      Self.FNewTime := FNewTime;
      Self.FDeltaTime := FDeltaTime;
      Self.UpdateFountain;
    end;
  inherited Assign(Source);
end;
{ @end $87B6A8 }

{ @routine $87B720 TOSWBFountainFX_FriendlyName }
class function TOSWBFountainFX.FriendlyName: AnsiString;
begin
  Result := 'FountainFX';
end;
{ @end $87B720 }

{ @routine $87B748 TOSWBFountainFX_FriendlyDescription }
class function TOSWBFountainFX.FriendlyDescription: AnsiString;
begin
  Result := 'Fountain FX';
end;
{ @end $87B748 }

{ @routine $87B770 TOSWBFountainFX_SetBoolProperty }
procedure TOSWBFountainFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Actived') then
    FActived := Value
  else if SameText(Key, 'Bounding') then
    FBounding := Value
  else if SameText(Key, 'Relative') then
    FRelative := Value
  else if SameText(Key, 'ZWrite') then
    FZWrite := Value
  else if SameText(Key, 'ZTest') then
    FZTest := Value
  else if SameText(Key, 'OnCalcFloor') then
    if not Value then
      OnRayCast := nil;
end;
{ @end $87B770 }

{ @routine $87B884 TOSWBFountainFX_SetIntProperty }
procedure TOSWBFountainFX.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'MaxParticles') then
    FMaxParticles := Value
  else if SameText(Key, 'AddPerTime') then
    FAddPerTime := Value
  else if SameText(Key, 'DelPerTime') then
    FDelPerTime := Value
  else if SameText(Key, 'VelocityMax') then
    FVelocityMax := Value
  else if SameText(Key, 'VelocityMin') then
    FVelocityMin := Value
  else if SameText(Key, 'AngleStartMax') then
    FAngleStartMax := Value
  else if SameText(Key, 'AngleStartMin') then
    FAngleStartMin := Value
  else if SameText(Key, 'ParticlesSizeMax') then
    FParticlesSizeMax := Value
  else if SameText(Key, 'ParticlesSizeMin') then
    FParticlesSizeMin := Value;
end;
{ @end $87B884 }

{ @routine $87BA2C TOSWBFountainFX_SetFloatProperty }
procedure TOSWBFountainFX.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'Floor') then
    FFloor := Value
  else if SameText(Key, 'PositionDispersion') then
    FPositionDispersion := Value
  else if SameText(Key, 'FountainSizeMin') then
    FFountainSizeMin := Value
  else if SameText(Key, 'FountainSizeMax') then
    FFountainSizeMax := Value
  else if SameText(Key, 'BoundingFactorMin') then
    FBoundingFactorMin := Value
  else if SameText(Key, 'BoundingFactorMax') then
    FBoundingFactorMax := Value
  else if SameText(Key, 'ParticleMassMin') then
    FParticleMassMin := Value
  else if SameText(Key, 'ParticleMassMax') then
    FParticleMassMax := Value
  else if SameText(Key, 'TimesFactorMin') then
    FTimesFactorMin := Value
  else if SameText(Key, 'TimesFactorMax') then
    FTimesFactorMax := Value
  else if SameText(Key, 'LifeFactorMin') then
    FLifeFactorMin := Value
  else if SameText(Key, 'LifeFactorMax') then
    FLifeFactorMax := Value
  else if SameText(Key, 'Gravity') then
    FGravity := Value
  else if SameText(Key, 'StartScale') then
    FStartScale := Value
  else if SameText(Key, 'StopScale') then
    FStopScale := Value
  else if SameText(Key, 'PowerScale') then
    FPowerScale := Value
  else if SameText(Key, 'PowerColor') then
    FPowerColor := Value
  else if SameText(Key, 'NewTime') then
    FNewTime := Value
  else if SameText(Key, 'DeltaTime') then
    FDeltaTime := Value;
end;
{ @end $87BA2C }

{ @routine $87BE0C TOSWBFountainFX_SetStringProperty }
procedure TOSWBFountainFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'BlendingMode') then
    FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Value, Ord(FBlendingMode)))
  else if SameText(Key, 'LibMaterialName') then
    FLibMaterialName := Value
  else if SameText(Key, 'SpritesPerTexture') then
    FSpritesPerTexture := TSpritesPerTexture(GetEnumByName(cTSpritesPerTexture, Value, Ord(FSpritesPerTexture)));
end;
{ @end $87BE0C }

{ @routine $87BF24 TOSWBFountainFX_SetVectorProperty }
procedure TOSWBFountainFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'ColorStart') then
    FColorStart := VectorMake(X, Y, Z, W)
  else if SameText(Key, 'ColorEnd') then
    FColorEnd := VectorMake(X, Y, Z, W)
  else if SameText(Key, 'Direction') then
    FDirection := VectorMake(X, Y, Z, W)
  else if SameText(Key, 'Up') then
    FUp := VectorMake(X, Y, Z, W);
end;
{ @end $87BF24 }

{ @routine $87C04C TOSWBFountainFX_SetAffineVectorProperty }
procedure TOSWBFountainFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'PositionDispersionRange') then
    FPositionDispersionRange := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'Offset') then
    FOffset := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'ScaleFactor') then
    FScaleFactor := AffineVectorMake(X, Y, Z);
end;
{ @end $87C04C }

{ @routine $87C144 TOSWBFountainFX_GetBoolProperty }
function TOSWBFountainFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Actived') then
    Result := FActived
  else if SameText(Key, 'Bounding') then
    Result := FBounding
  else if SameText(Key, 'Relative') then
    Result := FRelative
  else if SameText(Key, 'ZWrite') then
    Result := FZWrite
  else if SameText(Key, 'ZTest') then
    Result := FZTest
  else if SameText(Key, 'OnCalcFloor') then
    Result := Assigned(OnRayCast);
end;
{ @end $87C144 }

{ @routine $87C250 TOSWBFountainFX_GetIntProperty }
function TOSWBFountainFX.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'NbParticles') then
    Result := FNbParticles
  else if SameText(Key, 'MaxParticles') then
    Result := FMaxParticles
  else if SameText(Key, 'AddPerTime') then
    Result := FAddPerTime
  else if SameText(Key, 'DelPerTime') then
    Result := FDelPerTime
  else if SameText(Key, 'VelocityMax') then
    Result := FVelocityMax
  else if SameText(Key, 'VelocityMin') then
    Result := FVelocityMin
  else if SameText(Key, 'AngleStartMax') then
    Result := FAngleStartMax
  else if SameText(Key, 'AngleStartMin') then
    Result := FAngleStartMin
  else if SameText(Key, 'ParticlesSizeMax') then
    Result := FParticlesSizeMax
  else if SameText(Key, 'ParticlesSizeMin') then
    Result := FParticlesSizeMin;
end;
{ @end $87C250 }

{ @routine $87C424 TOSWBFountainFX_GetFloatProperty }
function TOSWBFountainFX.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Floor') then
    Result := FFloor
  else if SameText(Key, 'PositionDispersion') then
    Result := FPositionDispersion
  else if SameText(Key, 'FountainSizeMin') then
    Result := FFountainSizeMin
  else if SameText(Key, 'FountainSizeMax') then
    Result := FFountainSizeMax
  else if SameText(Key, 'BoundingFactorMin') then
    Result := FBoundingFactorMin
  else if SameText(Key, 'BoundingFactorMax') then
    Result := FBoundingFactorMax
  else if SameText(Key, 'ParticleMassMin') then
    Result := FParticleMassMin
  else if SameText(Key, 'ParticleMassMax') then
    Result := FParticleMassMax
  else if SameText(Key, 'TimesFactorMin') then
    Result := FTimesFactorMin
  else if SameText(Key, 'TimesFactorMax') then
    Result := FTimesFactorMax
  else if SameText(Key, 'LifeFactorMin') then
    Result := FLifeFactorMin
  else if SameText(Key, 'LifeFactorMax') then
    Result := FLifeFactorMax
  else if SameText(Key, 'Gravity') then
    Result := FGravity
  else if SameText(Key, 'StartScale') then
    Result := FStartScale
  else if SameText(Key, 'StopScale') then
    Result := FStopScale
  else if SameText(Key, 'PowerScale') then
    Result := FPowerScale
  else if SameText(Key, 'PowerColor') then
    Result := FPowerColor
  else if SameText(Key, 'NewTime') then
    Result := FNewTime
  else if SameText(Key, 'DeltaTime') then
    Result := FDeltaTime;
end;
{ @end $87C424 }

{ @routine $87C804 TOSWBFountainFX_GetStringProperty }
function TOSWBFountainFX.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'BlendingMode') then
    Result := cTBlendingMode[Ord(FBlendingMode)]
  else if SameText(Key, 'LibMaterialName') then
    Result := FLibMaterialName
  else if SameText(Key, 'SpritesPerTexture') then
    Result := cTSpritesPerTexture[FSpritesPerTexture];
end;
{ @end $87C804 }

{ @routine $87C8D0 TOSWBFountainFX_GetVectorProperty }
procedure TOSWBFountainFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'ColorStart') then
  begin
    X := FColorStart[0];
    Y := FColorStart[1];
    Z := FColorStart[2];
    W := FColorStart[3];
  end
  else if SameText(Key, 'ColorEnd') then
  begin
    X := FColorEnd[0];
    Y := FColorEnd[1];
    Z := FColorEnd[2];
    W := FColorEnd[3];
  end
  else if SameText(Key, 'Direction') then
  begin
    X := FDirection[0];
    Y := FDirection[1];
    Z := FDirection[2];
    W := FDirection[3];
  end
  else if SameText(Key, 'Up') then
  begin
    X := FUp[0];
    Y := FUp[1];
    Z := FUp[2];
    W := FUp[3];
  end;
end;
{ @end $87C8D0 }

{ @routine $87CA08 TOSWBFountainFX_GetAffineVectorProperty }
procedure TOSWBFountainFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'PositionDispersionRange') then
  begin
    X := FPositionDispersionRange[0];
    Y := FPositionDispersionRange[1];
    Z := FPositionDispersionRange[2];
  end
  else if SameText(Key, 'Offset') then
  begin
    X := FOffset[0];
    Y := FOffset[1];
    Z := FOffset[2];
  end
  else if SameText(Key, 'ScaleFactor') then
  begin
    X := FScaleFactor[0];
    Y := FScaleFactor[1];
    Z := FScaleFactor[2];
  end;
end;
{ @end $87CA08 }

{ @routine $87CAD4 TOSWBFountainFX_LoadFromStruct }
function TOSWBFountainFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('LibSourceName', FName));
    ManagerName := Node.ReadAsString('LibManagerName', '');
    if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
    begin
      Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
      if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
        (Item.PFXType = pfxFountain) then
        SetManager(TOSWFountainFXManager(Item.FManager));
    end;
    FActived := Node.ReadAsBoolean('Actived', FActived);
    FMaxParticles := Node.ReadAsInteger('MaxParticles', FMaxParticles);
    FAddPerTime := Node.ReadAsInteger('AddPerTime', FAddPerTime);
    FDelPerTime := Node.ReadAsInteger('DelPerTime', FDelPerTime);
    FVelocityMax := Node.ReadAsInteger('VelocityMax', FVelocityMax);
    FVelocityMin := Node.ReadAsInteger('VelocityMin', FVelocityMin);
    FAngleStartMin := Node.ReadAsInteger('AngleStartMin', FAngleStartMin);
    FAngleStartMax := Node.ReadAsInteger('AngleStartMax', FAngleStartMax);
    FFloor := Node.ReadAsSingle('Floor', FFloor);
    FPositionDispersion := Node.ReadAsSingle('PositionDispersion', FPositionDispersion);
    FPositionDispersionRange := Node.ReadAsAffineVector('PositionDispersionRange', FPositionDispersionRange, 3);
    FOffset := Node.ReadAsAffineVector('Offset', FOffset, 3);
    FScaleFactor := Node.ReadAsAffineVector('ScaleFactor', FScaleFactor, 3);
    FDirection := Node.ReadAsVector('Direction', FDirection, 4);
    FUp := Node.ReadAsVector('Up', FUp, 4);
    FFountainSizeMin := Node.ReadAsSingle('FountainSizeMin', FFountainSizeMin);
    FFountainSizeMax := Node.ReadAsSingle('FountainSizeMax', FFountainSizeMax);
    FParticlesSizeMax := Node.ReadAsInteger('ParticlesSizeMax', FParticlesSizeMax);
    FParticlesSizeMin := Node.ReadAsInteger('ParticlesSizeMin', FParticlesSizeMin);
    FBoundingFactorMin := Node.ReadAsSingle('BoundingFactorMin', FBoundingFactorMin);
    FBoundingFactorMax := Node.ReadAsSingle('BoundingFactorMax', FBoundingFactorMax);
    FParticleMassMin := Node.ReadAsSingle('ParticleMassMin', FParticleMassMin);
    FParticleMassMax := Node.ReadAsSingle('ParticleMassMax', FParticleMassMax);
    FTimesFactorMin := Node.ReadAsSingle('TimesFactorMin', FTimesFactorMin);
    FTimesFactorMax := Node.ReadAsSingle('TimesFactorMax', FTimesFactorMax);
    FLifeFactorMin := Node.ReadAsSingle('LifeFactorMin', FLifeFactorMin);
    FLifeFactorMax := Node.ReadAsSingle('LifeFactorMax', FLifeFactorMax);
    FBounding := Node.ReadAsBoolean('Bounding', FBounding);
    FRelative := Node.ReadAsBoolean('Relative', FRelative);
    FColorStart := Node.ReadAsVector('ColorStart', FColorStart, 4);
    FColorEnd := Node.ReadAsVector('ColorEnd', FColorEnd, 4);
    FZWrite := Node.ReadAsBoolean('ZWrite', FZWrite);
    FZTest := Node.ReadAsBoolean('ZTest', FZTest);
    FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Node.ReadAsString('BlendingMode', cTBlendingMode[Ord(FBlendingMode)]), Ord(FBlendingMode)));
    FSpritesPerTexture := TSpritesPerTexture(GetEnumByName(cTSpritesPerTexture, Node.ReadAsString('SpritesPerTexture', cTSpritesPerTexture[FSpritesPerTexture]), Ord(FSpritesPerTexture)));
    SetLibMaterialName(Node.ReadAsString('LibMaterialName', FLibMaterialName));
    FGravity := Node.ReadAsSingle('Gravity', FGravity);
    FStartScale := Node.ReadAsSingle('StartScale', FStartScale);
    FStopScale := Node.ReadAsSingle('StopScale', FStopScale);
    FPowerScale := Node.ReadAsSingle('PowerScale', FPowerScale);
    FPowerColor := Node.ReadAsSingle('PowerColor', FPowerColor);
    UpdateFountain;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $87CAD4 }

{ @routine $87D3F8 TOSWBFountainFX_SaveToStruct }
function TOSWBFountainFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    Node.WriteAsBoolean('Actived', FActived);
    Node.WriteAsInteger('MaxParticles', FMaxParticles);
    Node.WriteAsInteger('AddPerTime', FAddPerTime);
    Node.WriteAsInteger('DelPerTime', FDelPerTime);
    Node.WriteAsInteger('VelocityMax', FVelocityMax);
    Node.WriteAsInteger('VelocityMin', FVelocityMin);
    Node.WriteAsInteger('AngleStartMin', FAngleStartMin);
    Node.WriteAsInteger('AngleStartMax', FAngleStartMax);
    Node.WriteAsSingle('Floor', FFloor);
    Node.WriteAsSingle('PositionDispersion', FPositionDispersion);
    Node.WriteAsAffineVector('PositionDispersionRange', FPositionDispersionRange, 3);
    Node.WriteAsAffineVector('Offset', FOffset, 3);
    Node.WriteAsAffineVector('ScaleFactor', FScaleFactor, 3);
    Node.WriteAsVector('Direction', FDirection, 4);
    Node.WriteAsVector('Up', FUp, 4);
    Node.WriteAsSingle('FountainSizeMin', FFountainSizeMin);
    Node.WriteAsSingle('FountainSizeMax', FFountainSizeMax);
    Node.WriteAsInteger('ParticlesSizeMax', FParticlesSizeMax);
    Node.WriteAsInteger('ParticlesSizeMin', FParticlesSizeMin);
    Node.WriteAsSingle('BoundingFactorMin', FBoundingFactorMin);
    Node.WriteAsSingle('BoundingFactorMax', FBoundingFactorMax);
    Node.WriteAsSingle('ParticleMassMin', FParticleMassMin);
    Node.WriteAsSingle('ParticleMassMax', FParticleMassMax);
    Node.WriteAsSingle('TimesFactorMin', FTimesFactorMin);
    Node.WriteAsSingle('TimesFactorMax', FTimesFactorMax);
    Node.WriteAsSingle('LifeFactorMin', FLifeFactorMin);
    Node.WriteAsSingle('LifeFactorMax', FLifeFactorMax);
    Node.WriteAsBoolean('Bounding', FBounding);
    Node.WriteAsBoolean('Relative', FRelative);
    Node.WriteAsVector('ColorStart', FColorStart, 4);
    Node.WriteAsVector('ColorEnd', FColorEnd, 4);
    Node.WriteAsBoolean('ZWrite', FZWrite);
    Node.WriteAsBoolean('ZTest', FZTest);
    Node.WriteAsString('BlendingMode', cTBlendingMode[Ord(FBlendingMode)]);
    Node.WriteAsString('SpritesPerTexture', cTSpritesPerTexture[FSpritesPerTexture]);
    Node.WriteAsString('LibMaterialName', FLibMaterialName);
    Node.WriteAsSingle('Gravity', FGravity);
    Node.WriteAsSingle('StartScale', FStartScale);
    Node.WriteAsSingle('StopScale', FStopScale);
    Node.WriteAsSingle('PowerScale', FPowerScale);
    Node.WriteAsSingle('PowerColor', FPowerColor);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $87D3F8 }

{ @routine $87DB6C TOSWFountainFXRenderer_RegisterManager }
procedure TOSWFountainFXRenderer.RegisterManager(Manager: TOSWFountainFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $87DB6C }

{ @routine $87DB94 TOSWFountainFXRenderer_UnRegisterManager }
procedure TOSWFountainFXRenderer.UnRegisterManager(Manager: TOSWFountainFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $87DB94 }

{ @routine $87DBA0 TOSWFountainFXRenderer_UnRegisterAll }
procedure TOSWFountainFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWFountainFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $87DBA0 }

{ @routine $87DBCC TOSWFountainFXRenderer_Create }
constructor TOSWFountainFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $87DBCC }

{ @routine $87DC24 TOSWFountainFXRenderer_Destroy }
destructor TOSWFountainFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $87DC24 }

{ @routine $87DC5C TOSWFountainFXRenderer_BuildList }
procedure TOSWFountainFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Effect: TOSWBFountainFX;
  Manager: TOSWFountainFXManager;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWFountainFXManager(FManagers.List^[I]);
    for J := Manager.FEffects.Count - 1 downto 0 do
    begin
      Effect := TOSWBFountainFX(Manager.FEffects[J]);
      glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
      if Effect.FRelative then glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
      Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
    end;
  end;
  glPopMatrix;
end;
{ @end $87DC5C }

// @unit-initialization $87DD58
// @unit-finalization $87DD1C

initialization
  RegisterOSWCollectionItemClass(TOSWBFountainFX);
finalization
  UnregisterOSWCollectionItemClass(TOSWBFountainFX);
end.

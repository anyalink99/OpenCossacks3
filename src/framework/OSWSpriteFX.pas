unit OSWSpriteFX;

interface

uses OSWPersistentClasses, Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWTexture, OSWCadencer, OSWGeometry, OSWObjects, SysUtils, OSWState;

type
  TSpriteFXSorting = (ssBackward, ssForward); // @size $01
  TOSWSpriteFXManager = class;
  TOSWSpriteFXRenderer = class;
  TOSWBSpriteFX = class;


  TOSWSpriteFXManager = class(TOSWCadenceAbleComponent) // @size $54
  public
    FEffects: TList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FRenderer: TOSWSpriteFXRenderer; // @offset $38
    LibManagerName: AnsiString; // @offset $3C
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $40
    FOnEndTimeReached: TNotifyEvent; // @offset $48
    FSorting: TSpriteFXSorting; // @offset $50
    destructor Destroy; override; // @addr $7F8F78
    procedure UnRegisterAllClients; // @addr $7F8E1C
    procedure UnRegisterClient(Effect: TOSWBSpriteFX); // @addr $7F8E08
    procedure RegisterClient(Effect: TOSWBSpriteFX); // @addr $7F8DA8
    procedure DoEndTimeReached(Sender: TObject); // @addr $7F8CC8
    procedure SetRenderer(Value: TOSWSpriteFXRenderer); // @addr $7F8D7C
    procedure SetCadencer(Value: TOSWCadencer); // @addr $7F8E50
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $7F8E7C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $7F9028
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $7F90AC
    procedure Assign(Source: TPersistent); override; // @addr $7F8FC8 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $7F8ECC @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $7F8F08 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7F9024 @slot $30
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWSpriteFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property Sorting: TSpriteFXSorting read FSorting write FSorting;
  end;

  TOSWBSpriteFX = class(TOSWObjectPostEffect) // @size $3C
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $7F9E24 @slot $34
  public
    FManager: TOSWSpriteFXManager; // @offset $10
    FSprite: TOSWSprite; // @offset $14
    FOnEndTimeFree: Boolean; // @offset $18
    FOnEndTimeHide: Boolean; // @offset $19
    FOnEndTimeDisable: Boolean; // @offset $1A
    FOnEndTimeFreeOwner: Boolean; // @offset $1B
    FOnEndTimeState: AnsiString; // @offset $1C
    FUnscale: Boolean; // @offset $20
    FUnrotate: Boolean; // @offset $21
    FUnposition: Boolean; // @offset $22
    FUseTLF: Boolean; // @offset $23
    FUseAnim: Boolean; // @offset $24
    FAnimIgnoreBlend: Boolean; // @offset $25
    FAnimNameOnly: AnsiString; // @offset $28
    FAnimIndOnly: Integer; // @offset $2C
    FAnimStartFrame: Integer; // @offset $30
    FAnimEndFrame: Integer; // @offset $34
    FAnimFadeTime: Single; // @offset $38
    {$IFDEF FPC}
    FClientListIndex: Integer;
    {$ENDIF}
    destructor Destroy; override; // @addr $7F9C24
    procedure AssignData(Source: TPersistent); // @addr $7F9C5C
    function IsNeedSprite: Boolean; // @addr $7F9D28
    procedure SetManager(Value: TOSWSpriteFXManager); // @addr $7F9B4C
    procedure Assign(Source: TPersistent); override; // @addr $7F9CF0 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $7F90E0 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $7F9544 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $7F9B74 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $7F9F7C @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $7F9FA4 @slot $24
    class function UniqueItem: Boolean; override; // @addr $7F9FCC @slot $2C
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $7F9FD0 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $7FA4F8 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $7FA588 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $7FABDC @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $7FACC4 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $7FAE10 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $7FB160 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $7FB680 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $7FB710 @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $7FBD24 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $7FBDE0 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $7FBF5C @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $7FC26C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $7FD258 @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $7FDF14 @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $7FDF74 @slot $90
  end;

  TOSWSpriteFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    FManagers: TPersistentObjectList; // @offset $A0
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $7FE088 @slot $90
    destructor Destroy; override; // @addr $7FE050
    procedure UnRegisterAll; // @addr $7FDFCC
    procedure UnRegisterManager(Manager: TOSWSpriteFXManager); // @addr $7FDFC0
    procedure RegisterManager(Manager: TOSWSpriteFXManager); // @addr $7FDF98
    constructor Create(AOwner: TComponent); override; // @addr $7FDFF8 @slot $2C
  end;

function GetOrCreateSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX; overload; // @addr $7FE390

function GetSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX; // @addr $7FE3A8

function GetOrCreateSpriteFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBSpriteFX; overload; // @addr $7FE304 @identity FindOrCreateSpriteEffectInCollection

const
  cTSpriteFXSorting: array[TSpriteFXSorting] of AnsiString = ('ssBackward', 'ssForward'); // @addr $8FA61C

implementation

uses XParticleFX, OSWOpenGL, XGameObject, XProject, XSpacePartition;





{ @routine $7F8CC8 TOSWSpriteFXManager_DoEndTimeReached }
procedure TOSWSpriteFXManager.DoEndTimeReached(Sender: TObject);
begin
  if Assigned(TOSWSprite(Sender).TagObject) and
    (TOSWSprite(Sender).TagObject is TOSWBSpriteFX) then
  begin
    if Assigned(Self.OnEndTimeReached) then
      Self.OnEndTimeReached(Sender);
    with TOSWSprite(Sender) do
    begin
      if TOSWBSpriteFX(FSpatialData).FOnEndTimeHide then
        SetVisible(False);
      if TOSWBSpriteFX(FSpatialData).FOnEndTimeDisable then
        FEnabled := False;
    end;
    if TOSWBSpriteFX(TOSWSprite(Sender).FSpatialData).FOnEndTimeFree then
      TOSWBSpriteFX(TOSWSprite(Sender).FSpatialData).Free
    else
      with TOSWSprite(Sender) do
        if TOSWBSpriteFX(FSpatialData).FOnEndTimeFreeOwner and Assigned(gProject) then
          gProject.GetSpacePartition.AddToDestroyList(
            TOSWBSpriteFX(FSpatialData).OwnerBaseSceneObject);
  end;
end;
{ @end $7F8CC8 }

{ @routine $7F8D7C TOSWSpriteFXManager_SetRenderer }
procedure TOSWSpriteFXManager.SetRenderer(Value: TOSWSpriteFXRenderer);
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
{ @end $7F8D7C }

{ @routine $7F8DA8 TOSWSpriteFXManager_RegisterClient }
procedure TOSWSpriteFXManager.RegisterClient(Effect: TOSWBSpriteFX);
begin
  {$IFDEF FPC}
  if Assigned(Effect) then
  begin
    if (Effect.FClientListIndex >= 0) and (Effect.FClientListIndex < FEffects.Count) and
       (FEffects.List^[Effect.FClientListIndex] = Pointer(Effect)) then
      Exit;
    Effect.FClientListIndex := FEffects.Count;
    FEffects.Add(Effect);
    Effect.FManager := Self;
    Effect.FSprite.Material.SetMaterialLibrary(FMaterialLibrary);
    Effect.FSprite.Material.SetLibMaterialName(Effect.FSprite.Material.LibMaterialName);
    Effect.FSprite.FOnEndTimeReached := DoEndTimeReached;
  end;
  {$ELSE}
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
    Effect.FSprite.Material.SetMaterialLibrary(FMaterialLibrary);
    Effect.FSprite.Material.SetLibMaterialName(Effect.FSprite.Material.LibMaterialName);
    Effect.FSprite.FOnEndTimeReached := DoEndTimeReached;
  end;
  {$ENDIF}
end;
{ @end $7F8DA8 }

{ @routine $7F8E08 TOSWSpriteFXManager_UnRegisterClient }
procedure TOSWSpriteFXManager.UnRegisterClient(Effect: TOSWBSpriteFX);
{$IFDEF FPC}
var
  Idx, LastIdx: Integer;
  LastEff: TOSWBSpriteFX;
{$ENDIF}
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    {$IFDEF FPC}
    Idx := Effect.FClientListIndex;
    if (Idx < 0) or (Idx >= FEffects.Count) or (FEffects.List^[Idx] <> Pointer(Effect)) then
      Idx := FEffects.IndexOf(Effect);
    if Idx >= 0 then
    begin
      LastIdx := FEffects.Count - 1;
      if Idx <> LastIdx then
      begin
        LastEff := TOSWBSpriteFX(FEffects.List^[LastIdx]);
        FEffects.List^[Idx] := LastEff;
        if LastEff <> nil then LastEff.FClientListIndex := Idx;
      end;
      FEffects.Delete(LastIdx);
    end;
    Effect.FClientListIndex := -1;
    {$ELSE}
    FEffects.Remove(Effect);
    {$ENDIF}
  end;
end;
{ @end $7F8E08 }

{ @routine $7F8E1C TOSWSpriteFXManager_UnRegisterAllClients }
procedure TOSWSpriteFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
  begin
    TOSWBSpriteFX(FEffects[I]).FManager := nil;
    {$IFDEF FPC}
    TOSWBSpriteFX(FEffects[I]).FClientListIndex := -1;
    {$ENDIF}
  end;
  FEffects.Clear;
end;
{ @end $7F8E1C }

{ @routine $7F8E50 TOSWSpriteFXManager_SetCadencer }
procedure TOSWSpriteFXManager.SetCadencer(Value: TOSWCadencer);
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
{ @end $7F8E50 }

{ @routine $7F8E7C TOSWSpriteFXManager_SetMaterialLibrary }
procedure TOSWSpriteFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to FEffects.Count - 1 do
    with TOSWBSpriteFX(FEffects[I]) do
    begin
      FSprite.Material.SetMaterialLibrary(FMaterialLibrary);
      FSprite.Material.SetLibMaterialName(FSprite.Material.LibMaterialName);
    end;
end;
{ @end $7F8E7C }

{ @routine $7F8ECC TOSWSpriteFXManager_Notification }
procedure TOSWSpriteFXManager.Notification(AComponent: TComponent; Operation: TOperation);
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
{ @end $7F8ECC }

{ @routine $7F8F08 TOSWSpriteFXManager_Create }
constructor TOSWSpriteFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FCadencer := nil;
  FRenderer := nil;
  LibManagerName := '';
  FMaterialLibrary := nil;
  OnEndTimeReached := nil;
  FSorting := ssBackward;
end;
{ @end $7F8F08 }

{ @routine $7F8F78 TOSWSpriteFXManager_Destroy }
destructor TOSWSpriteFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FEffects.Free;
  inherited Destroy;
end;
{ @end $7F8F78 }

{ @routine $7F8FC8 TOSWSpriteFXManager_Assign }
procedure TOSWSpriteFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWSpriteFXManager then
    with TOSWSpriteFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
      Self.SetMaterialLibrary(FMaterialLibrary);
      Self.OnEndTimeReached := OnEndTimeReached;
      Self.FSorting := FSorting;
    end;
end;
{ @end $7F8FC8 }

{ @routine $7F9024 TOSWSpriteFXManager_DoProgress }
procedure TOSWSpriteFXManager.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $7F9024 }

{ @routine $7F9028 TOSWSpriteFXManager_LoadFromStruct }
function TOSWSpriteFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    FSorting := TSpriteFXSorting(GetEnumByName(cTSpriteFXSorting, Node.ReadAsString('Sorting', ''), Ord(FSorting)));
    Result := True;
  end;
end;
{ @end $7F9028 }

{ @routine $7F90AC TOSWSpriteFXManager_SaveToStruct }
function TOSWSpriteFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.WriteAsString('Sorting', cTSpriteFXSorting[FSorting]);
    Result := True;
  end;
end;
{ @end $7F90AC }

{ @routine $7F90E0 TOSWBSpriteFX_WriteToFiler }
procedure TOSWBSpriteFX.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  Writer.WriteSingle(FSprite.FWidth);
  Writer.WriteSingle(FSprite.FHeight);
  Writer.WriteSingle(FSprite.FRotation);
  Writer.WriteSingle(FSprite.FAlphaChannel);
  Writer.WriteBoolean(FSprite.FNoZWrite);
  Writer.WriteBoolean(FSprite.FNoZTest);
  Writer.WriteBoolean(FSprite.FMirrorU);
  Writer.WriteBoolean(FSprite.FMirrorV);
  FSprite.FStartColor.WriteToFiler(Writer);
  FSprite.FLifeColor.WriteToFiler(Writer);
  FSprite.FEndColor.WriteToFiler(Writer);
  Writer.WriteBoolean(FSprite.FUseLifeColor);
  Writer.WriteString(FSprite.Material.LibMaterialName);
  Writer.WriteSingle(FSprite.FStartTime);
  Writer.WriteSingle(FSprite.FStartPower);
  Writer.WriteSingle(FSprite.FLifeTime);
  Writer.WriteSingle(FSprite.FEndTime);
  Writer.WriteSingle(FSprite.FEndPower);
  Writer.WriteSingle(FSprite.FBirthTime);
  Writer.WriteSingle(FSprite.FCurrTime);
  Writer.WriteString(FOnEndTimeState);
  Writer.WriteBoolean(FOnEndTimeFree);
  Writer.WriteBoolean(FOnEndTimeHide);
  Writer.WriteBoolean(FOnEndTimeDisable);
  Writer.WriteBoolean(FOnEndTimeFreeOwner);
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
  Writer.WriteBoolean(FUseTLF);
  Writer.WriteBoolean(FUseAnim);
  Writer.WriteBoolean(FAnimIgnoreBlend);
  Writer.WriteString(FAnimNameOnly);
  Writer.WriteInteger(FAnimIndOnly);
  Writer.WriteInteger(FAnimStartFrame);
  Writer.WriteInteger(FAnimEndFrame);
  Writer.WriteSingle(FAnimFadeTime);
  Writer.WriteBoolean(FSprite.FTimeLoop);
  Writer.WriteBoolean(FSprite.FTimeLoopBackward);
  Writer.WriteBoolean(FSprite.FTimeBounceBackward);
  FSprite.FPosition.WriteToFiler(Writer);
  FSprite.FScale.WriteToFiler(Writer);
  FSprite.FDirection.WriteToFiler(Writer);
  FSprite.FUp.WriteToFiler(Writer);
  Writer.WriteBoolean(FSprite.FVisible);
  Writer.WriteSingle(FSprite.FTurn);
  Writer.WriteBoolean(FSprite.FLerpScale);
  Writer.WriteBoolean(FSprite.FLerpRotation);
  Writer.WriteSingle(FSprite.FStartScale);
  Writer.WriteSingle(FSprite.FStartRotation);
  Writer.WriteSingle(FSprite.FEndScale);
  Writer.WriteSingle(FSprite.FEndRotation);
  Writer.WriteSingle(FSprite.FSleepTime);
  Writer.Write(FSprite.FStartPosition, SizeOf(FSprite.FStartPosition));
  Writer.Write(FSprite.FEndPosition, SizeOf(FSprite.FEndPosition));
  Writer.WriteBoolean(FSprite.FLerpPosition);
  Writer.WriteBoolean(FSprite.FLerpAround);
  Writer.Write(FSprite.FTexScale, SizeOf(FSprite.FTexScale));
  Writer.Write(FSprite.FTexScroll, SizeOf(FSprite.FTexScroll));
  Writer.Write(FSprite.FTexOffset, SizeOf(FSprite.FTexOffset));
  Writer.WriteSingle(FSprite.FTurnTime);
  Writer.WriteSingle(FSprite.FTurnDelta);
  Writer.WriteSingle(FSprite.FScrollTime);
  Writer.WriteSingle(FSprite.FScrollDelta);
  Writer.WriteSingle(FSprite.FAlphaStartFactor);
  Writer.WriteSingle(FSprite.FAlphaEndFactor);
  Writer.WriteSingle(FSprite.FAlphaTime);
  Writer.WriteSingle(FSprite.FAlphaDelta);
  Writer.WriteSingle(FSprite.FAlphaPower);
  Writer.WriteBoolean(FSprite.FAlphaReset);
  Writer.WriteBoolean(FSprite.FAlphaDisabled);
  Writer.WriteBoolean(FSprite.FAlphaInvisible);
  Writer.WriteBoolean(FSprite.FEnabled);
end;
{ @end $7F90E0 }

{ @routine $7F9544 TOSWBSpriteFX_ReadFromFiler }
procedure TOSWBSpriteFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
  ElapsedTime: Double;
  Vector: TAffineVector;
begin
  inherited;
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxSprite) then
      SetManager(TOSWSpriteFXManager(Item.FManager));
  end;
  FSprite.SetWidth(Reader.ReadSingle);
  FSprite.SetHeight(Reader.ReadSingle);
  FSprite.SetRotation(Reader.ReadSingle);
  FSprite.SetAlphaChannel(Reader.ReadSingle);
  FSprite.SetNoZWrite(Reader.ReadBoolean);
  FSprite.SetNoZTest(Reader.ReadBoolean);
  FSprite.SetMirrorU(Reader.ReadBoolean);
  FSprite.SetMirrorV(Reader.ReadBoolean);
  FSprite.FStartColor.ReadFromFiler(Reader);
  FSprite.FLifeColor.ReadFromFiler(Reader);
  FSprite.FEndColor.ReadFromFiler(Reader);
  FSprite.FUseLifeColor := Reader.ReadBoolean;
  FSprite.Material.SetLibMaterialName(Reader.ReadString);
  FSprite.FStartTime := Reader.ReadSingle;
  FSprite.FStartPower := Reader.ReadSingle;
  FSprite.FLifeTime := Reader.ReadSingle;
  FSprite.FEndTime := Reader.ReadSingle;
  FSprite.FEndPower := Reader.ReadSingle;
  FSprite.FBirthTime := Reader.ReadSingle;
  FSprite.FCurrTime := Reader.ReadSingle;
  if OwnerBaseSceneObject <> nil then
  begin
    ElapsedTime := FSprite.FCurrTime - FSprite.FBirthTime;
    FSprite.FCurrTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
    FSprite.FBirthTime := FSprite.FCurrTime - ElapsedTime;
  end;
  FOnEndTimeState := Reader.ReadString;
  FOnEndTimeFree := Reader.ReadBoolean;
  FOnEndTimeHide := Reader.ReadBoolean;
  FOnEndTimeDisable := Reader.ReadBoolean;
  FOnEndTimeFreeOwner := Reader.ReadBoolean;
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
  FUseTLF := Reader.ReadBoolean;
  FUseAnim := Reader.ReadBoolean;
  FAnimIgnoreBlend := Reader.ReadBoolean;
  FAnimNameOnly := Reader.ReadString;
  FAnimIndOnly := Reader.ReadInteger;
  FAnimStartFrame := Reader.ReadInteger;
  FAnimEndFrame := Reader.ReadInteger;
  FAnimFadeTime := Reader.ReadSingle;
  FSprite.FTimeLoop := Reader.ReadBoolean;
  FSprite.FTimeLoopBackward := Reader.ReadBoolean;
  FSprite.FTimeBounceBackward := Reader.ReadBoolean;
  FSprite.FPosition.ReadFromFiler(Reader);
  FSprite.FScale.ReadFromFiler(Reader);
  FSprite.FDirection.ReadFromFiler(Reader);
  FSprite.FUp.ReadFromFiler(Reader);
  FSprite.SetVisible(Reader.ReadBoolean);
  FSprite.FTurn := Reader.ReadSingle;
  FSprite.FLerpScale := Reader.ReadBoolean;
  FSprite.FLerpRotation := Reader.ReadBoolean;
  FSprite.FStartScale := Reader.ReadSingle;
  FSprite.FStartRotation := Reader.ReadSingle;
  FSprite.FEndScale := Reader.ReadSingle;
  FSprite.FEndRotation := Reader.ReadSingle;
  FSprite.FSleepTime := Reader.ReadSingle;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FStartPosition := Vector;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FEndPosition := Vector;
  FSprite.FLerpPosition := Reader.ReadBoolean;
  FSprite.FLerpAround := Reader.ReadBoolean;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FTexScale := Vector;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FTexScroll := Vector;
  Reader.Read(Vector, SizeOf(Vector));
  FSprite.FTexOffset := Vector;
  FSprite.FTurnTime := Reader.ReadSingle;
  FSprite.FTurnDelta := Reader.ReadSingle;
  FSprite.FScrollTime := Reader.ReadSingle;
  FSprite.FScrollDelta := Reader.ReadSingle;
  FSprite.FAlphaStartFactor := Reader.ReadSingle;
  FSprite.FAlphaEndFactor := Reader.ReadSingle;
  FSprite.FAlphaTime := Reader.ReadSingle;
  FSprite.FAlphaDelta := Reader.ReadSingle;
  FSprite.FAlphaPower := Reader.ReadSingle;
  FSprite.FAlphaReset := Reader.ReadBoolean;
  FSprite.FAlphaDisabled := Reader.ReadBoolean;
  FSprite.FAlphaInvisible := Reader.ReadBoolean;
  FSprite.FEnabled := Reader.ReadBoolean;
end;
{ @end $7F9544 }

{ @routine $7F9B4C TOSWBSpriteFX_SetManager }
procedure TOSWBSpriteFX.SetManager(Value: TOSWSpriteFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $7F9B4C }

{ @routine $7F9B74 TOSWBSpriteFX_Create }
constructor TOSWBSpriteFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  {$IFDEF FPC}
  FClientListIndex := -1;
  {$ENDIF}
  FSprite := TOSWSprite.Create(nil);
  FSprite.FSpatialData := Self;
  FOnEndTimeFree := False;
  FOnEndTimeHide := False;
  FOnEndTimeDisable := False;
  FOnEndTimeFreeOwner := False;
  FOnEndTimeState := '';
  FUnscale := False;
  FUnrotate := False;
  FUnposition := False;
  FUseTLF := False;
  FUseAnim := False;
  FAnimIgnoreBlend := True;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FAnimFadeTime := 0.5;
end;
{ @end $7F9B74 }

{ @routine $7F9C24 TOSWBSpriteFX_Destroy }
destructor TOSWBSpriteFX.Destroy;
begin
  SetManager(nil);
  FSprite.Free;
  inherited Destroy;
end;
{ @end $7F9C24 }

{ @routine $7F9C5C TOSWBSpriteFX_AssignData }
procedure TOSWBSpriteFX.AssignData(Source: TPersistent);
begin
  if Source is TOSWBSpriteFX then
    with TOSWBSpriteFX(Source) do
    begin
      Self.FSprite.AssignData(FSprite);
      Self.FOnEndTimeFree := FOnEndTimeFree;
      Self.FOnEndTimeHide := FOnEndTimeHide;
      Self.FOnEndTimeDisable := FOnEndTimeDisable;
      Self.FOnEndTimeFreeOwner := FOnEndTimeFreeOwner;
      Self.FOnEndTimeState := FOnEndTimeState;
      Self.FUnscale := FUnscale;
      Self.FUnrotate := FUnrotate;
      Self.FUnposition := FUnposition;
      Self.FUseTLF := FUseTLF;
      Self.FUseAnim := FUseAnim;
      Self.FAnimIgnoreBlend := FAnimIgnoreBlend;
      Self.FAnimNameOnly := FAnimNameOnly;
      Self.FAnimIndOnly := FAnimIndOnly;
      Self.FAnimStartFrame := FAnimStartFrame;
      Self.FAnimEndFrame := FAnimEndFrame;
      Self.FAnimFadeTime := FAnimFadeTime;
    end;
end;
{ @end $7F9C5C }

{ @routine $7F9CF0 TOSWBSpriteFX_Assign }
procedure TOSWBSpriteFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBSpriteFX then
  begin
    SetManager(TOSWBSpriteFX(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $7F9CF0 }

{ @routine $7F9D28 TOSWBSpriteFX_IsNeedSprite }
function TOSWBSpriteFX.IsNeedSprite: Boolean;
var
  Target: TXGameObject;
begin
  if OwnerBaseSceneObject is TXGameObject then
  begin
    Target := TXGameObject(OwnerBaseSceneObject);
    Result := (Target.GetEndFrame > Target.GetStartFrame) and
      ((not FAnimIgnoreBlend) or (Target.FActor.FTransitionFrame = -1)) and
      ((FAnimNameOnly = '') or SameText(Target.FActor.GetFrameAnimationName, FAnimNameOnly)) and
      ((FAnimIndOnly = -1) or (FAnimIndOnly = Target.FActor.CurrentAnimationIndex)) and
      ((FAnimStartFrame = -1) or (Target.FActor.FCurrentFrame >= FAnimStartFrame)) and
      ((FAnimEndFrame = -1) or (Target.FActor.FCurrentFrame <= FAnimEndFrame));
  end
  else
    Result := False;
end;
{ @end $7F9D28 }

{ @routine $7F9E24 TOSWBSpriteFX_DoProgress }
procedure TOSWBSpriteFX.DoProgress(const ProgressTime: TProgressTimes);
begin
  inherited DoProgress(ProgressTime);
  if FUseAnim then
  begin
    if IsNeedSprite then
    begin
      if not FSprite.FVisible then
      begin
        FSprite.SetVisible(True);
        if OwnerBaseSceneObject <> nil then
        begin
          FSprite.FCurrTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
          FSprite.FBirthTime := TOSWCadencer(OwnerBaseSceneObject.Scene.Cadencer).CurrentTime;
        end;
        if FAnimFadeTime > 0 then
        begin
          FSprite.FAlphaStartFactor := 0;
          FSprite.FAlphaEndFactor := 1;
          FSprite.FAlphaTime := FAnimFadeTime;
          FSprite.FAlphaDelta := 0;
          FSprite.FAlphaReset := True;
          FSprite.FAlphaInvisible := False;
        end;
      end;
    end
    else if FSprite.FVisible then
    begin
      if FAnimFadeTime > 0 then
      begin
        if (FSprite.FAlphaTime = 0) or not FSprite.FAlphaInvisible or
          (FSprite.FAlphaEndFactor <> 0) then
        begin
          FSprite.FAlphaStartFactor := 1;
          FSprite.FAlphaEndFactor := 0;
          FSprite.FAlphaTime := FAnimFadeTime;
          FSprite.FAlphaDelta := 0;
          FSprite.FAlphaReset := True;
          FSprite.FAlphaInvisible := True;
        end;
      end
      else
        FSprite.SetVisible(False);
    end;
  end;
  FSprite.DoProgress(ProgressTime);
end;
{ @end $7F9E24 }

{ @routine $7F9F7C TOSWBSpriteFX_FriendlyName }
class function TOSWBSpriteFX.FriendlyName: AnsiString;
begin
  Result := 'SpriteFX';
end;
{ @end $7F9F7C }

{ @routine $7F9FA4 TOSWBSpriteFX_FriendlyDescription }
class function TOSWBSpriteFX.FriendlyDescription: AnsiString;
begin
  Result := 'Sprite FX';
end;
{ @end $7F9FA4 }

{ @routine $7F9FCC TOSWBSpriteFX_UniqueItem }
class function TOSWBSpriteFX.UniqueItem: Boolean;
begin
  Result := False;
end;
{ @end $7F9FCC }

{ @routine $7F9FD0 TOSWBSpriteFX_SetBoolProperty }
procedure TOSWBSpriteFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'NoZWrite') then
    FSprite.SetNoZWrite(Value)
  else if SameText(Key, 'NoZTest') then
    FSprite.SetNoZTest(Value)
  else if SameText(Key, 'MirrorU') then
    FSprite.SetMirrorU(Value)
  else if SameText(Key, 'MirrorV') then
    FSprite.SetMirrorV(Value)
  else if SameText(Key, 'UseLifeColor') then
    FSprite.FUseLifeColor := Value
  else if SameText(Key, 'OnEndTimeFree') then
    FOnEndTimeFree := Value
  else if SameText(Key, 'OnEndTimeHide') then
    FOnEndTimeHide := Value
  else if SameText(Key, 'OnEndTimeDisable') then
    FOnEndTimeDisable := Value
  else if SameText(Key, 'OnEndTimeFreeOwner') then
    FOnEndTimeFreeOwner := Value
  else if SameText(Key, 'TimeLoop') then
    FSprite.FTimeLoop := Value
  else if SameText(Key, 'TimeLoopBackward') then
    FSprite.FTimeLoopBackward := Value
  else if SameText(Key, 'TimeBounceBackward') then
    FSprite.FTimeBounceBackward := Value
  else if SameText(Key, 'Visible') then
    FSprite.SetVisible(Value)
  else if SameText(Key, 'LerpScale') then
    FSprite.FLerpScale := Value
  else if SameText(Key, 'LerpRotation') then
    FSprite.FLerpRotation := Value
  else if SameText(Key, 'LerpPosition') then
    FSprite.FLerpPosition := Value
  else if SameText(Key, 'LerpAround') then
    FSprite.FLerpAround := Value
  else if SameText(Key, 'AlphaReset') then
    FSprite.FAlphaReset := Value
  else if SameText(Key, 'AlphaDisabled') then
    FSprite.FAlphaDisabled := Value
  else if SameText(Key, 'AlphaInvisible') then
    FSprite.FAlphaInvisible := Value
  else if SameText(Key, 'Enabled') then
    FSprite.FEnabled := Value
  else if SameText(Key, 'Unscale') then
    FUnscale := Value
  else if SameText(Key, 'Unrotate') then
    FUnrotate := Value
  else if SameText(Key, 'Unposition') then
    FUnposition := Value
  else if SameText(Key, 'UseTLF') then
    FUseTLF := Value
  else if SameText(Key, 'UseAnim') then
    FUseAnim := Value
  else if SameText(Key, 'AnimIgnoreBlend') then
    FAnimIgnoreBlend := Value;
end;
{ @end $7F9FD0 }

{ @routine $7FA4F8 TOSWBSpriteFX_SetIntProperty }
procedure TOSWBSpriteFX.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'AnimIndOnly') then
    FAnimIndOnly := Value
  else if SameText(Key, 'AnimStartFrame') then
    FAnimStartFrame := Value
  else if SameText(Key, 'AnimEndFrame') then
    FAnimEndFrame := Value;
end;
{ @end $7FA4F8 }

{ @routine $7FA588 TOSWBSpriteFX_SetFloatProperty }
procedure TOSWBSpriteFX.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'SquareSize') then
    FSprite.SetSquareSize(Value)
  else if SameText(Key, 'Width') then
    FSprite.SetWidth(Value)
  else if SameText(Key, 'Height') then
    FSprite.SetHeight(Value)
  else if SameText(Key, 'Rotation') then
    FSprite.SetRotation(Value)
  else if SameText(Key, 'AlphaChannel') then
    FSprite.SetAlphaChannel(Value)
  else if SameText(Key, 'StartTime') then
    FSprite.FStartTime := Value
  else if SameText(Key, 'StartPower') then
    FSprite.FStartPower := Value
  else if SameText(Key, 'LifeTime') then
    FSprite.FLifeTime := Value
  else if SameText(Key, 'EndTime') then
    FSprite.FEndTime := Value
  else if SameText(Key, 'EndPower') then
    FSprite.FEndPower := Value
  else if SameText(Key, 'BirthTime') then
    FSprite.FBirthTime := Value
  else if SameText(Key, 'CurrTime') then
    FSprite.FCurrTime := Value
  else if SameText(Key, 'Turn') then
    FSprite.FTurn := Value
  else if SameText(Key, 'StartScale') then
    FSprite.FStartScale := Value
  else if SameText(Key, 'StartRotation') then
    FSprite.FStartRotation := Value
  else if SameText(Key, 'EndScale') then
    FSprite.FEndScale := Value
  else if SameText(Key, 'EndRotation') then
    FSprite.FEndRotation := Value
  else if SameText(Key, 'SleepTime') then
    FSprite.FSleepTime := Value
  else if SameText(Key, 'TurnTime') then
    FSprite.FTurnTime := Value
  else if SameText(Key, 'TurnDelta') then
    FSprite.FTurnDelta := Value
  else if SameText(Key, 'ScrollTime') then
    FSprite.FScrollTime := Value
  else if SameText(Key, 'ScrollDelta') then
    FSprite.FScrollDelta := Value
  else if SameText(Key, 'AlphaStartFactor') then
    FSprite.FAlphaStartFactor := Value
  else if SameText(Key, 'AlphaEndFactor') then
    FSprite.FAlphaEndFactor := Value
  else if SameText(Key, 'AlphaTime') then
    FSprite.FAlphaTime := Value
  else if SameText(Key, 'AlphaDelta') then
    FSprite.FAlphaDelta := Value
  else if SameText(Key, 'AlphaPower') then
    FSprite.FAlphaPower := Value
  else if SameText(Key, 'CurrTimeScale') then
  begin
    FSprite.FStartScale := Value;
    FSprite.FEndScale := Value;
  end
  else if SameText(Key, 'CurrTimeRotation') then
  begin
    FSprite.FStartRotation := Value;
    FSprite.FEndRotation := Value;
  end
  else if SameText(Key, 'AnimFadeTime') then
    FAnimFadeTime := Value;
end;
{ @end $7FA588 }

{ @routine $7FABDC TOSWBSpriteFX_SetStringProperty }
procedure TOSWBSpriteFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'LibMaterialName') then
    FSprite.Material.SetLibMaterialName(Value)
  else if SameText(Key, 'OnEndTimeState') then
    FOnEndTimeState := Value
  else if SameText(Key, 'AnimNameOnly') then
    FAnimNameOnly := Value;
end;
{ @end $7FABDC }

{ @routine $7FACC4 TOSWBSpriteFX_SetVectorProperty }
procedure TOSWBSpriteFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'StartColor') then
    FSprite.FStartColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'LifeColor') then
    FSprite.FLifeColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'EndColor') then
    FSprite.FEndColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'CurrTimeColor') then
  begin
    FSprite.FStartColor.SetColor(X, Y, Z, W);
    FSprite.FLifeColor.SetColor(X, Y, Z, W);
    FSprite.FEndColor.SetColor(X, Y, Z, W);
  end;
end;
{ @end $7FACC4 }

{ @routine $7FAE10 TOSWBSpriteFX_SetAffineVectorProperty }
procedure TOSWBSpriteFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
    FSprite.FPosition.SetPoint(X, Y, Z)
  else if SameText(Key, 'Scale') then
    FSprite.FScale.SetVector(X, Y, Z)
  else if SameText(Key, 'Direction') then
    FSprite.FDirection.SetVector(X, Y, Z)
  else if SameText(Key, 'Up') then
    FSprite.FUp.SetVector(X, Y, Z)
  else if SameText(Key, 'StartPosition') then
    FSprite.FStartPosition := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'EndPosition') then
    FSprite.FEndPosition := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'TexScale') then
    FSprite.FTexScale := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'TexScroll') then
    FSprite.FTexScroll := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'TexOffset') then
    FSprite.FTexOffset := AffineVectorMake(X, Y, Z)
  else if SameText(Key, 'CurrTimePosition') then
  begin
    FSprite.FStartPosition := AffineVectorMake(X, Y, Z);
    FSprite.FPosition.SetPoint(X, Y, Z);
    FSprite.FEndPosition := AffineVectorMake(X, Y, Z);
  end;
end;
{ @end $7FAE10 }

{ @routine $7FB160 TOSWBSpriteFX_GetBoolProperty }
function TOSWBSpriteFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'NoZWrite') then
    Result := FSprite.FNoZWrite
  else if SameText(Key, 'NoZTest') then
    Result := FSprite.FNoZTest
  else if SameText(Key, 'MirrorU') then
    Result := FSprite.FMirrorU
  else if SameText(Key, 'MirrorV') then
    Result := FSprite.FMirrorV
  else if SameText(Key, 'UseLifeColor') then
    Result := FSprite.FUseLifeColor
  else if SameText(Key, 'OnEndTimeFree') then
    Result := FOnEndTimeFree
  else if SameText(Key, 'OnEndTimeHide') then
    Result := FOnEndTimeHide
  else if SameText(Key, 'OnEndTimeDisable') then
    Result := FOnEndTimeDisable
  else if SameText(Key, 'OnEndTimeFreeOwner') then
    Result := FOnEndTimeFreeOwner
  else if SameText(Key, 'TimeLoop') then
    Result := FSprite.FTimeLoop
  else if SameText(Key, 'TimeLoopBackward') then
    Result := FSprite.FTimeLoopBackward
  else if SameText(Key, 'TimeBounceBackward') then
    Result := FSprite.FTimeBounceBackward
  else if SameText(Key, 'Visible') then
    Result := FSprite.FVisible
  else if SameText(Key, 'LerpScale') then
    Result := FSprite.FLerpScale
  else if SameText(Key, 'LerpRotation') then
    Result := FSprite.FLerpRotation
  else if SameText(Key, 'LerpPosition') then
    Result := FSprite.FLerpPosition
  else if SameText(Key, 'LerpAround') then
    Result := FSprite.FLerpAround
  else if SameText(Key, 'AlphaReset') then
    Result := FSprite.FAlphaReset
  else if SameText(Key, 'AlphaDisabled') then
    Result := FSprite.FAlphaDisabled
  else if SameText(Key, 'AlphaInvisible') then
    Result := FSprite.FAlphaInvisible
  else if SameText(Key, 'Enabled') then
    Result := FSprite.FEnabled
  else if SameText(Key, 'Unscale') then
    Result := FUnscale
  else if SameText(Key, 'Unrotate') then
    Result := FUnrotate
  else if SameText(Key, 'Unposition') then
    Result := FUnposition
  else if SameText(Key, 'UseTLF') then
    Result := FUseTLF
  else if SameText(Key, 'UseAnim') then
    Result := FUseAnim
  else if SameText(Key, 'AnimIgnoreBlend') then
    Result := FAnimIgnoreBlend
  else
    Result := False;
end;
{ @end $7FB160 }

{ @routine $7FB680 TOSWBSpriteFX_GetIntProperty }
function TOSWBSpriteFX.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'AnimIndOnly') then
    Result := FAnimIndOnly
  else if SameText(Key, 'AnimStartFrame') then
    Result := FAnimStartFrame
  else if SameText(Key, 'AnimEndFrame') then
    Result := FAnimEndFrame
  else
    Result := 0;
end;
{ @end $7FB680 }

{ @routine $7FB710 TOSWBSpriteFX_GetFloatProperty }
function TOSWBSpriteFX.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Width') then
    Result := FSprite.FWidth
  else if SameText(Key, 'Height') then
    Result := FSprite.FHeight
  else if SameText(Key, 'Rotation') then
    Result := FSprite.FRotation
  else if SameText(Key, 'AlphaChannel') then
    Result := FSprite.FAlphaChannel
  else if SameText(Key, 'StartTime') then
    Result := FSprite.FStartTime
  else if SameText(Key, 'StartPower') then
    Result := FSprite.FStartPower
  else if SameText(Key, 'LifeTime') then
    Result := FSprite.FLifeTime
  else if SameText(Key, 'EndTime') then
    Result := FSprite.FEndTime
  else if SameText(Key, 'EndPower') then
    Result := FSprite.FEndPower
  else if SameText(Key, 'BirthTime') then
    Result := FSprite.FBirthTime
  else if SameText(Key, 'CurrTime') then
    Result := FSprite.FCurrTime
  else if SameText(Key, 'Turn') then
    Result := FSprite.FTurn
  else if SameText(Key, 'StartScale') then
    Result := FSprite.FStartScale
  else if SameText(Key, 'StartRotation') then
    Result := FSprite.FStartRotation
  else if SameText(Key, 'EndScale') then
    Result := FSprite.FEndScale
  else if SameText(Key, 'EndRotation') then
    Result := FSprite.FEndRotation
  else if SameText(Key, 'SleepTime') then
    Result := FSprite.FSleepTime
  else if SameText(Key, 'TurnTime') then
    Result := FSprite.FTurnTime
  else if SameText(Key, 'TurnDelta') then
    Result := FSprite.FTurnDelta
  else if SameText(Key, 'ScrollTime') then
    Result := FSprite.FScrollTime
  else if SameText(Key, 'ScrollDelta') then
    Result := FSprite.FScrollDelta
  else if SameText(Key, 'AlphaStartFactor') then
    Result := FSprite.FAlphaStartFactor
  else if SameText(Key, 'AlphaEndFactor') then
    Result := FSprite.FAlphaEndFactor
  else if SameText(Key, 'AlphaTime') then
    Result := FSprite.FAlphaTime
  else if SameText(Key, 'AlphaDelta') then
    Result := FSprite.FAlphaDelta
  else if SameText(Key, 'AlphaPower') then
    Result := FSprite.FAlphaPower
  else if SameText(Key, 'CurrTimeScale') then
    Result := FSprite.GetCurrTimeScale
  else if SameText(Key, 'CurrTimeRotation') then
    Result := FSprite.GetCurrTimeRotation
  else if SameText(Key, 'AnimFadeTime') then
    Result := FAnimFadeTime
  else
    Result := 0;
end;
{ @end $7FB710 }

{ @routine $7FBD24 TOSWBSpriteFX_GetStringProperty }
function TOSWBSpriteFX.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'LibMaterialName') then
    Result := FSprite.Material.LibMaterialName
  else if SameText(Key, 'OnEndTimeState') then
    Result := FOnEndTimeState
  else if SameText(Key, 'AnimNameOnly') then
    Result := FAnimNameOnly
  else
    Result := '';
end;
{ @end $7FBD24 }

{ @routine $7FBDE0 TOSWBSpriteFX_GetVectorProperty }
procedure TOSWBSpriteFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
var
  Current: TVector;
begin
  if SameText(Key, 'StartColor') then
  begin
    X := FSprite.FStartColor.Channels[0];
    Y := FSprite.FStartColor.Channels[1];
    Z := FSprite.FStartColor.Channels[2];
    W := FSprite.FStartColor.Channels[3];
  end
  else if SameText(Key, 'LifeColor') then
  begin
    X := FSprite.FLifeColor.Channels[0];
    Y := FSprite.FLifeColor.Channels[1];
    Z := FSprite.FLifeColor.Channels[2];
    W := FSprite.FLifeColor.Channels[3];
  end
  else if SameText(Key, 'EndColor') then
  begin
    X := FSprite.FEndColor.Channels[0];
    Y := FSprite.FEndColor.Channels[1];
    Z := FSprite.FEndColor.Channels[2];
    W := FSprite.FEndColor.Channels[3];
  end
  else if SameText(Key, 'CurrTimeColor') then
  begin
    Current := FSprite.GetCurrTimeColor;
    X := Current[0];
    Y := Current[1];
    Z := Current[2];
    W := Current[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $7FBDE0 }

{ @routine $7FBF5C TOSWBSpriteFX_GetAffineVectorProperty }
procedure TOSWBSpriteFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
var
  Current: TAffineVector;
begin
  if SameText(Key, 'Position') then
  begin
    X := FSprite.FPosition.FCoords[0];
    Y := FSprite.FPosition.FCoords[1];
    Z := FSprite.FPosition.FCoords[2];
  end
  else if SameText(Key, 'Scale') then
  begin
    X := FSprite.FScale.FCoords[0];
    Y := FSprite.FScale.FCoords[1];
    Z := FSprite.FScale.FCoords[2];
  end
  else if SameText(Key, 'Direction') then
  begin
    X := FSprite.FDirection.FCoords[0];
    Y := FSprite.FDirection.FCoords[1];
    Z := FSprite.FDirection.FCoords[2];
  end
  else if SameText(Key, 'Up') then
  begin
    X := FSprite.FUp.FCoords[0];
    Y := FSprite.FUp.FCoords[1];
    Z := FSprite.FUp.FCoords[2];
  end
  else if SameText(Key, 'StartPosition') then
  begin
    X := FSprite.FStartPosition[0];
    Y := FSprite.FStartPosition[1];
    Z := FSprite.FStartPosition[2];
  end
  else if SameText(Key, 'EndPosition') then
  begin
    X := FSprite.FEndPosition[0];
    Y := FSprite.FEndPosition[1];
    Z := FSprite.FEndPosition[2];
  end
  else if SameText(Key, 'TexScale') then
  begin
    X := FSprite.FTexScale[0];
    Y := FSprite.FTexScale[1];
    Z := FSprite.FTexScale[2];
  end
  else if SameText(Key, 'TexScroll') then
  begin
    X := FSprite.FTexScroll[0];
    Y := FSprite.FTexScroll[1];
    Z := FSprite.FTexScroll[2];
  end
  else if SameText(Key, 'TexOffset') then
  begin
    X := FSprite.FTexOffset[0];
    Y := FSprite.FTexOffset[1];
    Z := FSprite.FTexOffset[2];
  end
  else if SameText(Key, 'CurrTimePosition') then
  begin
    Current := FSprite.GetCurrTimePosition;
    X := Current[0];
    Y := Current[1];
    Z := Current[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $7FBF5C }

{ @routine $7FC26C TOSWBSpriteFX_LoadFromStruct }
function TOSWBSpriteFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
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
        (Item.PFXType = pfxSprite) then
        SetManager(TOSWSpriteFXManager(Item.FManager));
    end;
    FSprite.SetWidth(Node.ReadAsSingle('Width', FSprite.FWidth));
    FSprite.SetHeight(Node.ReadAsSingle('Height', FSprite.FHeight));
    FSprite.SetRotation(Node.ReadAsSingle('Rotation', FSprite.FRotation));
    FSprite.SetAlphaChannel(Node.ReadAsSingle('AlphaChannel', FSprite.FAlphaChannel));
    FSprite.SetNoZWrite(Node.ReadAsBoolean('NoZWrite', FSprite.FNoZWrite));
    FSprite.SetNoZTest(Node.ReadAsBoolean('NoZTest', FSprite.FNoZTest));
    FSprite.SetMirrorU(Node.ReadAsBoolean('MirrorU', FSprite.FMirrorU));
    FSprite.SetMirrorV(Node.ReadAsBoolean('MirrorV', FSprite.FMirrorV));
    FSprite.FStartColor.Channels := Node.ReadAsVector('StartColor', FSprite.FStartColor.Channels, 4);
    FSprite.FLifeColor.Channels := Node.ReadAsVector('LifeColor', FSprite.FLifeColor.Channels, 4);
    FSprite.FEndColor.Channels := Node.ReadAsVector('EndColor', FSprite.FEndColor.Channels, 4);
    FSprite.FUseLifeColor := Node.ReadAsBoolean('UseLifeColor', FSprite.FUseLifeColor);
    FSprite.Material.SetLibMaterialName(Node.ReadAsString('LibMaterialName', FSprite.Material.LibMaterialName));
    FSprite.FStartTime := Node.ReadAsSingle('StartTime', FSprite.FStartTime);
    FSprite.FStartPower := Node.ReadAsSingle('StartPower', FSprite.FStartPower);
    FSprite.FLifeTime := Node.ReadAsSingle('LifeTime', FSprite.FLifeTime);
    FSprite.FEndTime := Node.ReadAsSingle('EndTime', FSprite.FEndTime);
    FSprite.FEndPower := Node.ReadAsSingle('EndPower', FSprite.FEndPower);
    FSprite.FBirthTime := Node.ReadAsSingle('BirthTime', FSprite.FBirthTime);
    FSprite.FCurrTime := Node.ReadAsSingle('CurrTime', FSprite.FCurrTime);
    FOnEndTimeState := Node.ReadAsString('OnEndTimeState', FOnEndTimeState);
    FOnEndTimeFree := Node.ReadAsBoolean('OnEndTimeFree', FOnEndTimeFree);
    FOnEndTimeHide := Node.ReadAsBoolean('OnEndTimeHide', FOnEndTimeHide);
    FOnEndTimeDisable := Node.ReadAsBoolean('OnEndTimeDisable', FOnEndTimeDisable);
    FOnEndTimeFreeOwner := Node.ReadAsBoolean('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
    FUnscale := Node.ReadAsBoolean('Unscale', FUnscale);
    FUnrotate := Node.ReadAsBoolean('Unrotate', FUnrotate);
    FUnposition := Node.ReadAsBoolean('Unposition', FUnposition);
    FUseTLF := Node.ReadAsBoolean('UseTLF', FUseTLF);
    FUseAnim := Node.ReadAsBoolean('UseAnim', FUseAnim);
    FAnimIgnoreBlend := Node.ReadAsBoolean('AnimIgnoreBlend', FAnimIgnoreBlend);
    FAnimNameOnly := Node.ReadAsString('AnimNameOnly', FAnimNameOnly);
    FAnimIndOnly := Node.ReadAsInteger('AnimIndOnly', FAnimIndOnly);
    FAnimStartFrame := Node.ReadAsInteger('AnimStartFrame', FAnimStartFrame);
    FAnimEndFrame := Node.ReadAsInteger('AnimEndFrame', FAnimEndFrame);
    FAnimFadeTime := Node.ReadAsSingle('AnimFadeTime', FAnimFadeTime);
    FSprite.FTimeLoop := Node.ReadAsBoolean('TimeLoop', FSprite.FTimeLoop);
    FSprite.FTimeLoopBackward := Node.ReadAsBoolean('TimeLoopBackward', FSprite.FTimeLoopBackward);
    FSprite.FTimeBounceBackward := Node.ReadAsBoolean('TimeBounceBackward', FSprite.FTimeBounceBackward);
    FSprite.FPosition.SetAsAffineVector(Node.ReadAsAffineVector('Position', FSprite.FPosition.GetAsAffineVector, 3));
    FSprite.FScale.SetAsAffineVector(Node.ReadAsAffineVector('Scale', FSprite.FScale.GetAsAffineVector, 3));
    FSprite.FDirection.SetAsAffineVector(Node.ReadAsAffineVector('Direction', FSprite.FDirection.GetAsAffineVector, 3));
    FSprite.FUp.SetAsAffineVector(Node.ReadAsAffineVector('Up', FSprite.FUp.GetAsAffineVector, 3));
    FSprite.SetVisible(Node.ReadAsBoolean('Visible', FSprite.FVisible));
    FSprite.FTurn := Node.ReadAsSingle('Turn', FSprite.FTurn);
    FSprite.FLerpScale := Node.ReadAsBoolean('LerpScale', FSprite.FLerpScale);
    FSprite.FLerpRotation := Node.ReadAsBoolean('LerpRotation', FSprite.FLerpRotation);
    FSprite.FStartScale := Node.ReadAsSingle('StartScale', FSprite.FStartScale);
    FSprite.FStartRotation := Node.ReadAsSingle('StartRotation', FSprite.FStartRotation);
    FSprite.FEndScale := Node.ReadAsSingle('EndScale', FSprite.FEndScale);
    FSprite.FEndRotation := Node.ReadAsSingle('EndRotation', FSprite.FEndRotation);
    FSprite.FSleepTime := Node.ReadAsSingle('SleepTime', FSprite.FSleepTime);
    FSprite.FStartPosition := Node.ReadAsAffineVector('StartPosition', FSprite.FStartPosition, 3);
    FSprite.FEndPosition := Node.ReadAsAffineVector('EndPosition', FSprite.FEndPosition, 3);
    FSprite.FLerpPosition := Node.ReadAsBoolean('LerpPosition', FSprite.FLerpPosition);
    FSprite.FLerpAround := Node.ReadAsBoolean('LerpAround', FSprite.FLerpAround);
    FSprite.FTexScale := Node.ReadAsAffineVector('TexScale', FSprite.FTexScale, 3);
    FSprite.FTexScroll := Node.ReadAsAffineVector('TexScroll', FSprite.FTexScroll, 3);
    FSprite.FTexOffset := Node.ReadAsAffineVector('TexOffset', FSprite.FTexOffset, 3);
    FSprite.FTurnTime := Node.ReadAsSingle('TurnTime', FSprite.FTurnTime);
    FSprite.FTurnDelta := Node.ReadAsSingle('TurnDelta', FSprite.FTurnDelta);
    FSprite.FScrollTime := Node.ReadAsSingle('ScrollTime', FSprite.FScrollTime);
    FSprite.FScrollDelta := Node.ReadAsSingle('ScrollDelta', FSprite.FScrollDelta);
    FSprite.FAlphaStartFactor := Node.ReadAsSingle('AlphaStartFactor', FSprite.FAlphaStartFactor);
    FSprite.FAlphaEndFactor := Node.ReadAsSingle('AlphaEndFactor', FSprite.FAlphaEndFactor);
    FSprite.FAlphaTime := Node.ReadAsSingle('AlphaTime', FSprite.FAlphaTime);
    FSprite.FAlphaDelta := Node.ReadAsSingle('AlphaDelta', FSprite.FAlphaDelta);
    FSprite.FAlphaPower := Node.ReadAsSingle('AlphaPower', FSprite.FAlphaPower);
    FSprite.FAlphaReset := Node.ReadAsBoolean('AlphaReset', FSprite.FAlphaReset);
    FSprite.FAlphaDisabled := Node.ReadAsBoolean('AlphaDisabled', FSprite.FAlphaDisabled);
    FSprite.FAlphaInvisible := Node.ReadAsBoolean('AlphaInvisible', FSprite.FAlphaInvisible);
    FSprite.FEnabled := Node.ReadAsBoolean('Enabled', FSprite.FEnabled);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $7FC26C }

{ @routine $7FD258 TOSWBSpriteFX_SaveToStruct }
function TOSWBSpriteFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    Node.WriteAsSingle('Width', FSprite.FWidth);
    Node.WriteAsSingle('Height', FSprite.FHeight);
    Node.WriteAsSingle('Rotation', FSprite.FRotation);
    Node.WriteAsSingle('AlphaChannel', FSprite.FAlphaChannel);
    Node.WriteAsBoolean('NoZWrite', FSprite.FNoZWrite);
    Node.WriteAsBoolean('NoZTest', FSprite.FNoZTest);
    Node.WriteAsBoolean('MirrorU', FSprite.FMirrorU);
    Node.WriteAsBoolean('MirrorV', FSprite.FMirrorV);
    Node.WriteAsVector('StartColor', FSprite.FStartColor.Channels, 4);
    Node.WriteAsVector('LifeColor', FSprite.FLifeColor.Channels, 4);
    Node.WriteAsVector('EndColor', FSprite.FEndColor.Channels, 4);
    Node.WriteAsBoolean('UseLifeColor', FSprite.FUseLifeColor);
    Node.WriteAsString('LibMaterialName', FSprite.Material.LibMaterialName);
    Node.WriteAsSingle('StartTime', FSprite.FStartTime);
    Node.WriteAsSingle('StartPower', FSprite.FStartPower);
    Node.WriteAsSingle('LifeTime', FSprite.FLifeTime);
    Node.WriteAsSingle('EndTime', FSprite.FEndTime);
    Node.WriteAsSingle('EndPower', FSprite.FEndPower);
    Node.WriteAsSingle('BirthTime', FSprite.FBirthTime);
    Node.WriteAsSingle('CurrTime', FSprite.FCurrTime);
    Node.WriteAsString('OnEndTimeState', FOnEndTimeState);
    Node.WriteAsBoolean('OnEndTimeFree', FOnEndTimeFree);
    Node.WriteAsBoolean('OnEndTimeHide', FOnEndTimeHide);
    Node.WriteAsBoolean('OnEndTimeDisable', FOnEndTimeDisable);
    Node.WriteAsBoolean('OnEndTimeFreeOwner', FOnEndTimeFreeOwner);
    Node.WriteAsBoolean('Unscale', FUnscale);
    Node.WriteAsBoolean('Unrotate', FUnrotate);
    Node.WriteAsBoolean('Unposition', FUnposition);
    Node.WriteAsBoolean('UseTLF', FUseTLF);
    Node.WriteAsBoolean('UseAnim', FUseAnim);
    Node.WriteAsBoolean('AnimIgnoreBlend', FAnimIgnoreBlend);
    Node.WriteAsString('AnimNameOnly', FAnimNameOnly);
    Node.WriteAsInteger('AnimIndOnly', FAnimIndOnly);
    Node.WriteAsInteger('AnimStartFrame', FAnimStartFrame);
    Node.WriteAsInteger('AnimEndFrame', FAnimEndFrame);
    Node.WriteAsSingle('AnimFadeTime', FAnimFadeTime);
    Node.WriteAsBoolean('TimeLoop', FSprite.FTimeLoop);
    Node.WriteAsBoolean('TimeLoopBackward', FSprite.FTimeLoopBackward);
    Node.WriteAsBoolean('TimeBounceBackward', FSprite.FTimeBounceBackward);
    Node.WriteAsAffineVector('Position', FSprite.FPosition.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Scale', FSprite.FScale.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Direction', FSprite.FDirection.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Up', FSprite.FUp.GetAsAffineVector, 3);
    Node.WriteAsBoolean('Visible', FSprite.FVisible);
    Node.WriteAsSingle('Turn', FSprite.FTurn);
    Node.WriteAsBoolean('LerpScale', FSprite.FLerpScale);
    Node.WriteAsBoolean('LerpRotation', FSprite.FLerpRotation);
    Node.WriteAsSingle('StartScale', FSprite.FStartScale);
    Node.WriteAsSingle('StartRotation', FSprite.FStartRotation);
    Node.WriteAsSingle('EndScale', FSprite.FEndScale);
    Node.WriteAsSingle('EndRotation', FSprite.FEndRotation);
    Node.WriteAsSingle('SleepTime', FSprite.FSleepTime);
    Node.WriteAsAffineVector('StartPosition', FSprite.FStartPosition, 3);
    Node.WriteAsAffineVector('EndPosition', FSprite.FEndPosition, 3);
    Node.WriteAsBoolean('LerpPosition', FSprite.FLerpPosition);
    Node.WriteAsBoolean('LerpAround', FSprite.FLerpAround);
    Node.WriteAsAffineVector('TexScale', FSprite.FTexScale, 3);
    Node.WriteAsAffineVector('TexScroll', FSprite.FTexScroll, 3);
    Node.WriteAsAffineVector('TexOffset', FSprite.FTexOffset, 3);
    Node.WriteAsSingle('TurnTime', FSprite.FTurnTime);
    Node.WriteAsSingle('TurnDelta', FSprite.FTurnDelta);
    Node.WriteAsSingle('ScrollTime', FSprite.FScrollTime);
    Node.WriteAsSingle('ScrollDelta', FSprite.FScrollDelta);
    Node.WriteAsSingle('AlphaStartFactor', FSprite.FAlphaStartFactor);
    Node.WriteAsSingle('AlphaEndFactor', FSprite.FAlphaEndFactor);
    Node.WriteAsSingle('AlphaTime', FSprite.FAlphaTime);
    Node.WriteAsSingle('AlphaDelta', FSprite.FAlphaDelta);
    Node.WriteAsSingle('AlphaPower', FSprite.FAlphaPower);
    Node.WriteAsBoolean('AlphaReset', FSprite.FAlphaReset);
    Node.WriteAsBoolean('AlphaDisabled', FSprite.FAlphaDisabled);
    Node.WriteAsBoolean('AlphaInvisible', FSprite.FAlphaInvisible);
    Node.WriteAsBoolean('Enabled', FSprite.FEnabled);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $7FD258 }

{ @routine $7FDF14 TOSWBSpriteFX_Render }
procedure TOSWBSpriteFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if FSprite.FVisible and OwnerHierarchicalVisibility then
  begin
    FSprite.FAlphaFactor := ClampValue(GetOwnerAlphaBlend, 0, 1);
    FSprite.DoRender(RCI, True, False);
    FSprite.FAlphaFactor := 1;
  end;
end;
{ @end $7FDF14 }

{ @routine $7FDF74 TOSWBSpriteFX_PostRender }
procedure TOSWBSpriteFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $7FDF74 }

{ @routine $7FDF98 TOSWSpriteFXRenderer_RegisterManager }
procedure TOSWSpriteFXRenderer.RegisterManager(Manager: TOSWSpriteFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $7FDF98 }

{ @routine $7FDFC0 TOSWSpriteFXRenderer_UnRegisterManager }
procedure TOSWSpriteFXRenderer.UnRegisterManager(Manager: TOSWSpriteFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $7FDFC0 }

{ @routine $7FDFCC TOSWSpriteFXRenderer_UnRegisterAll }
procedure TOSWSpriteFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWSpriteFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $7FDFCC }

{ @routine $7FDFF8 TOSWSpriteFXRenderer_Create }
constructor TOSWSpriteFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $7FDFF8 }

{ @routine $7FE050 TOSWSpriteFXRenderer_Destroy }
destructor TOSWSpriteFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $7FE050 }

{ @routine $7FE088 TOSWSpriteFXRenderer_BuildList }
procedure TOSWSpriteFXRenderer.BuildList(var RCI: TRenderContextInfo);
const
  GL_MODELVIEW = $1700;
var
  ManagerIndex, EffectIndex: Integer;
  Manager: TOSWSpriteFXManager;
  Effect: TOSWBSpriteFX;
  Transform: TMatrix;
begin
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  for ManagerIndex := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWSpriteFXManager(FManagers.List^[ManagerIndex]);
    case Manager.FSorting of
      ssBackward:
        for EffectIndex := Manager.FEffects.Count - 1 downto 0 do
        begin
          Effect := TOSWBSpriteFX(Manager.FEffects[EffectIndex]);
          glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
          if Effect.FUnscale or Effect.FUnrotate or Effect.FUnposition then
          begin
            if Effect.FUnrotate or Effect.FUnposition then
              Transform := Effect.OwnerBaseSceneObject.BuildAbsoluteMatrix(
                Effect.FUnscale, Effect.FUnrotate, Effect.FUnposition)
            else
              Transform := Effect.OwnerBaseSceneObject.UnscaleAbsoluteMatrix;
            glMultMatrixf(@Transform);
          end
          else
            glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
          if Effect.FUseTLF and (Effect.OwnerBaseSceneObject is TXGameObject) then
            if TXGameObject(Effect.OwnerBaseSceneObject).GetTransformationFrameMatrix(Transform) then
              glMultMatrixf(@Transform);
          glMultMatrixf(Effect.FSprite.MatrixAsAddress);
          Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
        end;
      ssForward:
        for EffectIndex := 0 to Manager.FEffects.Count - 1 do
        begin
          Effect := TOSWBSpriteFX(Manager.FEffects[EffectIndex]);
          glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
          if Effect.FUnscale or Effect.FUnrotate or Effect.FUnposition then
          begin
            if Effect.FUnrotate or Effect.FUnposition then
              Transform := Effect.OwnerBaseSceneObject.BuildAbsoluteMatrix(
                Effect.FUnscale, Effect.FUnrotate, Effect.FUnposition)
            else
              Transform := Effect.OwnerBaseSceneObject.UnscaleAbsoluteMatrix;
            glMultMatrixf(@Transform);
          end
          else
            glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
          if Effect.FUseTLF and (Effect.OwnerBaseSceneObject is TXGameObject) then
            if TXGameObject(Effect.OwnerBaseSceneObject).GetTransformationFrameMatrix(Transform) then
              glMultMatrixf(@Transform);
          glMultMatrixf(Effect.FSprite.MatrixAsAddress);
          Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
        end;
    end;
  end;
  glPopMatrix;
end;
{ @end $7FE088 }

{ @routine $7FE304 FindOrCreateSpriteEffectInCollection }
function GetOrCreateSpriteFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBSpriteFX; // @identity FindOrCreateSpriteEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBSpriteFX);
    if Index >= 0 then
      Result := TOSWBSpriteFX(Effects.GetEffect(Index))
    else
      Result := TOSWBSpriteFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBSpriteFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBSpriteFX
    else
    begin
      Result := TOSWBSpriteFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $7FE304 }

{ @routine $7FE390 GetOrCreateSpriteFX }
function GetOrCreateSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
begin
  Result := GetOrCreateSpriteFX(Owner.Effects, Name);
end;
{ @end $7FE390 }

{ @routine $7FE3A8 GetSpriteFX }
function GetSpriteFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBSpriteFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBSpriteFX);
    if Index >= 0 then
      Result := TOSWBSpriteFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBSpriteFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBSpriteFX
    else
      Result := nil;
  end;
end;
{ @end $7FE3A8 }

// @unit-initialization $7FE46C
initialization
  RegisterOSWCollectionItemClass(TOSWBSpriteFX);
// @unit-finalization $7FE41C
finalization
  UnregisterOSWCollectionItemClass(TOSWBSpriteFX);
end.

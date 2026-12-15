unit OSWAtmosphere;

interface

uses OSWPersistentClasses, Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWCadencer, OSWTexture, OSWGeometry, OSWState, SysUtils;

type
  EOSWAtmosphereException = class(Exception) // @size $0C
  end;

  TOSWAtmosphereFXManager = class;
  TOSWAtmosphereFXRenderer = class;
  TOSWBAtmosphereFX = class;


  TOSWAtmosphereBlendingMode = (abmOneMinusDstColor, abmOneMinusSrcAlpha); // @size $01

  TOSWCustomAtmosphere = class(TOSWBaseSceneObject) // @size $D8
  public
    FCosCache { @offset $A0 }, FSinCache { @offset $A4 }: array of Single;
    FVertices: PVectorArray; // @offset $A8
    FColors: PVectorArray; // @offset $AC
    FSlices: Integer; // @offset $B0
    FBlendingMode: TOSWAtmosphereBlendingMode; // @offset $B4
    FPlanetRadius: Single; // @offset $B8
    FAtmosphereRadius: Single; // @offset $BC
    FOpacity: Single; // @offset $C0
    FLowAtmColor: TOSWColor; // @offset $C4
    FHighAtmColor: TOSWColor; // @offset $C8
    FSun: TOSWBaseSceneObject; // @offset $CC
    FPlanet: TOSWBaseSceneObject; // @offset $D0
    FAlphaFactor: Single; // @offset $D4
    constructor Create(AOwner: TComponent); override; // @addr $7FEECC @slot $2C
    destructor Destroy; override; // @addr $7FEFCC
    procedure Assign(Source: TPersistent); override; // @addr $7FF8E4 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $7FF9A8 @slot $10
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $7FF990 @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $7FF2E0 @slot $98
    procedure SetSun(Value: TOSWBaseSceneObject); // @addr $7FF930
    procedure SetOwn(Value: TOSWBaseSceneObject); // @addr $7FF960
    procedure SetSlices(Value: Integer); // @addr $7FFB50
    procedure AssignData(Source: TPersistent); // @addr $7FF838
    procedure EnableGLBlendingMode(States: TOSWStateCache); // @addr $7FFA68
    function StoreAtmosphereRadius: Boolean; // @addr $7FFA9C
    function StoreOpacity: Boolean; // @addr $7FFAD8
    function StorePlanetRadius: Boolean; // @addr $7FFB14
    function StoreHighAtmColor: Boolean; // @addr $7FFC54
    function StoreLowAtmColor: Boolean; // @addr $7FFC88
    procedure SetLowAtmColor(Value: TOSWColor); // @addr $7FFC48
    procedure SetHighAtmColor(Value: TOSWColor); // @addr $7FFC3C
    procedure SetOptimalAtmosphere(Value: Single); // @addr $7FEE5C
    procedure SetOptimalAtmosphere2(Value: Single); // @addr $7FEE94
    procedure ToggleBlendingMode; // @addr $7FF81C
    procedure SetAtmosphereRadius(Value: Single); // @addr $7FF9E8
    procedure SetPlanetRadius(Value: Single); // @addr $7FFA28
  end;

  TOSWAtmosphere = class(TOSWCustomAtmosphere) // @size $D8
  published
    property Sun: TOSWBaseSceneObject read FSun write SetSun;
    property Own: TOSWBaseSceneObject read FPlanet write SetOwn;
    property Slices: Integer read FSlices write SetSlices default 60;
    property Opacity: Single read FOpacity write FOpacity stored StoreOpacity;
    property AtmosphereRadius: Single read FAtmosphereRadius write SetAtmosphereRadius stored StoreAtmosphereRadius;
    property PlanetRadius: Single read FPlanetRadius write SetPlanetRadius stored StorePlanetRadius;
    property LowAtmColor: TOSWColor read FLowAtmColor write SetLowAtmColor stored StoreLowAtmColor;
    property HighAtmColor: TOSWColor read FHighAtmColor write SetHighAtmColor stored StoreHighAtmColor;
    property BlendingMode: TOSWAtmosphereBlendingMode read FBlendingMode write FBlendingMode default abmOneMinusSrcAlpha;
    property Position;
    property ObjectsSorting;
    property ShowAxes;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
  end;

  TOSWAtmosphereFXManager = class(TOSWCadenceAbleComponent) // @size $40
  public
    FEffects: TList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FRenderer: TOSWAtmosphereFXRenderer; // @offset $38
    LibManagerName: AnsiString; // @offset $3C
    destructor Destroy; override; // @addr $7FFE28
    procedure UnRegisterAllClients; // @addr $7FFD2C
    procedure UnRegisterClient(Effect: TOSWBAtmosphereFX); // @addr $7FFD18
    procedure RegisterClient(Effect: TOSWBAtmosphereFX); // @addr $7FFCF0
    procedure SetRenderer(Value: TOSWAtmosphereFXRenderer); // @addr $7FFCC4
    procedure SetCadencer(Value: TOSWCadencer); // @addr $7FFD60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $7FFEBC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $7FFEC8
    procedure Assign(Source: TPersistent); override; // @addr $7FFE78 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $7FFD8C @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $7FFDC8 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7FFEB8 @slot $30
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWAtmosphereFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
  end;

  TOSWBAtmosphereFX = class(TOSWObjectPostEffect) // @size $1C
  public
    FManager: TOSWAtmosphereFXManager; // @offset $10
    FAtmosphere: TOSWAtmosphere; // @offset $14
    FUnscale: Boolean; // @offset $18
    FUnrotate: Boolean; // @offset $19
    FUnposition: Boolean; // @offset $1A
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $8003E8 @slot $34
    destructor Destroy; override; // @addr $80033C
    procedure AssignData(Source: TPersistent); // @addr $800374
    procedure SetManager(Value: TOSWAtmosphereFXManager); // @addr $800278
    procedure Assign(Source: TPersistent); override; // @addr $8003B0 @slot $08
    procedure WriteToFiler(Writer: TWriter); override; // @addr $7FFED4 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $800070 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $8002A0 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $800404 @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $800430 @slot $24
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $80045C @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $80050C @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $80057C @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $800698 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $800764 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $8007F8 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $800840 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $8008EC @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $80094C @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $800A00 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $800A58 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $800B2C @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $800B94 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $801100 @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $80150C @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $80156C @slot $90
  end;

  TOSWAtmosphereFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    FManagers: TPersistentObjectList; // @offset $A0
    destructor Destroy; override; // @addr $801648
    procedure UnRegisterAll; // @addr $8015C4
    procedure UnRegisterManager(Manager: TOSWAtmosphereFXManager); // @addr $8015B8
    procedure RegisterManager(Manager: TOSWAtmosphereFXManager); // @addr $801590
    constructor Create(AOwner: TComponent); override; // @addr $8015F0 @slot $2C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $801680 @slot $90
  end;

function GetOrCreateAtmosphereFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX; overload; // @addr $801834

function GetAtmosphereFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX; // @addr $80184C

const
  cTOSWAtmosphereBlendingMode: array[TOSWAtmosphereBlendingMode] of AnsiString = ('abmOneMinusDstColor', 'abmOneMinusSrcAlpha'); // @addr $8FA624

function GetOrCreateAtmosphereFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAtmosphereFX; overload; // @addr $8017A8 @identity GetOrCreateAtmosphereEffectInCollection

implementation
// @unit-finalization $8018C0

uses XGameObject, XParticleFX, XProject, OSWOpenGL{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

const
  InverseSampleCounts: array[2..20] of Single = (1 / 2, 1 / 3, 1 / 4, 1 / 5, 1 / 6,
    1 / 7, 1 / 8, 1 / 9, 1 / 10, 1 / 11, 1 / 12, 1 / 13, 1 / 14, 1 / 15, 1 / 16,
    1 / 17, 1 / 18, 1 / 19, 1 / 20); // @addr $8FA62C

{ @routine $7FEE5C TOSWCustomAtmosphere_SetOptimalAtmosphere }
procedure TOSWCustomAtmosphere.SetOptimalAtmosphere(Value: Single);
begin
  FAtmosphereRadius := Value + 0.25;
  FPlanetRadius := Value - 0.07;
end;
{ @end $7FEE5C }

{ @routine $7FEE94 TOSWCustomAtmosphere_SetOptimalAtmosphere2 }
procedure TOSWCustomAtmosphere.SetOptimalAtmosphere2(Value: Single);
begin
  FAtmosphereRadius := Value / 15 + Value;
  FPlanetRadius := Value - Value / 50;
end;
{ @end $7FEE94 }

{ @routine $7FEECC TOSWCustomAtmosphere_Create }
constructor TOSWCustomAtmosphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLowAtmColor := TOSWColor.Create(Self);
  FHighAtmColor := TOSWColor.Create(Self);
  FOpacity := 2.1;
  SetSlices(60);
  FAtmosphereRadius := 3.55;
  FPlanetRadius := 3.395;
  FLowAtmColor.SetColorVector(VectorMake(1, 1, 1, 1));
  FHighAtmColor.SetColorVector(VectorMake(0, 0, 1, 1));
  FBlendingMode := abmOneMinusSrcAlpha;
  FSun := nil;
  FPlanet := nil;
  FAlphaFactor := 1;
end;
{ @end $7FEECC }

{ @routine $7FEFCC TOSWCustomAtmosphere_Destroy }
destructor TOSWCustomAtmosphere.Destroy;
begin
  FLowAtmColor.Free;
  FHighAtmColor.Free;
  FreeMem(FVertices);
  FreeMem(FColors);
  inherited Destroy;
end;
{ @end $7FEFCC }

{ @routine $7FF2E0 TOSWCustomAtmosphere_DoRender }
procedure TOSWCustomAtmosphere.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Radius, InvAtmosphereHeight: Single;
  SunPosition, EyePosition, LightingVector: TVector;
  DiskNormal, DiskRight, DiskUp: TVector;
  I, J, ThisRing, PreviousRing: Integer;
  SavedDepthWrite: ByteBool;
  SavedLighting, SavedBlend: Boolean;

  // @nested $7FF020 AtmosphereColor
  function AtmosphereColor(const RayStart, RayEnd: TVector): TVector; // @addr $7FF020 @ida "void __usercall $name(const TVector *RayStart@<eax>, const TVector *RayEnd@<edx>, TVector *Result@<ecx>, void *ParentFrame@<^0>);"
  var
    I, Count: Integer;
    Point, Normal, AltitudeColor: TVector;
    Altitude, RayLength, Contribution, Decay, Intensity, InvCount: Single;
  begin
    Result := clrTransparent;
    RayLength := VectorDistance(RayStart, RayEnd);
    Count := OSWGeometry.Round(3 * RayLength * InvAtmosphereHeight) + 2;
    if Count > 10 then
      Count := 10;
    InvCount := InverseSampleCounts[Count];
    Contribution := RayLength * InvCount * FOpacity;
    Decay := 1 - Contribution * 0.5;
    Contribution := Contribution * (1 / 1.1);
    for I := Count - 1 downto 0 do
    begin
      VectorLerp(RayStart, RayEnd, I * InvCount, Point);
      Normal := VectorNormalize(Point);
      Intensity := VectorDotProduct(Normal, LightingVector) + 0.1;
      if PInteger(@Intensity)^ > 0 then
      begin
        Intensity := Intensity * Contribution;
        Altitude := (VectorLength(Point) - FPlanetRadius) * InvAtmosphereHeight;
        VectorLerp(FLowAtmColor.Channels, FHighAtmColor.Channels, Altitude, AltitudeColor);
        Result[0] := Result[0] * Decay + AltitudeColor[0] * Intensity;
        Result[1] := Result[1] * Decay + AltitudeColor[1] * Intensity;
        Result[2] := Result[2] * Decay + AltitudeColor[2] * Intensity;
      end
      else
      begin
        Result[0] := Result[0] * Decay;
        Result[1] := Result[1] * Decay;
        Result[2] := Result[2] * Decay;
      end;
    end;
    Result[3] := Count * Contribution * FOpacity * 0.1 * FAlphaFactor;
  end;

  // @nested $7FF218 ComputeColor
  function ComputeColor(var Destination: TVector; MayHitGround: Boolean): TVector; // @addr $7FF218 @ida "void __usercall $name(TVector *Destination@<eax>, bool MayHitGround@<dl>, TVector *Result@<ecx>, void *ParentFrame@<^0>);"
  var
    AtmosphereEntry, AtmosphereExit, GroundEntry, GroundExit, Ray: TVector;
  begin
    Ray := VectorNormalize(VectorSubtract(Destination, EyePosition));
    if RayCastSphereIntersect(EyePosition, Ray, NullHmgPoint, FAtmosphereRadius, AtmosphereEntry, AtmosphereExit) > 1 then
    begin
      if MayHitGround and (RayCastSphereIntersect(EyePosition, Ray, NullHmgPoint, FPlanetRadius, GroundEntry, GroundExit) > 0) then
        Result := AtmosphereColor(AtmosphereEntry, GroundEntry)
      else
        Result := AtmosphereColor(AtmosphereEntry, AtmosphereExit);
      Destination := AtmosphereEntry;
    end
    else
      Result := clrTransparent;
  end;

begin
  if (FSun <> nil) and (FAtmosphereRadius > FPlanetRadius) then
  begin
    if (FParent = nil) and (FPlanet <> nil) then
    begin
      SunPosition := VectorSubtract(FSun.GetAbsolutePosition, FPlanet.GetAbsolutePosition);
      EyePosition := VectorSubtract(RCI.CameraPosition, FPlanet.GetAbsolutePosition);
    end
    else
    begin
      SunPosition := VectorSubtract(FSun.GetAbsolutePosition, GetAbsolutePosition);
      EyePosition := VectorSubtract(RCI.CameraPosition, GetAbsolutePosition);
    end;
    DiskNormal := VectorNegate(EyePosition);
    NormalizeVector(DiskNormal);
    DiskRight := VectorCrossProduct(RCI.CameraUp, DiskNormal);
    NormalizeVector(DiskRight);
    DiskUp := VectorCrossProduct(DiskNormal, DiskRight);
    NormalizeVector(DiskUp);
    InvAtmosphereHeight := 1 / (FAtmosphereRadius - FPlanetRadius);
    LightingVector := VectorNormalize(SunPosition);

    SavedDepthWrite := RCI.States.DepthWriteMask;
    SavedLighting := stLighting in RCI.States.EnabledStates;
    SavedBlend := stBlend in RCI.States.EnabledStates;
    RCI.States.SetDepthWriteMask(False);
    RCI.States.UnSetGLState(stLighting);
    RCI.States.SetGLState(stBlend);
    EnableGLBlendingMode(RCI.States);

    for I := 0 to 13 do
    begin
      if I < 5 then
        Radius := FPlanetRadius * Sqrt(I * (1 / 5))
      else
        Radius := FPlanetRadius + (I - 5.1) * (FAtmosphereRadius - FPlanetRadius) * (1 / 6.9);
      Radius := SphereVisibleRadius(VectorLength(EyePosition), Radius);
      ThisRing := (I and 1) * (FSlices + 1);
      PreviousRing := FSlices + 1 - ThisRing;

      for J := 0 to FSlices do
      begin
        VectorCombine(DiskRight, DiskUp, FCosCache[J] * Radius, FSinCache[J] * Radius,
          FVertices^[ThisRing + J]);
        if I < 13 then
          FColors^[ThisRing + J] := ComputeColor(FVertices^[ThisRing + J], I <= 7);
        if I = 0 then
          Break;
      end;

      if I > 1 then
      begin
        if I = 13 then
        begin
          glBegin(8);
          for J := FSlices downto 0 do
          begin
            glColor4fv(@FColors^[PreviousRing + J]);
            glVertex3fv(@FVertices^[PreviousRing + J]);
            glColor4fv(@clrTransparent);
            glVertex3fv(@FVertices^[ThisRing + J]);
          end;
          glEnd;
        end
        else
        begin
          glBegin(8);
          for J := FSlices downto 0 do
          begin
            glColor4fv(@FColors^[PreviousRing + J]);
            glVertex3fv(@FVertices^[PreviousRing + J]);
            glColor4fv(@FColors^[ThisRing + J]);
            glVertex3fv(@FVertices^[ThisRing + J]);
          end;
          glEnd;
        end;
      end
      else if I = 1 then
      begin
        glBegin(6);
        glColor4fv(@FColors^[PreviousRing]);
        glVertex3fv(@FVertices^[PreviousRing]);
        for J := ThisRing + FSlices downto ThisRing do
        begin
          glColor4fv(@FColors^[J]);
          glVertex3fv(@FVertices^[J]);
        end;
        glEnd;
      end;
    end;
    if not SavedBlend then
      RCI.States.UnSetGLState(stBlend);
    if SavedLighting then
      RCI.States.SetGLState(stLighting);
    RCI.States.SetDepthWriteMask(SavedDepthWrite);
  end;
  inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $7FF2E0 }

{ @routine $7FF81C TOSWCustomAtmosphere_ToggleBlendingMode }
procedure TOSWCustomAtmosphere.ToggleBlendingMode;
begin
  if FBlendingMode = abmOneMinusSrcAlpha then
    FBlendingMode := abmOneMinusDstColor
  else
    FBlendingMode := abmOneMinusSrcAlpha;
end;
{ @end $7FF81C }

{ @routine $7FF838 TOSWCustomAtmosphere_AssignData }
procedure TOSWCustomAtmosphere.AssignData(Source: TPersistent);
begin
  if Source is TOSWCustomAtmosphere then
    with TOSWCustomAtmosphere(Source) do
    begin
      Self.SetSlices(FSlices);
      Self.FOpacity := FOpacity;
      Self.FAtmosphereRadius := FAtmosphereRadius;
      Self.FPlanetRadius := FPlanetRadius;
      Self.FLowAtmColor.SetColorVector(FLowAtmColor.Channels);
      Self.FHighAtmColor.SetColorVector(FHighAtmColor.Channels);
      Self.FBlendingMode := FBlendingMode;
      Self.SetMatrix(GetMatrix);
      Self.SetVisible(FVisible);
    end;
end;
{ @end $7FF838 }

{ @routine $7FF8E4 TOSWCustomAtmosphere_Assign }
procedure TOSWCustomAtmosphere.Assign(Source: TPersistent);
begin
  if Source is TOSWCustomAtmosphere then
  begin
    AssignData(Source);
    SetSun(TOSWCustomAtmosphere(Source).FSun);
    SetOwn(TOSWCustomAtmosphere(Source).FPlanet);
  end;
  inherited Assign(Source);
end;
{ @end $7FF8E4 }

{ @routine $7FF930 TOSWCustomAtmosphere_SetSun }
procedure TOSWCustomAtmosphere.SetSun(Value: TOSWBaseSceneObject);
begin
  if Assigned(FSun) then
    FSun.RemoveFreeNotification(Self);
  FSun := Value;
  if Assigned(FSun) then
    FSun.FreeNotification(Self);
end;
{ @end $7FF930 }

{ @routine $7FF960 TOSWCustomAtmosphere_SetOwn }
procedure TOSWCustomAtmosphere.SetOwn(Value: TOSWBaseSceneObject);
begin
  if Assigned(FPlanet) then
    FPlanet.RemoveFreeNotification(Self);
  FPlanet := Value;
  if Assigned(FPlanet) then
    FPlanet.FreeNotification(Self);
end;
{ @end $7FF960 }

{ @routine $7FF990 TOSWCustomAtmosphere_AxisAlignedDimensionsUnscaled }
function TOSWCustomAtmosphere.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := FAtmosphereRadius;
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;
{ @end $7FF990 }

{ @routine $7FF9A8 TOSWCustomAtmosphere_Notification }
procedure TOSWCustomAtmosphere.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if Operation = opRemove then
  begin
    if AComponent = FSun then
      FSun := nil
    else if AComponent = FPlanet then
      FPlanet := nil;
  end;
end;
{ @end $7FF9A8 }

{ @routine $7FF9E8 TOSWCustomAtmosphere_SetAtmosphereRadius }
procedure TOSWCustomAtmosphere.SetAtmosphereRadius(Value: Single);
begin
  FAtmosphereRadius := Value;
  if Value <= FPlanetRadius then
    FPlanetRadius := FAtmosphereRadius / 1.01;
end;
{ @end $7FF9E8 }

{ @routine $7FFA28 TOSWCustomAtmosphere_SetPlanetRadius }
procedure TOSWCustomAtmosphere.SetPlanetRadius(Value: Single);
begin
  FPlanetRadius := Value;
  if Value >= FAtmosphereRadius then
    FAtmosphereRadius := 1.01 * FPlanetRadius;
end;
{ @end $7FFA28 }

{ @routine $7FFA68 TOSWCustomAtmosphere_EnableGLBlendingMode }
procedure TOSWCustomAtmosphere.EnableGLBlendingMode(States: TOSWStateCache);
begin
  case FBlendingMode of
    abmOneMinusDstColor: States.SetBlendFunc(bfDstAlpha, bfOneMinusDstColor);
    abmOneMinusSrcAlpha: States.SetBlendFunc(bfDstAlpha, bfOneMinusSrcAlpha);
  end;
  States.SetGLState(stAlphaTest);
end;
{ @end $7FFA68 }

{ @routine $7FFA9C TOSWCustomAtmosphere_StoreAtmosphereRadius }
function TOSWCustomAtmosphere.StoreAtmosphereRadius: Boolean;
begin
  Result := Abs(FAtmosphereRadius - 3.55) > 0.0001;
end;
{ @end $7FFA9C }

{ @routine $7FFAD8 TOSWCustomAtmosphere_StoreOpacity }
function TOSWCustomAtmosphere.StoreOpacity: Boolean;
begin
  Result := Abs(FOpacity - 2.1) > 0.0001;
end;
{ @end $7FFAD8 }

{ @routine $7FFB14 TOSWCustomAtmosphere_StorePlanetRadius }
function TOSWCustomAtmosphere.StorePlanetRadius: Boolean;
begin
  Result := Abs(FPlanetRadius - 3.395) > 0.0001;
end;
{ @end $7FFB14 }

{ @routine $7FFB50 TOSWCustomAtmosphere_SetSlices }
procedure TOSWCustomAtmosphere.SetSlices(Value: Integer);
begin
  if Value > 0 then
  begin
    FSlices := Value;
    SetLength(FCosCache, FSlices + 1);
    SetLength(FSinCache, FSlices + 1);
    PrepareSinCosCache(FSinCache, FCosCache, 0, 360);
    GetMem(FVertices, 2 * (FSlices + 1) * SizeOf(TVector));
    GetMem(FColors, 2 * (FSlices + 1) * SizeOf(TVector));
  end
  else
    raise EOSWAtmosphereException.Create('Slices must be more than0!');
end;
{ @end $7FFB50 }

{ @routine $7FFC3C TOSWCustomAtmosphere_SetHighAtmColor }
procedure TOSWCustomAtmosphere.SetHighAtmColor(Value: TOSWColor);
begin
  FHighAtmColor.Assign(Value);
end;
{ @end $7FFC3C }

{ @routine $7FFC48 TOSWCustomAtmosphere_SetLowAtmColor }
procedure TOSWCustomAtmosphere.SetLowAtmColor(Value: TOSWColor);
begin
  FLowAtmColor.Assign(Value);
end;
{ @end $7FFC48 }

{ @routine $7FFC54 TOSWCustomAtmosphere_StoreHighAtmColor }
function TOSWCustomAtmosphere.StoreHighAtmColor: Boolean;
begin
  Result := not VectorEquals(FHighAtmColor.Channels, VectorMake(0, 0, 1, 1));
end;
{ @end $7FFC54 }

{ @routine $7FFC88 TOSWCustomAtmosphere_StoreLowAtmColor }
function TOSWCustomAtmosphere.StoreLowAtmColor: Boolean;
begin
  Result := not VectorEquals(FLowAtmColor.Channels, VectorMake(1, 1, 1, 1));
end;
{ @end $7FFC88 }

{ @routine $7FFCC4 TOSWAtmosphereFXManager_SetRenderer }
procedure TOSWAtmosphereFXManager.SetRenderer(Value: TOSWAtmosphereFXRenderer);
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
{ @end $7FFCC4 }

{ @routine $7FFCF0 TOSWAtmosphereFXManager_RegisterClient }
procedure TOSWAtmosphereFXManager.RegisterClient(Effect: TOSWBAtmosphereFX);
begin
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
  end;
end;
{ @end $7FFCF0 }

{ @routine $7FFD18 TOSWAtmosphereFXManager_UnRegisterClient }
procedure TOSWAtmosphereFXManager.UnRegisterClient(Effect: TOSWBAtmosphereFX);
begin
  if Assigned(Effect) then
  begin
    Effect.FManager := nil;
    FEffects.Remove(Effect);
  end;
end;
{ @end $7FFD18 }

{ @routine $7FFD2C TOSWAtmosphereFXManager_UnRegisterAllClients }
procedure TOSWAtmosphereFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
    TOSWBAtmosphereFX(FEffects[I]).FManager := nil;
  FEffects.Clear;
end;
{ @end $7FFD2C }

{ @routine $7FFD60 TOSWAtmosphereFXManager_SetCadencer }
procedure TOSWAtmosphereFXManager.SetCadencer(Value: TOSWCadencer);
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
{ @end $7FFD60 }

{ @routine $7FFD8C TOSWAtmosphereFXManager_Notification }
procedure TOSWAtmosphereFXManager.Notification(AComponent: TComponent; Operation: TOperation);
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
{ @end $7FFD8C }

{ @routine $7FFDC8 TOSWAtmosphereFXManager_Create }
constructor TOSWAtmosphereFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FCadencer := nil;
  FRenderer := nil;
  LibManagerName := '';
end;
{ @end $7FFDC8 }

{ @routine $7FFE28 TOSWAtmosphereFXManager_Destroy }
destructor TOSWAtmosphereFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FEffects.Free;
  inherited Destroy;
end;
{ @end $7FFE28 }

{ @routine $7FFE78 TOSWAtmosphereFXManager_Assign }
procedure TOSWAtmosphereFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWAtmosphereFXManager then
    with TOSWAtmosphereFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
    end;
end;
{ @end $7FFE78 }

{ @routine $7FFEB8 TOSWAtmosphereFXManager_DoProgress }
procedure TOSWAtmosphereFXManager.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $7FFEB8 }

{ @routine $7FFEBC TOSWAtmosphereFXManager_LoadFromStruct }
function TOSWAtmosphereFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
    Result := True;
end;
{ @end $7FFEBC }

{ @routine $7FFEC8 TOSWAtmosphereFXManager_SaveToStruct }
function TOSWAtmosphereFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
    Result := True;
end;
{ @end $7FFEC8 }

{ @routine $7FFED4 TOSWBAtmosphereFX_WriteToFiler }
procedure TOSWBAtmosphereFX.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  if Assigned(FAtmosphere.FSun) and (FAtmosphere.FSun is TXGameObject) then
begin
  Writer.WriteInteger(TXGameObject(FAtmosphere.FSun).FUniqueID);
  Writer.WriteString(TXGameObject(FAtmosphere.FSun).GetPlayerName);
  Writer.WriteString(TXGameObject(FAtmosphere.FSun).GetCustomName);
end
else
begin
  Writer.WriteInteger(0);
  Writer.WriteString('');
  Writer.WriteString('');
end;
  Writer.WriteInteger(FAtmosphere.FSlices);
  Writer.WriteSingle(FAtmosphere.FOpacity);
  Writer.WriteSingle(FAtmosphere.FAtmosphereRadius);
  Writer.WriteSingle(FAtmosphere.FPlanetRadius);
  FAtmosphere.FLowAtmColor.WriteToFiler(Writer);
  FAtmosphere.FHighAtmColor.WriteToFiler(Writer);
  Writer.WriteInteger(Ord(FAtmosphere.FBlendingMode));
  FAtmosphere.FPosition.WriteToFiler(Writer);
  Writer.WriteBoolean(FAtmosphere.FVisible);
  Writer.WriteBoolean(FUnscale);
  Writer.WriteBoolean(FUnrotate);
  Writer.WriteBoolean(FUnposition);
end;
{ @end $7FFED4 }

{ @routine $800070 TOSWBAtmosphereFX_ReadFromFiler }
procedure TOSWBAtmosphereFX.ReadFromFiler(Reader: TReader);
var
  ManagerName: AnsiString;
  Item: TXPFXItem;
  PlayerName, ObjectName: AnsiString;
  ObjectID: Integer;
begin
  inherited;
  Reader.ReadInteger;
  ManagerName := Reader.ReadString;
  if (ManagerName <> '') and (OwnerBaseSceneObject <> nil) and Assigned(gManagerCollection) then
  begin
    Item := TXPFXCollection(gManagerCollection).GetItemsByName(ManagerName);
    if Assigned(Item) and Assigned(Item.FManager) and (Item.FManager <> FManager) and
      (Item.PFXType = pfxAtmosphere) then
      SetManager(TOSWAtmosphereFXManager(Item.FManager));
  end;
  ObjectID := Reader.ReadInteger;
  PlayerName := Reader.ReadString;
  ObjectName := Reader.ReadString;
  if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
  begin
    if ObjectID > 0 then
      FAtmosphere.SetSun(gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID))
    else if ObjectName <> '' then
      FAtmosphere.SetSun(TOSWBaseSceneObject(gProject.FPlayers.GetGameObject(PlayerName, ObjectName)))
    else
      FAtmosphere.SetSun(nil);
  end
  else
    FAtmosphere.SetSun(nil);
  FAtmosphere.SetSlices(Reader.ReadInteger);
  FAtmosphere.FOpacity := Reader.ReadSingle;
  FAtmosphere.SetAtmosphereRadius(Reader.ReadSingle);
  FAtmosphere.SetPlanetRadius(Reader.ReadSingle);
  FAtmosphere.FLowAtmColor.ReadFromFiler(Reader);
  FAtmosphere.FHighAtmColor.ReadFromFiler(Reader);
  FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(Reader.ReadInteger);
  FAtmosphere.FPosition.ReadFromFiler(Reader);
  FAtmosphere.SetVisible(Reader.ReadBoolean);
  FUnscale := Reader.ReadBoolean;
  FUnrotate := Reader.ReadBoolean;
  FUnposition := Reader.ReadBoolean;
end;
{ @end $800070 }

{ @routine $800278 TOSWBAtmosphereFX_SetManager }
procedure TOSWBAtmosphereFX.SetManager(Value: TOSWAtmosphereFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $800278 }

{ @routine $8002A0 TOSWBAtmosphereFX_Create }
constructor TOSWBAtmosphereFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  FAtmosphere := TOSWAtmosphere.Create(nil);
  if OwnerBaseSceneObject <> nil then
  begin
    if Assigned(OwnerBaseSceneObject.Scene) then
      FAtmosphere.SetSun(OwnerBaseSceneObject.Scene.FirstLight);
    FAtmosphere.SetOwn(OwnerBaseSceneObject);
  end;
  FUnscale := True;
  FUnrotate := False;
  FUnposition := False;
end;
{ @end $8002A0 }

{ @routine $80033C TOSWBAtmosphereFX_Destroy }
destructor TOSWBAtmosphereFX.Destroy;
begin
  SetManager(nil);
  FAtmosphere.Free;
  inherited Destroy;
end;
{ @end $80033C }

{ @routine $800374 TOSWBAtmosphereFX_AssignData }
procedure TOSWBAtmosphereFX.AssignData(Source: TPersistent);
begin
  if Source is TOSWBAtmosphereFX then
    with TOSWBAtmosphereFX(Source) do
    begin
      Self.FAtmosphere.AssignData(FAtmosphere);
      Self.FUnscale := FUnscale;
      Self.FUnrotate := FUnrotate;
      Self.FUnposition := FUnposition;
    end;
end;
{ @end $800374 }

{ @routine $8003B0 TOSWBAtmosphereFX_Assign }
procedure TOSWBAtmosphereFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBAtmosphereFX then
  begin
    SetManager(TOSWBAtmosphereFX(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $8003B0 }

{ @routine $8003E8 TOSWBAtmosphereFX_DoProgress }
procedure TOSWBAtmosphereFX.DoProgress(const ProgressTime: TProgressTimes);
begin
  inherited DoProgress(ProgressTime);
  FAtmosphere.DoProgress(ProgressTime);
end;
{ @end $8003E8 }

{ @routine $800404 TOSWBAtmosphereFX_FriendlyName }
class function TOSWBAtmosphereFX.FriendlyName: AnsiString;
begin
  Result := 'AtmosphereFX';
end;
{ @end $800404 }

{ @routine $800430 TOSWBAtmosphereFX_FriendlyDescription }
class function TOSWBAtmosphereFX.FriendlyDescription: AnsiString;
begin
  Result := 'Atmosphere FX';
end;
{ @end $800430 }

{ @routine $80045C TOSWBAtmosphereFX_SetBoolProperty }
procedure TOSWBAtmosphereFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'Visible') then
    FAtmosphere.SetVisible(Value)
  else if SameText(Key, 'Unscale') then
    FUnscale := Value
  else if SameText(Key, 'Unrotate') then
    FUnrotate := Value
  else if SameText(Key, 'Unposition') then
    FUnposition := Value;
end;
{ @end $80045C }

{ @routine $80050C TOSWBAtmosphereFX_SetIntProperty }
procedure TOSWBAtmosphereFX.SetIntProperty(const Key: AnsiString; Value: Integer);
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Obj: TObject;
{$ENDIF}{$ENDIF}
begin
  if SameText(Key, 'Sun') then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Obj := ScriptHandleToObj(Value, TOSWBaseSceneObject);
    if Obj is TOSWBaseSceneObject then
      FAtmosphere.SetSun(TOSWBaseSceneObject(Obj));
    {$ELSE}
    if TObject(Value) is TOSWBaseSceneObject then
      FAtmosphere.SetSun(TOSWBaseSceneObject(Value));
    {$ENDIF}{$ENDIF}
  end
  else if SameText(Key, 'Slices') then
    FAtmosphere.SetSlices(Value);
end;
{ @end $80050C }

{ @routine $80057C TOSWBAtmosphereFX_SetFloatProperty }
procedure TOSWBAtmosphereFX.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'Opacity') then
    FAtmosphere.FOpacity := Value
  else if SameText(Key, 'AtmosphereRadius') then
    FAtmosphere.SetAtmosphereRadius(Value)
  else if SameText(Key, 'PlanetRadius') then
    FAtmosphere.SetPlanetRadius(Value)
  else if SameText(Key, 'OptimalAtmosphere') then
    FAtmosphere.SetOptimalAtmosphere(Value)
  else if SameText(Key, 'OptimalAtmosphere2') then
    FAtmosphere.SetOptimalAtmosphere2(Value);
end;
{ @end $80057C }

{ @routine $800698 TOSWBAtmosphereFX_SetStringProperty }
procedure TOSWBAtmosphereFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'BlendingMode') then
    FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(GetEnumByName(cTOSWAtmosphereBlendingMode, Value, Ord(FAtmosphere.FBlendingMode)))
  else if SameText(Key, 'ToggleBlendingMode') then
    FAtmosphere.ToggleBlendingMode;
end;
{ @end $800698 }

{ @routine $800764 TOSWBAtmosphereFX_SetVectorProperty }
procedure TOSWBAtmosphereFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'LowAtmColor') then
    FAtmosphere.FLowAtmColor.SetColor(X, Y, Z, W)
  else if SameText(Key, 'HighAtmColor') then
    FAtmosphere.FHighAtmColor.SetColor(X, Y, Z, W);
end;
{ @end $800764 }

{ @routine $8007F8 TOSWBAtmosphereFX_SetAffineVectorProperty }
procedure TOSWBAtmosphereFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
    FAtmosphere.FPosition.SetPoint(X, Y, Z);
end;
{ @end $8007F8 }

{ @routine $800840 TOSWBAtmosphereFX_GetBoolProperty }
function TOSWBAtmosphereFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Visible') then
    Result := FAtmosphere.FVisible
  else if SameText(Key, 'Unscale') then
    Result := FUnscale
  else if SameText(Key, 'Unrotate') then
    Result := FUnrotate
  else if SameText(Key, 'Unposition') then
    Result := FUnposition
  else
    Result := False;
end;
{ @end $800840 }

{ @routine $8008EC TOSWBAtmosphereFX_GetIntProperty }
function TOSWBAtmosphereFX.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'Sun') then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptObjToHandle(FAtmosphere.FSun)
    {$ELSE}
    Result := Integer(FAtmosphere.FSun)
    {$ENDIF}{$ENDIF}
  else if SameText(Key, 'Slices') then
    Result := FAtmosphere.FSlices
  else
    Result := 0;
end;
{ @end $8008EC }

{ @routine $80094C TOSWBAtmosphereFX_GetFloatProperty }
function TOSWBAtmosphereFX.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'Opacity') then
    Result := FAtmosphere.FOpacity
  else if SameText(Key, 'AtmosphereRadius') then
    Result := FAtmosphere.FAtmosphereRadius
  else if SameText(Key, 'PlanetRadius') then
    Result := FAtmosphere.FPlanetRadius
  else
    Result := 0;
end;
{ @end $80094C }

{ @routine $800A00 TOSWBAtmosphereFX_GetStringProperty }
function TOSWBAtmosphereFX.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'BlendingMode') then
    Result := cTOSWAtmosphereBlendingMode[FAtmosphere.FBlendingMode]
  else
    Result := '';
end;
{ @end $800A00 }

{ @routine $800A58 TOSWBAtmosphereFX_GetVectorProperty }
procedure TOSWBAtmosphereFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'LowAtmColor') then
  begin
    X := FAtmosphere.FLowAtmColor.Channels[0];
    Y := FAtmosphere.FLowAtmColor.Channels[1];
    Z := FAtmosphere.FLowAtmColor.Channels[2];
    W := FAtmosphere.FLowAtmColor.Channels[3];
  end
  else if SameText(Key, 'HighAtmColor') then
  begin
    X := FAtmosphere.FHighAtmColor.Channels[0];
    Y := FAtmosphere.FHighAtmColor.Channels[1];
    Z := FAtmosphere.FHighAtmColor.Channels[2];
    W := FAtmosphere.FHighAtmColor.Channels[3];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
    W := 0;
  end;
end;
{ @end $800A58 }

{ @routine $800B2C TOSWBAtmosphereFX_GetAffineVectorProperty }
procedure TOSWBAtmosphereFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
  begin
    X := FAtmosphere.FPosition.FCoords[0];
    Y := FAtmosphere.FPosition.FCoords[1];
    Z := FAtmosphere.FPosition.FCoords[2];
  end
  else
  begin
    X := 0;
    Y := 0;
    Z := 0;
  end;
end;
{ @end $800B2C }

{ @routine $800B94 TOSWBAtmosphereFX_LoadFromStruct }
function TOSWBAtmosphereFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Item: TXPFXItem;
  ManagerName: AnsiString;
  PlayerName, ObjectName: AnsiString;
  Sun: TOSWBaseSceneObject;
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
        (Item.PFXType = pfxAtmosphere) then
        SetManager(TOSWAtmosphereFXManager(Item.FManager));
    end;
    Sun := TOSWBaseSceneObject(Node.ReadAsInteger('Sun', 0));
    if Assigned(Sun) and (Sun is TOSWBaseSceneObject) then
      FAtmosphere.SetSun(Sun)
    else
    begin
      if Assigned(FAtmosphere.FSun) and (FAtmosphere.FSun is TXGameObject) then
      begin
        ObjectID := TXGameObject(FAtmosphere.FSun).FUniqueID;
        PlayerName := TXGameObject(FAtmosphere.FSun).GetPlayerName;
        ObjectName := TXGameObject(FAtmosphere.FSun).GetCustomName;
      end
      else
      begin
        ObjectID := 0;
        PlayerName := '';
        ObjectName := '';
      end;
      ObjectID := Node.ReadAsInteger('SunUID', ObjectID);
      PlayerName := Node.ReadAsString('SunPlayerName', PlayerName);
      ObjectName := Node.ReadAsString('SunCustomName', ObjectName);
      if (OwnerBaseSceneObject <> nil) and (OwnerBaseSceneObject is TXGameObject) then
      begin
        if ObjectID > 0 then
          FAtmosphere.SetSun(gProject.GetSpacePartition.GetGameObjectByUniqueID(ObjectID))
        else if ObjectName <> '' then
          FAtmosphere.SetSun(TOSWBaseSceneObject(gProject.FPlayers.GetGameObject(PlayerName, ObjectName)))
        else
          FAtmosphere.SetSun(nil);
      end
      else
        FAtmosphere.SetSun(nil);
    end;
    FAtmosphere.SetSlices(Node.ReadAsInteger('Slices', FAtmosphere.FSlices));
    FAtmosphere.FOpacity := Node.ReadAsSingle('Opacity', FAtmosphere.FOpacity);
    FAtmosphere.SetAtmosphereRadius(Node.ReadAsSingle('AtmosphereRadius', FAtmosphere.FAtmosphereRadius));
    FAtmosphere.SetPlanetRadius(Node.ReadAsSingle('PlanetRadius', FAtmosphere.FPlanetRadius));
    FAtmosphere.FLowAtmColor.Channels := Node.ReadAsVector('LowAtmColor', FAtmosphere.FLowAtmColor.Channels, 4);
    FAtmosphere.FHighAtmColor.Channels := Node.ReadAsVector('HighAtmColor', FAtmosphere.FHighAtmColor.Channels, 4);
    FAtmosphere.FBlendingMode := TOSWAtmosphereBlendingMode(GetEnumByName(cTOSWAtmosphereBlendingMode, Node.ReadAsString('BlendingMode', cTOSWAtmosphereBlendingMode[FAtmosphere.FBlendingMode]), Ord(FAtmosphere.FBlendingMode)));
    FAtmosphere.FPosition.SetAsAffineVector(Node.ReadAsAffineVector('Position', FAtmosphere.FPosition.GetAsAffineVector, 3));
    FAtmosphere.SetVisible(Node.ReadAsBoolean('Visible', FAtmosphere.FVisible));
    FUnscale := Node.ReadAsBoolean('Unscale', FUnscale);
    FUnrotate := Node.ReadAsBoolean('Unrotate', FUnrotate);
    FUnposition := Node.ReadAsBoolean('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $800B94 }

{ @routine $801100 TOSWBAtmosphereFX_SaveToStruct }
function TOSWBAtmosphereFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    if Assigned(FAtmosphere.FSun) and (FAtmosphere.FSun is TXGameObject) then
    begin
      Node.WriteAsInteger('SunUID', TXGameObject(FAtmosphere.FSun).FUniqueID);
      Node.WriteAsString('SunPlayerName', TXGameObject(FAtmosphere.FSun).GetPlayerName);
      Node.WriteAsString('SunCustomName', TXGameObject(FAtmosphere.FSun).GetCustomName);
    end
    else
    begin
      Node.WriteAsInteger('SunUID', 0);
      Node.WriteAsString('SunPlayerName', '');
      Node.WriteAsString('SunCustomName', '');
    end;
    Node.WriteAsInteger('Slices', FAtmosphere.FSlices);
    Node.WriteAsSingle('Opacity', FAtmosphere.FOpacity);
    Node.WriteAsSingle('AtmosphereRadius', FAtmosphere.FAtmosphereRadius);
    Node.WriteAsSingle('PlanetRadius', FAtmosphere.FPlanetRadius);
    Node.WriteAsVector('LowAtmColor', FAtmosphere.FLowAtmColor.Channels, 4);
    Node.WriteAsVector('HighAtmColor', FAtmosphere.FHighAtmColor.Channels, 4);
    Node.WriteAsString('BlendingMode', cTOSWAtmosphereBlendingMode[FAtmosphere.FBlendingMode]);
    Node.WriteAsAffineVector('Position', FAtmosphere.FPosition.GetAsAffineVector, 3);
    Node.WriteAsBoolean('Visible', FAtmosphere.FVisible);
    Node.WriteAsBoolean('Unscale', FUnscale);
    Node.WriteAsBoolean('Unrotate', FUnrotate);
    Node.WriteAsBoolean('Unposition', FUnposition);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $801100 }

{ @routine $80150C TOSWBAtmosphereFX_Render }
procedure TOSWBAtmosphereFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if FAtmosphere.FVisible and OwnerHierarchicalVisibility then
  begin
    FAtmosphere.FAlphaFactor := ClampValue(GetOwnerAlphaBlend, 0, 1);
    FAtmosphere.DoRender(RCI, True, True);
    FAtmosphere.FAlphaFactor := 1;
  end;
end;
{ @end $80150C }

{ @routine $80156C TOSWBAtmosphereFX_PostRender }
procedure TOSWBAtmosphereFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $80156C }

{ @routine $801590 TOSWAtmosphereFXRenderer_RegisterManager }
procedure TOSWAtmosphereFXRenderer.RegisterManager(Manager: TOSWAtmosphereFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $801590 }

{ @routine $8015B8 TOSWAtmosphereFXRenderer_UnRegisterManager }
procedure TOSWAtmosphereFXRenderer.UnRegisterManager(Manager: TOSWAtmosphereFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $8015B8 }

{ @routine $8015C4 TOSWAtmosphereFXRenderer_UnRegisterAll }
procedure TOSWAtmosphereFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWAtmosphereFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $8015C4 }

{ @routine $8015F0 TOSWAtmosphereFXRenderer_Create }
constructor TOSWAtmosphereFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $8015F0 }

{ @routine $801648 TOSWAtmosphereFXRenderer_Destroy }
destructor TOSWAtmosphereFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $801648 }

{ @routine $801680 TOSWAtmosphereFXRenderer_BuildList }
procedure TOSWAtmosphereFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWAtmosphereFXManager;
  Effect: TOSWBAtmosphereFX;
  Matrix: TMatrix;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWAtmosphereFXManager(FManagers.List^[I]);
    for J := Manager.FEffects.Count - 1 downto 0 do
    begin
      Effect := TOSWBAtmosphereFX(Manager.FEffects[J]);
      glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
      if Effect.FUnscale or Effect.FUnrotate or Effect.FUnposition then
      begin
        if Effect.FUnrotate or Effect.FUnposition then
          Matrix := Effect.OwnerBaseSceneObject.BuildAbsoluteMatrix(Effect.FUnscale, Effect.FUnrotate, Effect.FUnposition)
        else
          Matrix := Effect.OwnerBaseSceneObject.UnscaleAbsoluteMatrix;
        glMultMatrixf(@Matrix);
      end
      else
        glMultMatrixf(Effect.OwnerBaseSceneObject.AbsoluteMatrixAsAddress);
      glMultMatrixf(Effect.FAtmosphere.MatrixAsAddress);
      Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
    end;
  end;
  glPopMatrix;
end;
{ @end $801680 }

{ @routine $8017A8 GetOrCreateAtmosphereEffectInCollection }
function GetOrCreateAtmosphereFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBAtmosphereFX; // @identity GetOrCreateAtmosphereEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBAtmosphereFX);
    if Index >= 0 then
      Result := TOSWBAtmosphereFX(Effects.GetEffect(Index))
    else
      Result := TOSWBAtmosphereFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBAtmosphereFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBAtmosphereFX
    else
    begin
      Result := TOSWBAtmosphereFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $8017A8 }

{ @routine $801834 GetOrCreateAtmosphereFX }
function GetOrCreateAtmosphereFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
begin
  Result := GetOrCreateAtmosphereFX(Owner.Effects, Name);
end;
{ @end $801834 }

{ @routine $80184C GetAtmosphereFX }
function GetAtmosphereFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBAtmosphereFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBAtmosphereFX);
    if Index >= 0 then
      Result := TOSWBAtmosphereFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBAtmosphereFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBAtmosphereFX
    else
      Result := nil;
  end;
end;
{ @end $80184C }

// @unit-initialization $801910
initialization
  RegisterOSWCollectionItemClass(TOSWBAtmosphereFX);

finalization
  UnregisterOSWCollectionItemClass(TOSWBAtmosphereFX);
end.

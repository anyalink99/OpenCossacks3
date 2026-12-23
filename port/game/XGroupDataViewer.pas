unit XGroupDataViewer;
{$I oc3.inc}

{ Port of the native unit XGroupDataViewer (0x005D6F14..0x005D96D4): the group data viewer scene object of the
  render tree. It draws blinking/fading selection quads under the game objects of groups (TXGroupDataViewerCollection),
  per-player group selections (TXGroupSelectionViewer), outlined zones around groups (TXGroupZonesCollection) and
  player zone ribbons along point lists (TXPlayerZonesCollection). Translated from the game disassembly; the native
  32-bit field offsets are kept as comments. Nothing of this unit is streamed. }

interface

uses
  D7Math, Classes, SysUtils, Math, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWXOpenGL, OSWMisc, OSWTexture, OSWScene,
  OSWState, OSWPersistentClasses, OSWVectorLists, XMaterialLibraryInterface, XGroup, XGameObject, XPlayer,
  XStretchBrush, XProperty, XShadowMap, ValueReader;

type
  TXGroupDataViewer = class;

  { published RTTI type of TXGroupDataViewer.RayCast (+C0): terrain height at (X, Z) }
  TRayCastFunction = procedure(X, Z: Single; var Height: Single) of object;

  { native VMT 0x5D63D4, InstanceSize $38 }
  TXGroupDataViewerItem = class(TCollectionItem)
  public
    FGroup: TXGroup;                             { 0C }
    FLibMaterialIndex: Integer;                  { 10 }
    FBlinked: Boolean;                           { 14 }
    FBlinkingCount: Integer;                     { 18 }
    FBlinkingFreq: Single;                       { 1C }
    FBlinkingHold: Boolean;                      { 20 }
    FFade: Boolean;                              { 21 }
    FFadeCount: Integer;                         { 24 }
    FFadeFreq: Single;                           { 28 }
    FFadeHold: Boolean;                          { 2C }
    FTime: Single;                               { 30 }
    FSize: Single;                               { 34 }
    constructor Create(Collection: TCollection); override;                 { 0x005D6F14 }
    destructor Destroy; override;                                          { 0x005D6F50 }
    procedure Assign(Source: TPersistent); override;                       { 0x005D6F78 }
    procedure Sub_005D6FDC;                                                { 0x005D6FDC defaults }
  published
    property Group: TXGroup read FGroup write FGroup;
    property LibMaterialIndex: Integer read FLibMaterialIndex write FLibMaterialIndex;
    property Blinked: Boolean read FBlinked write FBlinked;
    property BlinkingCount: Integer read FBlinkingCount write FBlinkingCount;
    property BlinkingFreq: Single read FBlinkingFreq write FBlinkingFreq;
    property BlinkingHold: Boolean read FBlinkingHold write FBlinkingHold;
    property Fade: Boolean read FFade write FFade;
    property FadeCount: Integer read FFadeCount write FFadeCount;
    property FadeFreq: Single read FFadeFreq write FFadeFreq;
    property FadeHold: Boolean read FFadeHold write FFadeHold;
    property Time: Single read FTime write FTime;
    property Size: Single read FSize write FSize;
  end;

  { native VMT 0x5D663C, InstanceSize $1C }
  TXGroupDataViewerCollection = class(TCollection)
  public
    FOwner: TXGroupDataViewer;                   { 18 }
    constructor Create(AOwner: TXGroupDataViewer);                         { 0x005D7024 }
    function Sub_005D7064: TXGroupDataViewerItem;                          { 0x005D7064 add with current settings }
    procedure Sub_005D70D0(AGroup: TXGroup);                               { 0x005D70D0 delete by group }
    function Sub_005D70EC(Index: Integer): TXGroupDataViewerItem;          { 0x005D70EC item or nil }
    function Sub_005D7114(AGroup: TXGroup): TXGroupDataViewerItem;         { 0x005D7114 item by group }
    function Sub_005D715C(AGroup: TXGroup): Integer;                       { 0x005D715C index by group }
    procedure Sub_005D71A0(var rci: TRenderContextInfo);                   { 0x005D71A0 render }
  end;

  { native VMT 0x5D670C, InstanceSize $18 }
  TXGroupZoneItem = class(TCollectionItem)
  public
    FLibMaterialIndex: Integer;                  { 0C }
    FSize: Single;                               { 10 }
    FGroup: TXGroup;                             { 14 }
    constructor Create(Collection: TCollection); override;                 { 0x005D765C }
    destructor Destroy; override;                                          { 0x005D7694 }
  end;

  { native VMT 0x5D685C, InstanceSize $60 }
  TXGroupZonesCollection = class(TCollection)
  public
    FOwner: TXGroupDataViewer;                   { 18 }
    FRayCastEnabled: Boolean;                    { 1C }
    FColorInside: TVector;                       { 20 }
    FColorOutside: TVector;                      { 30 }
    FBorderSize: Single;                         { 40 }
    FBorderOffset: Single;                       { 44 }
    FTouchLength: Single;                        { 48 }
    FTouchEmptyLength: Single;                   { 4C }
    FTouchEnabled: Boolean;                      { 50 }
    FAngleStep: Single;                          { 54 }
    FPoints: TAffineVectorList;                  { 58 circles: X, Z, radius }
    FOutline: TAffineVectorList;                 { 5C arcs from ValueReader 0x84757C }
    constructor Create(AOwner: TXGroupDataViewer);                         { 0x005D76BC }
    destructor Destroy; override;                                          { 0x005D7798 }
    function Sub_005D77D0(AGroup: TXGroup): TXGroupZoneItem;               { 0x005D77D0 add/update }
    function Sub_005D7808(AGroup: TXGroup): TXGroupZoneItem;               { 0x005D7808 find }
    function Sub_005D7838(Index: Integer): TXGroupZoneItem;                { 0x005D7838 }
    procedure Sub_005D7AA8(var rci: TRenderContextInfo);                   { 0x005D7AA8 render }
  end;

  { native VMT 0x5D67BC, InstanceSize $2C }
  TXGroupSelectionViewer = class(TObject)
  public
    FGroups: TPersistentObjectList;              { 04 TXGroup, not owned }
    FPlayer: TXPlayer;                           { 08 }
    FOwner: TXGroupDataViewer;                   { 0C }
    FEnabled: Boolean;                           { 10 }
    FLibMaterialIndex: Integer;                  { 14 }
    FSize: Single;                               { 18 }
    FMinDistance: Single;                        { 1C }
    FMidDistance: Single;                        { 20 }
    FMaxDistance: Single;                        { 24 }
    FAutoDestroy: Boolean;                       { 28 }
    constructor Create(AOwner: TXGroupDataViewer; APlayer: TXPlayer);      { 0x005D88CC }
    destructor Destroy; override;                                          { 0x005D8930 }
    procedure Sub_005D8970(AGroup: TXGroup);                               { 0x005D8970 add }
    procedure Sub_005D89A0(AGroup: TXGroup);                               { 0x005D89A0 remove }
    function Sub_005D89AC(AGroup: TXGroup): Integer;                       { 0x005D89AC index }
    procedure Sub_005D89B8;                                                { 0x005D89B8 clear }
    procedure Sub_005D89C4;                                                { 0x005D89C4 apply current }
    procedure Sub_005D8A10(var rci: TRenderContextInfo);                   { 0x005D8A10 render }
  end;

  { native VMT 0x5D6DE4, InstanceSize $38 }
  TXPlayerZoneItem = class(TCollectionItem)
  public
    FPlayer: TXPlayer;                           { 0C }
    FColorInside: TVector;                       { 10 }
    FColorOutside: TVector;                      { 20 }
    FPoints: TAffineVectorList;                  { 30 }
    FSizeScale: Single;                          { 34 }
    constructor Create(Collection: TCollection); override;                 { 0x005D8F04 }
    destructor Destroy; override;                                          { 0x005D8FA8 }
  end;

  { native VMT 0x5D6E98, InstanceSize $2C }
  TXPlayerZonesCollection = class(TCollection)
  public
    FOwner: TXGroupDataViewer;                   { 18 }
    FRayCastEnabled: Boolean;                    { 1C }
    FSize: Single;                               { 20 }
    FOffset: Single;                             { 24 }
    FStep: Single;                               { 28 }
    constructor Create(AOwner: TXGroupDataViewer);                         { 0x005D901C }
    destructor Destroy; override;                                          { 0x005D9074 }
    function Sub_005D8FD8(APlayer: TXPlayer): TXPlayerZoneItem;            { 0x005D8FD8 find }
    function Sub_005D9008(Index: Integer): TXPlayerZoneItem;               { 0x005D9008 }
    function Sub_005D909C(APlayer: TXPlayer): TXPlayerZoneItem;            { 0x005D909C find or add }
    function Sub_005D90BC: TXPlayerZoneItem;                               { 0x005D90BC add }
    procedure Sub_005D90C8(var rci: TRenderContextInfo; Index: Integer);   { 0x005D90C8 render one zone }
    procedure Sub_005D948C(var rci: TRenderContextInfo);                   { 0x005D948C render }
    procedure Sub_005D957C;                                                { 0x005D957C rectangles of the players }
  end;

  { native VMT 0x5D6924, InstanceSize $15C }
  TXGroupDataViewer = class(TOSWBaseSceneObject)
  public
    FSelections: TPersistentObjectList;          { A0 TXGroupSelectionViewer }
    FGroupDataViewerCollection: TXGroupDataViewerCollection;   { A4 }
    FRenderCollection: TXGroupDataViewerCollection;            { A8 items being drawn }
    FGroupDataViewerCollectionRenderFix: TXGroupDataViewerCollection; { AC }
    FMaterialLibrary: TXMaterialLibraryInterface;              { B0 }
    FGroupZonesCollection: TXGroupZonesCollection;             { B4 }
    FPlayerZonesCollection: TXPlayerZonesCollection;           { B8 }
    FFieldBC: LongInt;                                         { BC }
    FRayCast: TRayCastFunction;                                { C0 }
    FCurrentLibMaterialIndex: Integer;           { C8 }
    FCurrentBlinked: Boolean;                    { CC }
    FCurrentBlinkingCount: Integer;              { D0 }
    FCurrentBlinkingFreq: Single;                { D4 }
    FCurrentFade: Boolean;                       { D8 }
    FCurrentFadeCount: Integer;                  { DC }
    FCurrentFadeFreq: Single;                    { E0 }
    FCurrentSize: Single;                        { E4 }
    FCurrentMinDistance: Single;                 { E8 }
    FCurrentMidDistance: Single;                 { EC }
    FCurrentMaxDistance: Single;                 { F0 }
    FCurrentAutoDestroy: Boolean;                { F4 }
    FCurrentSelectionViewer: TXGroupSelectionViewer;           { F8 }
    FFrustum: TFrustum;                          { FC..15B }
    constructor Create(AOwner: TComponent); override;                      { 0x005D831C }
    destructor Destroy; override;                                          { 0x005D83E4 }
    procedure Sub_005D8454(X, Z: Single; var Height: Single);              { 0x005D8454 default ray cast }
    procedure Sub_005D8460;                                                { 0x005D8460 clear all }
    procedure Sub_005D84A8;                                                { 0x005D84A8 clear selections }
    function Sub_005D84B4(APlayer: TXPlayer): TXGroupSelectionViewer;      { 0x005D84B4 select player }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;  { 0x005D8528 slot 12 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x005D85C0 DoRender }
    procedure PortForgetGroup(AGroup: TObject);
  published
    property GroupDataViewerCollection: TXGroupDataViewerCollection read FGroupDataViewerCollection;
    property GroupDataViewerCollectionRenderFix: TXGroupDataViewerCollection read FGroupDataViewerCollectionRenderFix;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write FMaterialLibrary;
    property GroupZonesCollection: TXGroupZonesCollection read FGroupZonesCollection;
    property PlayerZonesCollection: TXPlayerZonesCollection read FPlayerZonesCollection;
    property RayCast: TRayCastFunction read FRayCast write FRayCast;
    property CurrentLibMaterialIndex: Integer read FCurrentLibMaterialIndex write FCurrentLibMaterialIndex;
    property CurrentBlinked: Boolean read FCurrentBlinked write FCurrentBlinked;
    property CurrentBlinkingCount: Integer read FCurrentBlinkingCount write FCurrentBlinkingCount;
    property CurrentBlinkingFreq: Single read FCurrentBlinkingFreq write FCurrentBlinkingFreq;
    property CurrentFade: Boolean read FCurrentFade write FCurrentFade;
    property CurrentFadeCount: Integer read FCurrentFadeCount write FCurrentFadeCount;
    property CurrentFadeFreq: Single read FCurrentFadeFreq write FCurrentFadeFreq;
    property CurrentSize: Single read FCurrentSize write FCurrentSize;
    property CurrentMinDistance: Single read FCurrentMinDistance write FCurrentMinDistance;
    property CurrentMidDistance: Single read FCurrentMidDistance write FCurrentMidDistance;
    property CurrentMaxDistance: Single read FCurrentMaxDistance write FCurrentMaxDistance;
    property CurrentAutoDestroy: Boolean read FCurrentAutoDestroy write FCurrentAutoDestroy;
    property CurrentSelectionViewer: TXGroupSelectionViewer read FCurrentSelectionViewer write FCurrentSelectionViewer;
  published
    property Visible;
  end;

implementation

var
  PortViewers: TList = nil;                     { every TXGroupDataViewer, for PortForgetGroupEverywhere }

procedure PortForgetGroupEverywhere(Group: TObject);
var
  I: Integer;
begin
  if PortViewers <> nil then
    for I := PortViewers.Count - 1 downto 0 do
      TXGroupDataViewer(PortViewers[I]).PortForgetGroup(Group);
end;

const
  { 0x5D7747: Single $3E860A92 (Pi / 12), the default angle step of the zone borders }
  ZoneAngleStepBits: LongWord = $3E860A92;

{ the material of a library index of the viewer's material library (+B0 -> +38 -> +34) }
function ViewerMaterial(V: TXGroupDataViewer; Index: Integer): TOSWMaterial;
begin
  Result := V.FMaterialLibrary.FMaterialLibrary.FMaterials.Sub_004F0BE4(Index).FMaterial;
end;

{ the diffuse colour of a material, through its library material when it has one }
function MaterialDiffuse(M: TOSWMaterial): TVector;
begin
  if M.FLibMaterial <> nil then
    Result := M.FLibMaterial.FMaterial.FFrontProperties.FDiffuse.FColor
  else
    Result := M.FFrontProperties.FDiffuse.FColor;
end;

{ 0x5D71A0 / 0x5D8A10 shared inner part: one selection quad per game object of the group, inside the frustum }
procedure DrawGroupQuads(G: TXGroup; ASize: Single; const Frustum: TFrustum);
var
  J: Integer;
  W: Single;
  Pos, Dir, VF, VL, VR, V1, V2, V3, V4: TAffineVector;
begin
  for J := 0 to G.Sub_007B1F4C - 1 do
  begin
    Pos := G.Sub_007B1D58(J).FPosition.Sub_00890D28;
    if Sub_004A7F04(Pos, Frustum) then
    begin
      if (ASize > 0) or not G.Sub_007B1D58(J).FObjectData.SelectionProperty.FEnabled then
        W := ASize
      else
        W := KeepExt(G.Sub_007B1D58(J).FObjectData.SelectionProperty.SelectionSize) * 2.0 *
          G.Sub_007B1D58(J).FScaling.FCoords[0];
      Dir := G.Sub_007B1D58(J).Sub_007CC45C;
      VF := Sub_004A368C(Dir, 0.5 * W);
      VL := Sub_004A368C(Sub_004A3C30(Dir, Pi / 2), 0.5 * W);
      VR := Sub_004A368C(Sub_004A3C30(Dir, -Pi / 2), 0.5 * W);
      V1 := Sub_004A2338(Sub_004A2504(Pos, VF), VL);
      V2 := Sub_004A2338(Sub_004A2338(Pos, VF), VL);
      V3 := Sub_004A2338(Sub_004A2338(Pos, VF), VR);
      V4 := Sub_004A2338(Sub_004A2504(Pos, VF), VR);
      xglTexCoord2f(0, 0);
      glVertex3fv(@V1);
      xglTexCoord2f(0, 1);
      glVertex3fv(@V2);
      xglTexCoord2f(1, 1);
      glVertex3fv(@V3);
      xglTexCoord2f(1, 0);
      glVertex3fv(@V4);
    end;
  end;
end;

{ ---------------------------------------------------------------- TXGroupDataViewerItem }

constructor TXGroupDataViewerItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  Sub_005D6FDC;
end;

destructor TXGroupDataViewerItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXGroupDataViewerItem.Assign(Source: TPersistent);
var
  S: TXGroupDataViewerItem;
begin
  if Source is TXGroupDataViewerItem then
  begin
    S := TXGroupDataViewerItem(Source);
    FGroup := S.FGroup;
    FLibMaterialIndex := S.FLibMaterialIndex;
    FBlinked := S.FBlinked;
    FBlinkingCount := S.FBlinkingCount;
    FBlinkingFreq := S.FBlinkingFreq;
    FBlinkingHold := S.FBlinkingHold;
    FFade := S.FFade;
    FFadeCount := S.FFadeCount;
    FFadeFreq := S.FFadeFreq;
    FFadeHold := S.FFadeHold;
    FTime := S.FTime;
    FSize := S.FSize;
  end;
end;

procedure TXGroupDataViewerItem.Sub_005D6FDC;
begin
  FGroup := nil;
  FLibMaterialIndex := -1;
  FBlinked := False;
  FBlinkingCount := 3;
  FBlinkingFreq := 1.0;
  FBlinkingHold := False;
  FFade := False;
  FFadeCount := 3;
  FFadeFreq := 1.0;
  FFadeHold := False;
  FTime := 0;
  FSize := 1.0;
end;

{ ---------------------------------------------------------------- TXGroupDataViewerCollection }

constructor TXGroupDataViewerCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXGroupDataViewerItem);
end;

function TXGroupDataViewerCollection.Sub_005D7064: TXGroupDataViewerItem;
begin
  Result := TXGroupDataViewerItem(Add);
  Result.FLibMaterialIndex := FOwner.FCurrentLibMaterialIndex;
  Result.FBlinked := FOwner.FCurrentBlinked;
  Result.FBlinkingCount := FOwner.FCurrentBlinkingCount;
  Result.FBlinkingFreq := FOwner.FCurrentBlinkingFreq;
  Result.FFade := FOwner.FCurrentFade;
  Result.FFadeCount := FOwner.FCurrentFadeCount;
  Result.FFadeFreq := FOwner.FCurrentFadeFreq;
  Result.FSize := FOwner.FCurrentSize;
end;

procedure TXGroupDataViewerCollection.Sub_005D70D0(AGroup: TXGroup);
var
  I: Integer;
begin
  I := Sub_005D715C(AGroup);
  if I >= 0 then Delete(I);
end;

function TXGroupDataViewerCollection.Sub_005D70EC(Index: Integer): TXGroupDataViewerItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXGroupDataViewerItem(Items[Index])
  else
    Result := nil;
end;

function TXGroupDataViewerCollection.Sub_005D7114(AGroup: TXGroup): TXGroupDataViewerItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if AGroup = Sub_005D70EC(I).FGroup then
    begin
      Result := Sub_005D70EC(I);
      Break;
    end;
end;

function TXGroupDataViewerCollection.Sub_005D715C(AGroup: TXGroup): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if AGroup = Sub_005D70EC(I).FGroup then
    begin
      Result := I;
      Break;
    end;
end;

procedure TXGroupDataViewerCollection.Sub_005D71A0(var rci: TRenderContextInfo);
var
  I: Integer;
  E: TXGroupDataViewerItem;
  M: TOSWMaterial;
  Color: TVector;
begin
  for I := 0 to Count - 1 do
  begin
    E := Sub_005D70EC(I);
    if (FOwner = nil) or (E.FGroup = nil) then Continue;
    if not ((not E.FBlinked and not E.FFade) or
      (E.FBlinked and (E.FBlinkingCount > E.FTime * E.FBlinkingFreq) and
        (Sub_004A69D8(E.FTime * E.FBlinkingFreq) < 0.5)) or
      (E.FFade and (E.FFadeCount > E.FTime * E.FFadeFreq))) then Continue;
    if (FOwner.FMaterialLibrary = nil) or (E.FLibMaterialIndex < 0) or
      (FOwner.FMaterialLibrary.GetCountMaterials <= E.FLibMaterialIndex) then Continue;
    M := ViewerMaterial(FOwner, E.FLibMaterialIndex);
    M.Sub_004EF810(rci);
    if E.FFade then
    begin
      rci.GLStates.Sub_0088F0F0(stBlend);
      rci.GLStates.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
      rci.GLStates.Sub_0088FC8C($408, $1602);
      Color := MaterialDiffuse(M);
      if Sub_004A69D8(E.FTime * E.FFadeFreq) < 0.5 then
        Color[3] := Sub_004A2B6C(0, 1, Sub_004A69D8(E.FTime * E.FFadeFreq) * 2.0)
      else
        Color[3] := Sub_004A2B6C(1, 0, (Sub_004A69D8(E.FTime * E.FFadeFreq) - 0.5) * 2.0);
      glColor4fv(@Color);
    end;
    repeat
      glBegin(GL_QUADS);
      DrawGroupQuads(E.FGroup, E.FSize, FOwner.FFrustum);
      glEnd;
    until not M.Sub_004EFAFC(rci);
  end;
end;

{ ---------------------------------------------------------------- TXGroupZoneItem }

constructor TXGroupZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;

destructor TXGroupZoneItem.Destroy;
begin
  inherited Destroy;
end;

{ ---------------------------------------------------------------- TXGroupZonesCollection }

constructor TXGroupZonesCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXGroupZoneItem);
  FRayCastEnabled := True;
  FColorInside := Sub_004A21E8(1, 0, 0, 0);
  FColorOutside := Sub_004A21E8(1, 0, 0, 1);
  FBorderSize := 0.5;
  FBorderOffset := 0;
  FTouchLength := 1.0;
  FTouchEmptyLength := 0.5;
  FTouchEnabled := False;
  FAngleStep := PSingle(@ZoneAngleStepBits)^;
  FPoints := TAffineVectorList.Create;
  FPoints.FClearReleasesMemory := False;
  FOutline := TAffineVectorList.Create;
  FOutline.FClearReleasesMemory := False;
end;

destructor TXGroupZonesCollection.Destroy;
begin
  FPoints.Free;
  FOutline.Free;
  inherited Destroy;
end;

function TXGroupZonesCollection.Sub_005D77D0(AGroup: TXGroup): TXGroupZoneItem;
begin
  Result := Sub_005D7808(AGroup);
  if Result = nil then
  begin
    Result := TXGroupZoneItem(Add);
    Result.FGroup := AGroup;
  end;
  Result.FLibMaterialIndex := FOwner.FCurrentLibMaterialIndex;
  Result.FSize := FOwner.FCurrentSize;
end;

function TXGroupZonesCollection.Sub_005D7808(AGroup: TXGroup): TXGroupZoneItem;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Result := TXGroupZoneItem(Items[I]);
    if Result.FGroup = AGroup then Exit;
  end;
  Result := nil;
end;

function TXGroupZonesCollection.Sub_005D7838(Index: Integer): TXGroupZoneItem;
begin
  Result := TXGroupZoneItem(Items[Index]);
end;

procedure TXGroupZonesCollection.Sub_005D7AA8(var rci: TRenderContextInfo);
var
  M: TRayCastFunction;
  I, K, N, Cnt: Integer;
  CX, CY, R, A0, A1, A, H: Single;
  P: TAffineVector;
  BDepth, BTex, BLight: Boolean;

  { 0x5D784C: one dash of the touch border, both halves in one triangle strip }
  procedure DrawDash(ACount: Integer; DCX, DCY, DR, DA0, DA1: Single);
  var
    J: Integer;
    DA, DH: Single;
  begin
    glBegin(GL_TRIANGLE_STRIP);
    for J := 0 to ACount do
    begin
      DA := Sub_004A2B6C(DA0, DA1, J / ACount);
      if FRayCastEnabled then
      begin
        M(Cos(DA) * DR + DCX, Sin(DA) * DR + DCY, DH);
        DH := DH + FBorderOffset;
      end
      else
        DH := FBorderOffset;
      glColor4fv(@FColorOutside);
      glVertex3f(Cos(DA) * DR + DCX, DH, Sin(DA) * DR + DCY);
      glColor4fv(@FColorInside);
      glVertex3f(Cos(DA) * (DR - FBorderSize) + DCX, DH, Sin(DA) * (DR - FBorderSize) + DCY);
    end;
    for J := 0 to ACount do
    begin
      DA := Sub_004A2B6C(DA0, DA1, J / ACount);
      if FRayCastEnabled then
      begin
        M(Cos(DA) * DR + DCX, Sin(DA) * DR + DCY, DH);
        DH := DH + FBorderOffset;
      end
      else
        DH := FBorderOffset;
      glColor4fv(@FColorOutside);
      glVertex3f(Cos(DA) * DR + DCX, DH, Sin(DA) * DR + DCY);
      glColor4fv(@FColorInside);
      glVertex3f(Cos(DA) * (DR + FBorderSize) + DCX, DH, Sin(DA) * (DR + FBorderSize) + DCY);
    end;
    glEnd;
  end;

  procedure RayHeight(AX, AZ: Single);
  begin
    if FRayCastEnabled then
    begin
      M(AX, AZ, H);
      H := H + FBorderOffset;
    end
    else
      H := FBorderOffset;
  end;

begin
  if rci.ignoreMaterials then Exit;
  if Assigned(FOwner.FRayCast) then
    M := FOwner.FRayCast
  else
    M := FOwner.Sub_005D8454;
  FPoints.Sub_004A96C4;
  for I := Count - 1 downto 0 do
    if Sub_005D7838(I).FGroup.Flagman <> nil then
      FPoints.Sub_004A9D04(Sub_005D7838(I).FGroup.Flagman.FPosition.FCoords[0],
        Sub_005D7838(I).FGroup.Flagman.FPosition.FCoords[2], Sub_005D7838(I).FSize)
    else
      FPoints.Sub_004A9D04(Sub_005D7838(I).FGroup.FPosition[0], Sub_005D7838(I).FGroup.FPosition[2],
        Sub_005D7838(I).FSize);
  ValueReader.Sub_0084757C(FPoints, FOutline);
  BDepth := stDepthTest in rci.GLStates.States;
  BTex := stTexture2D in rci.GLStates.States;
  BLight := stLighting in rci.GLStates.States;
  rci.GLStates.Sub_0088F148(stDepthTest);
  rci.GLStates.Sub_0088F148(stTexture2D);
  rci.GLStates.Sub_0088F148(stLighting);
  for I := 0 to FOutline.FCount div 2 - 1 do
  begin
    P := FOutline.Sub_004A9D98(I * 2);
    CX := P[0];
    P := FOutline.Sub_004A9D98(I * 2);
    CY := P[1];
    P := FOutline.Sub_004A9D98(I * 2);
    R := P[2];
    P := FOutline.Sub_004A9D98(I * 2 + 1);
    A0 := P[0];
    P := FOutline.Sub_004A9D98(I * 2 + 1);
    A1 := P[1];
    if A0 > A1 then A0 := A0 - 2 * Pi;
    if not FTouchEnabled then
    begin
      N := Sub_004A6A5C((A1 - A0) / FAngleStep + 1.0);
      glBegin(GL_TRIANGLE_STRIP);
      for K := 0 to N do
      begin
        A := Sub_004A2B6C(A0, A1, K / N);
        RayHeight(Cos(A) * R + CX, Sin(A) * R + CY);
        glColor4fv(@FColorOutside);
        glVertex3f(Cos(A) * R + CX, H, Sin(A) * R + CY);
        glColor4fv(@FColorInside);
        glVertex3f(Cos(A) * (R - FBorderSize) + CX, H, Sin(A) * (R - FBorderSize) + CY);
      end;
      glEnd;
      glBegin(GL_TRIANGLE_STRIP);
      for K := 0 to N do
      begin
        A := Sub_004A2B6C(A0, A1, K / N);
        RayHeight(Cos(A) * R + CX, Sin(A) * R + CY);
        glColor4fv(@FColorOutside);
        glVertex3f(Cos(A) * R + CX, H, Sin(A) * R + CY);
        glColor4fv(@FColorInside);
        glVertex3f(Cos(A) * (R + FBorderSize) + CX, H, Sin(A) * (R + FBorderSize) + CY);
      end;
      glEnd;
      N := Sub_004A6A5C(Pi / FAngleStep + 1.0);
      glBegin(GL_TRIANGLE_FAN);
      RayHeight(Cos(A1) * R + CX, Sin(A1) * R + CY);
      glColor4fv(@FColorOutside);
      glVertex3f(Cos(A1) * R + CX, H, Sin(A1) * R + CY);
      for K := 0 to N do
      begin
        A := Sub_004A2B6C(A1, Pi + A1, K / N);
        glColor4fv(@FColorInside);
        glVertex3f(Cos(A1) * R + CX + Cos(A) * FBorderSize, H, Sin(A1) * R + CY + Sin(A) * FBorderSize);
      end;
      glEnd;
      glBegin(GL_TRIANGLE_FAN);
      RayHeight(Cos(A0) * R + CX, Sin(A0) * R + CY);
      glColor4fv(@FColorOutside);
      glVertex3f(Cos(A0) * R + CX, H, Sin(A0) * R + CY);
      for K := 0 to N do
      begin
        { the native start angle is A0 - Pi and the stop angle Pi + A0 (a full turn) }
        A := Sub_004A2B6C(A0 - Pi, Pi + A0, K / N);
        glColor4fv(@FColorInside);
        glVertex3f(Cos(A0) * R + CX + Cos(A) * FBorderSize, H, Sin(A0) * R + CY + Sin(A) * FBorderSize);
      end;
      glEnd;
    end
    else
    begin
      Cnt := Sub_004A6A5C((A1 - A0) / ((FTouchLength + FTouchEmptyLength) / R));
      A := A0;
      for K := 0 to Cnt - 1 do
      begin
        DrawDash(Sub_004A6A5C(FTouchLength / R / FAngleStep), CX, CY, R, A, FTouchLength / R + A);
        A := (FTouchLength + FTouchEmptyLength) / R + A;
      end;
    end;
  end;
  if BDepth then rci.GLStates.Sub_0088F0F0(stDepthTest);
  if BTex then rci.GLStates.Sub_0088F0F0(stTexture2D);
  if BLight then rci.GLStates.Sub_0088F0F0(stLighting);
end;

{ ---------------------------------------------------------------- TXGroupSelectionViewer }

constructor TXGroupSelectionViewer.Create(AOwner: TXGroupDataViewer; APlayer: TXPlayer);
begin
  inherited Create;
  FPlayer := APlayer;
  FGroups := TPersistentObjectList.Create;
  FGroups.FOwnsItems := False;
  FOwner := AOwner;
  FEnabled := True;
  Sub_005D89C4;
end;

destructor TXGroupSelectionViewer.Destroy;
begin
  FGroups.Free;
  if FOwner.FCurrentSelectionViewer = Self then FOwner.FCurrentSelectionViewer := nil;
  inherited Destroy;
end;

procedure TXGroupSelectionViewer.Sub_005D8970(AGroup: TXGroup);
begin
  if AGroup = nil then Exit;
  if Sub_005D89AC(AGroup) >= 0 then Exit;
  if AGroup.Sub_007B1F4C <= 0 then Exit;
  FGroups.Sub_0089DD90(AGroup);
end;

procedure TXGroupSelectionViewer.Sub_005D89A0(AGroup: TXGroup);
begin
  FGroups.Sub_0089E038(AGroup);
end;

function TXGroupSelectionViewer.Sub_005D89AC(AGroup: TXGroup): Integer;
begin
  Result := FGroups.Sub_0089DF38(AGroup);
end;

procedure TXGroupSelectionViewer.Sub_005D89B8;
begin
  FGroups.Clear;
end;

procedure TXGroupSelectionViewer.Sub_005D89C4;
begin
  FLibMaterialIndex := FOwner.FCurrentLibMaterialIndex;
  FSize := FOwner.FCurrentSize;
  FMinDistance := FOwner.FCurrentMinDistance;
  FMidDistance := FOwner.FCurrentMidDistance;
  FMaxDistance := FOwner.FCurrentMaxDistance;
  FAutoDestroy := FOwner.FCurrentAutoDestroy;
end;

procedure TXGroupSelectionViewer.Sub_005D8A10(var rci: TRenderContextInfo);
var
  I: Integer;
  M: TOSWMaterial;
  Color0, Color: TVector;
  Ranged, Selected: Boolean;
  D: Single;
  G: TXGroup;
begin
  if not FEnabled or (FOwner.FMaterialLibrary = nil) or (FLibMaterialIndex < 0) or
    (FOwner.FMaterialLibrary.GetCountMaterials <= FLibMaterialIndex) then Exit;
  M := ViewerMaterial(FOwner, FLibMaterialIndex);
  Color0 := MaterialDiffuse(M);
  Ranged := (FMinDistance >= 0) and (FMidDistance >= FMinDistance) and (FMaxDistance > FMidDistance);
  for I := FPlayer.FGroups.Count - 1 downto 0 do
  begin
    G := TXGroups(FPlayer.FGroups).Sub_007C00F0(I);
    Selected := FGroups.Sub_0089DF38(G) >= 0;
    if (G.Sub_007B1F4C = 0) or not G.Enabled or not G.Visible then
    begin
      if Selected and FAutoDestroy then FGroups.Sub_0089E038(G);
      Continue;
    end;
    Color := Color0;
    if Ranged and not Selected then
    begin
      D := Sub_004A3910(Sub_004A215C(rci.cameraPosition), G.FPosition);
      if (D < FMinDistance) or (D > FMaxDistance) then Continue;
      M.Sub_004EF810(rci);
      if D < FMidDistance then
      begin
        rci.GLStates.Sub_0088F0F0(stBlend);
        rci.GLStates.Sub_0088FB78(TBlendFunction(6), TBlendFunction(7));
        rci.GLStates.Sub_0088FC8C($408, $1602);
        Color[3] := (1.0 - (FMidDistance - D) / (FMidDistance - FMinDistance)) * Color[3];
      end;
    end
    else
    begin
      if not Selected then Continue;
      M.Sub_004EF810(rci);
    end;
    glColor4fv(@Color);
    repeat
      glBegin(GL_QUADS);
      DrawGroupQuads(G, FSize, FOwner.FFrustum);
      glEnd;
    until not M.Sub_004EFAFC(rci);
  end;
end;

{ ---------------------------------------------------------------- TXPlayerZoneItem }

constructor TXPlayerZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FColorInside := Sub_004A21E8(1, 0, 0, 0);
  FColorOutside := Sub_004A21E8(1, 0, 0, 1);
  FPlayer := nil;
  FPoints := TAffineVectorList.Create;
  FPoints.FClearReleasesMemory := False;
  FSizeScale := 1.0;
end;

destructor TXPlayerZoneItem.Destroy;
begin
  FPoints.Free;
  inherited Destroy;
end;

{ ---------------------------------------------------------------- TXPlayerZonesCollection }

constructor TXPlayerZonesCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXPlayerZoneItem);
  FRayCastEnabled := True;
  FSize := 0.5;
  FOffset := 0;
  FStep := 1.0;
end;

destructor TXPlayerZonesCollection.Destroy;
begin
  inherited Destroy;
end;

function TXPlayerZonesCollection.Sub_005D8FD8(APlayer: TXPlayer): TXPlayerZoneItem;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Result := TXPlayerZoneItem(Items[I]);
    if Result.FPlayer = APlayer then Exit;
  end;
  Result := nil;
end;

function TXPlayerZonesCollection.Sub_005D9008(Index: Integer): TXPlayerZoneItem;
begin
  Result := TXPlayerZoneItem(Items[Index]);
end;

function TXPlayerZonesCollection.Sub_005D909C(APlayer: TXPlayer): TXPlayerZoneItem;
begin
  Result := Sub_005D8FD8(APlayer);
  if Result = nil then
  begin
    Result := TXPlayerZoneItem(Add);
    Result.FPlayer := APlayer;
  end;
end;

function TXPlayerZonesCollection.Sub_005D90BC: TXPlayerZoneItem;
begin
  Result := TXPlayerZoneItem(Add);
end;

procedure TXPlayerZonesCollection.Sub_005D90C8(var rci: TRenderContextInfo; Index: Integer);
var
  M: TRayCastFunction;
  Z: TXPlayerZoneItem;
  I, K, N: Integer;
  T: Single;
  H1, H2: Single;
  D, L, R, P1, P2, P3, P4, Q1, Q2: TAffineVector;
begin
  if Assigned(FOwner.FRayCast) then
    M := FOwner.FRayCast
  else
    M := FOwner.Sub_005D8454;
  Z := Sub_005D9008(Index);
  for I := 0 to Z.FPoints.FCount - 2 do
  begin
    D := Sub_004A2504(Z.FPoints.Sub_004A9D98(I + 1), Z.FPoints.Sub_004A9D98(I));
    L := Sub_004A3308(Sub_004A3C30(D, Pi / 2));
    R := Sub_004A3308(Sub_004A3C30(D, -Pi / 2));
    P1 := Sub_004A2338(Z.FPoints.Sub_004A9D98(I), Sub_004A368C(L, FSize * Z.FSizeScale));
    P2 := Sub_004A2338(Z.FPoints.Sub_004A9D98(I + 1), Sub_004A368C(L, FSize * Z.FSizeScale));
    P3 := Sub_004A2338(Z.FPoints.Sub_004A9D98(I), Sub_004A368C(R, FSize * Z.FSizeScale));
    P4 := Sub_004A2338(Z.FPoints.Sub_004A9D98(I + 1), Sub_004A368C(R, FSize * Z.FSizeScale));
    if Sub_004A7F04(P1, FOwner.FFrustum) or Sub_004A7F04(P4, FOwner.FFrustum) then
    begin
      glBegin(GL_TRIANGLE_STRIP);
      N := Ceil(Sub_004A3910(Z.FPoints.Sub_004A9D98(I + 1), Z.FPoints.Sub_004A9D98(I)) / FStep);
      for K := 0 to N do
      begin
        T := K / N;
        Q1 := Sub_004A2C00(P1, P2, T);
        T := K / N;
        Q2 := Sub_004A2C00(P3, P4, T);
        if FRayCastEnabled then
        begin
          M(Q1[0], Q1[2], H1);
          M(Q2[0], Q2[2], H2);
          H1 := H1 + FOffset;
          H2 := H2 + FOffset;
        end
        else
        begin
          H1 := FOffset;
          H2 := FOffset;
        end;
        glColor4fv(@Z.FColorOutside);
        glVertex3f(Q1[0], H1, Q1[2]);
        glColor4fv(@Z.FColorInside);
        glVertex3f(Q2[0], H2, Q2[2]);
      end;
      glEnd;
    end;
  end;
end;

procedure TXPlayerZonesCollection.Sub_005D948C(var rci: TRenderContextInfo);
var
  BDepth, BTex, BLight, BCull: Boolean;
  I: Integer;
begin
  if rci.ignoreMaterials or (Count = 0) or (Ord(rci.drawState) = 2) then Exit;
  BDepth := stDepthTest in rci.GLStates.States;
  BTex := stTexture2D in rci.GLStates.States;
  BLight := stLighting in rci.GLStates.States;
  BCull := stCullFace in rci.GLStates.States;
  rci.GLStates.Sub_0088F148(stDepthTest);
  rci.GLStates.Sub_0088F148(stTexture2D);
  rci.GLStates.Sub_0088F148(stLighting);
  rci.GLStates.Sub_0088F0F0(stCullFace);
  for I := Count - 1 downto 0 do
    Sub_005D90C8(rci, I);
  rci.GLStates.Sub_0088F0E0(stDepthTest, BDepth);
  rci.GLStates.Sub_0088F0E0(stTexture2D, BTex);
  rci.GLStates.Sub_0088F0E0(stLighting, BLight);
  rci.GLStates.Sub_0088F0E0(stCullFace, BCull);
end;

procedure TXPlayerZonesCollection.Sub_005D957C;
var
  I: Integer;
  S: TXStretchGroupCollection;
begin
  for I := Count - 1 downto 0 do
    if Sub_005D9008(I).FPlayer <> nil then
    begin
      Sub_005D9008(I).FPoints.Sub_004A96C4;
      S := Sub_005D9008(I).FPlayer.FStretchGroups;
      Sub_005D9008(I).FPoints.Sub_004A9C10(S.Member1139);
      Sub_005D9008(I).FPoints.Sub_004A9D04(S.Member1138[0], 0, S.Member1139[2]);
      Sub_005D9008(I).FPoints.Sub_004A9C10(S.Member1138);
      Sub_005D9008(I).FPoints.Sub_004A9D04(S.Member1139[0], 0, S.Member1138[2]);
      Sub_005D9008(I).FPoints.Sub_004A9C10(S.Member1139);
    end;
end;

{ ---------------------------------------------------------------- TXGroupDataViewer }

constructor TXGroupDataViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSelections := TPersistentObjectList.Create;
  FSelections.FOwnsItems := False;
  FGroupDataViewerCollection := TXGroupDataViewerCollection.Create(Self);
  FRenderCollection := TXGroupDataViewerCollection.Create(Self);
  FGroupDataViewerCollectionRenderFix := TXGroupDataViewerCollection.Create(Self);
  FGroupZonesCollection := TXGroupZonesCollection.Create(Self);
  FPlayerZonesCollection := TXPlayerZonesCollection.Create(Self);
  if PortViewers = nil then
    PortViewers := TList.Create;
  PortViewers.Add(Self);
  XGroup.PortGroupDestroyed := PortForgetGroupEverywhere;
  { byte constant 0x5D83E0 = 13 }
  FObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, TOSWObjectStyle(3)];
end;

destructor TXGroupDataViewer.Destroy;
begin
  if PortViewers <> nil then
    PortViewers.Remove(Self);
  Sub_005D8460;
  FGroupDataViewerCollection.Free;
  FRenderCollection.Free;
  FGroupDataViewerCollectionRenderFix.Free;
  FGroupZonesCollection.Free;
  FPlayerZonesCollection.Free;
  FSelections.Sub_0089E1B4;
  inherited Destroy;
end;

{ PORT: the groups given by the scripts (blinking/fading quads, zones, selections) are kept here and drawn at every
  render; the game removes them only on request or when everything is cleared (a player deleted, a map loaded), so
  a group destroyed in between (DScriptRemoveGroupByHandle) stayed in a collection and its game objects were read
  from freed memory at the next render. The original does the same; its heap kept the old contents. Every
  destroyed group leaves the viewer (XGroup.PortGroupDestroyed). }
procedure TXGroupDataViewer.PortForgetGroup(AGroup: TObject);

  procedure ForgetItems(C: TXGroupDataViewerCollection);
  var
    I: Integer;
  begin
    if C <> nil then
      for I := C.Count - 1 downto 0 do
        if Pointer(TXGroupDataViewerItem(C.Items[I]).FGroup) = Pointer(AGroup) then
          C.Delete(I);
  end;

var
  I: Integer;
begin
  if AGroup = nil then
    Exit;
  ForgetItems(FGroupDataViewerCollection);
  ForgetItems(FRenderCollection);
  ForgetItems(FGroupDataViewerCollectionRenderFix);
  if FGroupZonesCollection <> nil then
    for I := FGroupZonesCollection.Count - 1 downto 0 do
      if Pointer(TXGroupZoneItem(FGroupZonesCollection.Items[I]).FGroup) = Pointer(AGroup) then
        FGroupZonesCollection.Delete(I);
  if FSelections <> nil then
    for I := 0 to FSelections.FCount - 1 do
      while TXGroupSelectionViewer(FSelections.Sub_0089DF30(I)).FGroups.Sub_0089E038(AGroup) >= 0 do
        ;
end;

procedure TXGroupDataViewer.Sub_005D8454(X, Z: Single; var Height: Single);
begin
  Height := 0;
end;

procedure TXGroupDataViewer.Sub_005D8460;
begin
  FGroupDataViewerCollection.Clear;
  FRenderCollection.Clear;
  FGroupDataViewerCollectionRenderFix.Clear;
  FGroupZonesCollection.Clear;
  FPlayerZonesCollection.Clear;
  FSelections.Clean;
end;

procedure TXGroupDataViewer.Sub_005D84A8;
begin
  FSelections.Clean;
end;

function TXGroupDataViewer.Sub_005D84B4(APlayer: TXPlayer): TXGroupSelectionViewer;
var
  I: Integer;
begin
  Result := nil;
  FCurrentSelectionViewer := nil;
  if APlayer = nil then Exit;
  for I := FSelections.FCount - 1 downto 0 do
  begin
    Result := TXGroupSelectionViewer(FSelections.Sub_0089DF30(I));
    if APlayer = Result.FPlayer then
    begin
      FCurrentSelectionViewer := Result;
      Exit;
    end;
  end;
  Result := TXGroupSelectionViewer.Create(Self, APlayer);
  FSelections.Sub_0089DD90(Result);
  FCurrentSelectionViewer := Result;
end;

procedure TXGroupDataViewer.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  for I := 0 to FRenderCollection.Count - 1 do
    FRenderCollection.Sub_005D70EC(I).FTime := FRenderCollection.Sub_005D70EC(I).FTime + ProgressTime.deltaTime;
  for I := 0 to FGroupDataViewerCollectionRenderFix.Count - 1 do
    FGroupDataViewerCollectionRenderFix.Sub_005D70EC(I).FTime :=
      FGroupDataViewerCollectionRenderFix.Sub_005D70EC(I).FTime + ProgressTime.deltaTime;
  inherited Sub_00890850(ProgressTime);
end;

procedure TXGroupDataViewer.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  I: Integer;
  E, L: TXGroupDataViewerItem;
  MProj, MView: TMatrix;
  SA, SB, SD, SE: Byte;
  SC: Integer;
begin
  if rci.ignoreMaterials then Exit;
  if Ord(rci.drawState) = 2 then Exit;
  { drop finished blink/fade items that are no longer in the source collection }
  I := 0;
  while I < FRenderCollection.Count do
  begin
    E := FRenderCollection.Sub_005D70EC(I);
    if FGroupDataViewerCollection.Sub_005D715C(E.FGroup) < 0 then
    begin
      if (E.FBlinked and (E.FBlinkingCount < E.FTime * E.FBlinkingFreq)) or
        (E.FFade and (E.FFadeCount < E.FTime * E.FFadeFreq)) or
        (not E.FBlinked and not E.FFade) then
        FRenderCollection.Delete(I)
      else
        Inc(I);
    end
    else
      Inc(I);
  end;
  for I := 0 to FGroupDataViewerCollection.Count - 1 do
  begin
    L := FGroupDataViewerCollection.Sub_005D70EC(I);
    E := FRenderCollection.Sub_005D7114(L.FGroup);
    if E <> nil then
    begin
      if (L.FFade <> E.FFade) or (L.FBlinked <> E.FBlinked) then E.Assign(L);
    end
    else
      FRenderCollection.Sub_005D7064.Assign(FGroupDataViewerCollection.Sub_005D70EC(I));
  end;
  if (FPlayerZonesCollection.Count <= 0) and (FGroupZonesCollection.Count <= 0) and
    (FRenderCollection.Count <= 0) and (FGroupDataViewerCollectionRenderFix.Count <= 0) and
    (FSelections.FCount <= 0) then Exit;
  if Ord(rci.drawState) = 3 then
  begin
    glGetFloatv(GL_PROJECTION_MATRIX, @MProj);
    glGetFloatv(GL_MODELVIEW_MATRIX, @MView);
    FFrustum := Sub_004A7D00(Sub_004A405C(MView, MProj));
    FFrustum.pNear := Sub_004A357C(rci.rcci.frustum.pFar);
    FFrustum.pNear[3] := -FFrustum.pNear[3];
  end
  else
    FFrustum := rci.rcci.frustum;
  TXShadowMap(FParent).Sub_0081EAA8(rci, SA, SB, SC, SD, SE);
  if osIgnoreDepthBuffer in FObjectStyle then rci.GLStates.Sub_0088F148(stDepthTest);
  for I := FSelections.FCount - 1 downto 0 do
    TXGroupSelectionViewer(FSelections.Sub_0089DF30(I)).Sub_005D8A10(rci);
  FPlayerZonesCollection.Sub_005D948C(rci);
  FGroupZonesCollection.Sub_005D7AA8(rci);
  FRenderCollection.Sub_005D71A0(rci);
  FGroupDataViewerCollectionRenderFix.Sub_005D71A0(rci);
  if osIgnoreDepthBuffer in FObjectStyle then rci.GLStates.Sub_0088F0F0(stDepthTest);
  rci.GLStates.Sub_0088F7BC;
  TXShadowMap(FParent).Sub_0081EBA4(rci, SA, SB, SC, SD, SE);
end;

end.

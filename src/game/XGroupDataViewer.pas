unit XGroupDataViewer;

interface

uses OSWMisc, Classes, Math, OSWCadencer, OSWContext, OSWGeometry, OSWPersistentClasses, OSWScene, OSWState, OSWTexture,
  OSWVectorLists, OSWXOpenGL, XGameObject, XGroup, XMaterialLibraryInterface, XPlayer, XStretchBrush;

const
  GLQuads = $0007;
  GLTriangleStrip = $0005;
  GLTriangleFan = $0006;

type
  TXGroupDataViewer = class;
  TXGroupSelectionViewer = class;
  TXPlayerZonesCollection = class;
  TRayCastFunction = procedure(const x, y: Single; var z: Single) of object;

  TXGroupDataViewerItem = class(TCollectionItem) // @size $38
  public
    FGroup: TXGroup; // @offset $0C
    FMaterialIndex: Integer; // @offset $10
    FBlinked: Boolean; // @offset $14
    FBlinkingCount: Integer; // @offset $18
    FBlinkingFrequency: Single; // @offset $1C
    FHighlighted: Boolean; // @offset $20
    FFade: Boolean; // @offset $21
    FFadeCount: Integer; // @offset $24
    FFadeFrequency: Single; // @offset $28
    FSelectable: Boolean; // @offset $2C
    FElapsedTime: Single; // @offset $30
    FSize: Single; // @offset $34
    constructor Create(Collection: TCollection); override; // @addr $5D6F14 @slot $1C
    destructor Destroy; override; // @addr $5D6F50
    procedure Assign(Source: TPersistent); override; // @addr $5D6F78 @slot $08
    procedure PrepareData; // @addr $5D6FDC
  published
    property Group: TXGroup read FGroup write FGroup;
    property LibMaterialIndex: Integer read FMaterialIndex write FMaterialIndex;
    property Blinked: Boolean read FBlinked write FBlinked;
    property BlinkingCount: Integer read FBlinkingCount write FBlinkingCount;
    property BlinkingFreq: Single read FBlinkingFrequency write FBlinkingFrequency;
    property BlinkingHold: Boolean read FHighlighted write FHighlighted;
    property Fade: Boolean read FFade write FFade;
    property FadeCount: Integer read FFadeCount write FFadeCount;
    property FadeFreq: Single read FFadeFrequency write FFadeFrequency;
    property FadeHold: Boolean read FSelectable write FSelectable;
    property Time: Single read FElapsedTime write FElapsedTime;
    property Size: Single read FSize write FSize;
  end;

  TXGroupDataViewerCollection = class(TCollection) // @size $1C
  public
    FOwner: TXGroupDataViewer; // @offset $18
    procedure DoRender(var RCI: TRenderContextInfo); // @addr $5D71A0
    constructor Create(AOwner: TXGroupDataViewer); // @addr $5D7024
    function AddGroupDataViewerItem: TXGroupDataViewerItem; // @addr $5D7064
    procedure DeleteGroup(Group: TXGroup); // @addr $5D70D0
    function GetGroupDataViewerItem(Index: Integer): TXGroupDataViewerItem; // @addr $5D70EC
    function GetGroupDataViewerItemByGroup(Group: TXGroup): TXGroupDataViewerItem; // @addr $5D7114
    function GetGroupDataViewerItemIndexByGroup(Group: TXGroup): Integer; // @addr $5D715C
  end;

  TXGroupZoneItem = class(TCollectionItem) // @size $18
  public
    FMaterialIndex: Integer; // @offset $0C
    FSize: Single; // @offset $10
    FGroup: TXGroup; // @offset $14
    constructor Create(Collection: TCollection); override; // @addr $5D765C @slot $1C
    destructor Destroy; override; // @addr $5D7694
  end;

  TXGroupSelectionViewer = class(TObject) // @size $2C
  public
    FGroups: TPersistentObjectList; // @offset $04
    FPlayer: TXPlayer; // @offset $08
    FOwner: TXGroupDataViewer; // @offset $0C
    FEnabled: Boolean; // @offset $10
    FMaterialIndex: Integer; // @offset $14
    FSize: Single; // @offset $18
    FMinDistance: Single; // @offset $1C
    FMidDistance: Single; // @offset $20
    FMaxDistance: Single; // @offset $24
    FAutoDestroy: Boolean; // @offset $28
    procedure DoRender(var RCI: TRenderContextInfo); // @addr $5D8A10
    constructor Create(AOwner: TXGroupDataViewer; Player: TXPlayer); // @addr $5D88CC
    destructor Destroy; override; // @addr $5D8930
    procedure AddGroup(Group: TXGroup); // @addr $5D8970
    procedure DeleteGroup(Group: TXGroup); // @addr $5D89A0
    function GroupIndex(Group: TXGroup): Integer; // @addr $5D89AC
    procedure Clear; // @addr $5D89B8
    procedure ApplyProperties; // @addr $5D89C4
    function GetGroupByIndex(Index: Integer): TXGroup; // @unbound
    function GetGroupsCount: Integer; // @unbound
  end;

  TXGroupZonesCollection = class(TCollection) // @size $60
  public
    FOwner: TXGroupDataViewer; // @offset $18
    FBorderRayCastEnabled: Boolean; // @offset $1C
    FOuterColor: TVector; // @offset $20
    FInnerColor: TVector; // @offset $30
    FCurrentGroupDataViewerSelectionBorderSize: Single; // @offset $40
    FCurrentGroupDataViewerSelectionBorderOffset: Single; // @offset $44
    FCurrentGroupDataViewerSelectionBorderTouchLength: Single; // @offset $48
    FCurrentGroupDataViewerSelectionBorderTouchEmptyLength: Single; // @offset $4C
    FCurrentGroupDataViewerSelectionBorderTouchEnabled: Boolean; // @offset $50
    FCurrentGroupDataViewerSelectionBorderAngleStep: Single; // @offset $54
    FZoneCenters: TAffineVectorList; // @offset $58
    FBoundaryArcs: TAffineVectorList; // @offset $5C
    procedure DoRender(var RCI: TRenderContextInfo); // @addr $5D7AA8
    constructor Create(AOwner: TXGroupDataViewer); // @addr $5D76BC
    destructor Destroy; override; // @addr $5D7798
    function Add(Group: TXGroup): TXGroupZoneItem; // @addr $5D77D0
    function GetZoneByGroup(Group: TXGroup): TXGroupZoneItem; // @addr $5D7808
    function GetZoneByIndex(Index: Integer): TXGroupZoneItem; // @addr $5D7838
  end;

  TXGroupDataViewer = class(TOSWBaseSceneObject) // @size $15C
  public
    FPlayerSelections: TPersistentObjectList; // @offset $A0
    FGroups: TXGroupDataViewerCollection; // @offset $A4
    FTransientGroups: TXGroupDataViewerCollection; // @offset $A8
    FFixedGroups: TXGroupDataViewerCollection; // @offset $AC
    FMaterialLibrary: TXMaterialLibraryInterface; // @offset $B0
    FGroupZones: TXGroupZonesCollection; // @offset $B4
    FPlayerZones: TXPlayerZonesCollection; // @offset $B8
    FOnMeasureGround: TRayCastFunction; // @offset $C0
    FGroupDataViewerMaterialIndex: Integer; // @offset $C8
    FGroupDataViewerBlinked: Boolean; // @offset $CC
    FGroupDataViewerBlinkingCount: Integer; // @offset $D0
    FGroupDataViewerBlinkingFreq: Single; // @offset $D4
    FGroupDataViewerFade: Boolean; // @offset $D8
    FGroupDataViewerFadeCount: Integer; // @offset $DC
    FGroupDataViewerFadeFreq: Single; // @offset $E0
    FGroupDataViewerSize: Single; // @offset $E4
    FGroupDataViewerMinDistance: Single; // @offset $E8
    FGroupDataViewerMidDistance: Single; // @offset $EC
    FGroupDataViewerMaxDistance: Single; // @offset $F0
    FGroupDataViewerAutoDestroy: Boolean; // @offset $F4
    FCurrentSelection: TXGroupSelectionViewer; // @offset $F8
    FClipPlanes: TFrustum; // @offset $FC
    procedure Clear; // @addr $5D8460
    procedure ClearSelections; // @addr $5D84A8
    constructor Create(AOwner: TComponent); override; // @addr $5D831C @slot $2C
    destructor Destroy; override; // @addr $5D83E4
    procedure DefaultGetLineNode(const X, Z: Single; var Height: Single); // @addr $5D8454
    function SetSelectionViewer(Player: TXPlayer): TXGroupSelectionViewer; // @addr $5D84B4
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5D8528 @slot $30
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5D85C0 @slot $98
  published
    property Visible;
    property GroupDataViewerCollection: TXGroupDataViewerCollection read FGroups;
    property GroupDataViewerCollectionRenderFix: TXGroupDataViewerCollection read FFixedGroups;
    property MaterialLibrary: TXMaterialLibraryInterface read FMaterialLibrary write FMaterialLibrary;
    property GroupZonesCollection: TXGroupZonesCollection read FGroupZones;
    property PlayerZonesCollection: TXPlayerZonesCollection read FPlayerZones;
    property RayCast: TRayCastFunction read FOnMeasureGround write FOnMeasureGround;
    property CurrentLibMaterialIndex: Integer read FGroupDataViewerMaterialIndex write FGroupDataViewerMaterialIndex;
    property CurrentBlinked: Boolean read FGroupDataViewerBlinked write FGroupDataViewerBlinked;
    property CurrentBlinkingCount: Integer read FGroupDataViewerBlinkingCount write FGroupDataViewerBlinkingCount;
    property CurrentBlinkingFreq: Single read FGroupDataViewerBlinkingFreq write FGroupDataViewerBlinkingFreq;
    property CurrentFade: Boolean read FGroupDataViewerFade write FGroupDataViewerFade;
    property CurrentFadeCount: Integer read FGroupDataViewerFadeCount write FGroupDataViewerFadeCount;
    property CurrentFadeFreq: Single read FGroupDataViewerFadeFreq write FGroupDataViewerFadeFreq;
    property CurrentSize: Single read FGroupDataViewerSize write FGroupDataViewerSize;
    property CurrentMinDistance: Single read FGroupDataViewerMinDistance write FGroupDataViewerMinDistance;
    property CurrentMidDistance: Single read FGroupDataViewerMidDistance write FGroupDataViewerMidDistance;
    property CurrentMaxDistance: Single read FGroupDataViewerMaxDistance write FGroupDataViewerMaxDistance;
    property CurrentAutoDestroy: Boolean read FGroupDataViewerAutoDestroy write FGroupDataViewerAutoDestroy;
    property CurrentSelectionViewer: TXGroupSelectionViewer read FCurrentSelection write FCurrentSelection;
  end;

  TXPlayerZoneItem = class(TCollectionItem) // @size $38
  public
    FPlayer: TXPlayer; // @offset $0C
    FOuterColor: TVector; // @offset $10
    FInnerColor: TVector; // @offset $20
    FVertices: TAffineVectorList; // @offset $30
    FWidthScale: Single; // @offset $34
    constructor Create(Collection: TCollection); override; // @addr $5D8F04 @slot $1C
    destructor Destroy; override; // @addr $5D8FA8
  end;

  TXPlayerZonesCollection = class(TCollection) // @size $2C
  public
    FOwner: TXGroupDataViewer; // @offset $18
    FBorderRayCastEnabled: Boolean; // @offset $1C
    FBorderWidth: Single; // @offset $20
    FBorderOffset: Single; // @offset $24
    FSampleStep: Single; // @offset $28
    procedure DoRenderPlayer(var RCI: TRenderContextInfo; Index: Integer); // @addr $5D90C8
    procedure DoRender(var RCI: TRenderContextInfo); // @addr $5D948C
    procedure BuildRestrictPointList; // @addr $5D957C
    function GetZoneByPlayer(Player: TXPlayer): TXPlayerZoneItem; // @addr $5D8FD8
    function GetZoneByIndex(Index: Integer): TXPlayerZoneItem; // @addr $5D9008
    constructor Create(AOwner: TXGroupDataViewer); // @addr $5D901C
    destructor Destroy; override; // @addr $5D9074
    function Add(Player: TXPlayer): TXPlayerZoneItem; // @addr $5D909C
    function AddZone: TXPlayerZoneItem; // @addr $5D90BC
  end;

implementation

uses XMisc, XShadowMap, XLightShader, XMath, OSWOpenGL;

{ @routine $5D6F14 TXGroupDataViewerItem_Create }
constructor TXGroupDataViewerItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  PrepareData;
end;
{ @end $5D6F14 }

{ @routine $5D6F50 TXGroupDataViewerItem_Destroy }
destructor TXGroupDataViewerItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $5D6F50 }

{ @routine $5D6F78 TXGroupDataViewerItem_Assign }
procedure TXGroupDataViewerItem.Assign(Source: TPersistent);
begin
  if Source is TXGroupDataViewerItem then
    with TXGroupDataViewerItem(Source) do
    begin
      Self.FGroup := FGroup;
      Self.FMaterialIndex := FMaterialIndex;
      Self.FBlinked := FBlinked;
      Self.FBlinkingCount := FBlinkingCount;
      Self.FBlinkingFrequency := FBlinkingFrequency;
      Self.FHighlighted := FHighlighted;
      Self.FFade := FFade;
      Self.FFadeCount := FFadeCount;
      Self.FFadeFrequency := FFadeFrequency;
      Self.FSelectable := FSelectable;
      Self.FElapsedTime := FElapsedTime;
      Self.FSize := FSize;
    end;
end;
{ @end $5D6F78 }

{ @routine $5D6FDC TXGroupDataViewerItem_PrepareData }
procedure TXGroupDataViewerItem.PrepareData;
begin
  FGroup := nil;
  FMaterialIndex := -1;
  FBlinked := False;
  FBlinkingCount := 3;
  FBlinkingFrequency := 1;
  FHighlighted := False;
  FFade := False;
  FFadeCount := 3;
  FFadeFrequency := 1;
  FSelectable := False;
  FElapsedTime := 0;
  FSize := 1;
end;
{ @end $5D6FDC }

{ @routine $5D7024 TXGroupDataViewerCollection_Create }
constructor TXGroupDataViewerCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXGroupDataViewerItem);
end;
{ @end $5D7024 }

{ @routine $5D7064 TXGroupDataViewerCollection_AddGroupDataViewerItem }
function TXGroupDataViewerCollection.AddGroupDataViewerItem: TXGroupDataViewerItem;
begin
  Result := TXGroupDataViewerItem(inherited Add);
  Result.FMaterialIndex := FOwner.FGroupDataViewerMaterialIndex;
  Result.FBlinked := FOwner.FGroupDataViewerBlinked;
  Result.FBlinkingCount := FOwner.FGroupDataViewerBlinkingCount;
  Result.FBlinkingFrequency := FOwner.FGroupDataViewerBlinkingFreq;
  Result.FFade := FOwner.FGroupDataViewerFade;
  Result.FFadeCount := FOwner.FGroupDataViewerFadeCount;
  Result.FFadeFrequency := FOwner.FGroupDataViewerFadeFreq;
  Result.FSize := FOwner.FGroupDataViewerSize;
end;
{ @end $5D7064 }

{ @routine $5D70D0 TXGroupDataViewerCollection_DeleteGroup }
procedure TXGroupDataViewerCollection.DeleteGroup(Group: TXGroup);
var
  Index: Integer;
begin
  Index := GetGroupDataViewerItemIndexByGroup(Group);
  if Index >= 0 then Delete(Index);
end;
{ @end $5D70D0 }

{ @routine $5D70EC TXGroupDataViewerCollection_GetGroupDataViewerItem }
function TXGroupDataViewerCollection.GetGroupDataViewerItem(Index: Integer): TXGroupDataViewerItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXGroupDataViewerItem(Items[Index])
  else Result := nil;
end;
{ @end $5D70EC }

{ @routine $5D7114 TXGroupDataViewerCollection_GetGroupDataViewerItemByGroup }
function TXGroupDataViewerCollection.GetGroupDataViewerItemByGroup(Group: TXGroup): TXGroupDataViewerItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if GetGroupDataViewerItem(I).FGroup = Group then
    begin
      Result := GetGroupDataViewerItem(I);
      Exit;
    end;
end;
{ @end $5D7114 }

{ @routine $5D715C TXGroupDataViewerCollection_GetGroupDataViewerItemIndexByGroup }
function TXGroupDataViewerCollection.GetGroupDataViewerItemIndexByGroup(Group: TXGroup): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if GetGroupDataViewerItem(I).FGroup = Group then
    begin
      Result := I;
      Exit;
    end;
end;
{ @end $5D715C }

{ @routine $5D71A0 TXGroupDataViewerCollection_DoRender }
procedure TXGroupDataViewerCollection.DoRender(var RCI: TRenderContextInfo);
var
  Index, UnitIndex: Integer;
  Item: TXGroupDataViewerItem;
  LibMaterial: TOSWLibMaterial;
  Material: TOSWMaterial;
  Position, Direction, ForwardStep, LeftStep, RightStep, A, B, C, D: TAffineVector;
  Color: TVector;
  Size: Single;
begin
  for Index := 0 to Count - 1 do
  begin
    Item := GetGroupDataViewerItem(Index);
    if (FOwner <> nil) and (Item.FGroup <> nil) then
    begin
      if ((not Item.FBlinked and not Item.FFade) or
         (Item.FBlinked and (Item.FBlinkingCount > Item.FElapsedTime * Item.FBlinkingFrequency) and
          (Frac(Item.FElapsedTime * Item.FBlinkingFrequency) < 0.5)) or
         (Item.FFade and (Item.FFadeCount > Item.FElapsedTime * Item.FFadeFrequency))) then
        if (FOwner.FMaterialLibrary <> nil) and (Item.FMaterialIndex >= 0) and
          (FOwner.FMaterialLibrary.GetCountMaterials > Item.FMaterialIndex) then
        begin
          LibMaterial := FOwner.FMaterialLibrary.MaterialLibrary.Materials.GetItems(Item.FMaterialIndex);
          Material := LibMaterial.Material;
          Material.Apply(RCI);
          if Item.FFade then
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
            RCI.States.SetGLColorMaterial($408, $1602);
            if Material.LibMaterial <> nil then
              Color := Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
            else
              Color := Material.FrontProperties.Diffuse.Channels;
            if Frac(Item.FElapsedTime * Item.FFadeFrequency) < 0.5 then
              Color[3] := OSWGeometry.Lerp(0, 1, Frac(Item.FElapsedTime * Item.FFadeFrequency) * 2)
            else
              Color[3] := OSWGeometry.Lerp(1, 0, (Frac(Item.FElapsedTime * Item.FFadeFrequency) - 0.5) * 2);
            glColor4fv(@Color);
          end;
          repeat
            glBegin(GLQuads);
            for UnitIndex := 0 to Item.FGroup.GetCountGameObjects - 1 do
            begin
              Position := TXGameObject(Item.FGroup.GetGameObject(UnitIndex)).FPosition.AsAffineVector;
              if IsPointClipped(Position, FOwner.FClipPlanes) then
              begin
                if (Item.FSize > 0) or not TXGameObject(Item.FGroup.GetGameObject(UnitIndex)).FObjectData.FSelection.FEnabled then
                  Size := Item.FSize
                else
                  Size := 2 * TXGameObject(Item.FGroup.GetGameObject(UnitIndex)).FObjectData.FSelection.FSelectionSize *
                    TXGameObject(Item.FGroup.GetGameObject(UnitIndex)).FScale.FCoords[0];
                Direction := TXGameObject(Item.FGroup.GetGameObject(UnitIndex)).GetVirtualDirectionTransformed;
                ForwardStep := VectorScale(Direction, 0.5 * Size);
                LeftStep := VectorScale(VectorRotateAroundY(Direction, Pi / 2), 0.5 * Size);
                RightStep := VectorScale(VectorRotateAroundY(Direction, -Pi / 2), 0.5 * Size);
                A := VectorAdd(VectorSubtract(Position, ForwardStep), LeftStep);
                B := VectorAdd(VectorAdd(Position, ForwardStep), LeftStep);
                C := VectorAdd(VectorAdd(Position, ForwardStep), RightStep);
                D := VectorAdd(VectorSubtract(Position, ForwardStep), RightStep);
                xglTexCoord2f(0, 0);
                glVertex3fv(@A);
                xglTexCoord2f(0, 1);
                glVertex3fv(@B);
                xglTexCoord2f(1, 1);
                glVertex3fv(@C);
                xglTexCoord2f(1, 0);
                glVertex3fv(@D);
              end;
            end;
            glEnd;
          until not Material.UnApply(RCI);
        end;
    end;
  end;
end;
{ @end $5D71A0 }

{ @routine $5D765C TXGroupZoneItem_Create }
constructor TXGroupZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;
{ @end $5D765C }

{ @routine $5D7694 TXGroupZoneItem_Destroy }
destructor TXGroupZoneItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $5D7694 }

{ @routine $5D76BC TXGroupZonesCollection_Create }
constructor TXGroupZonesCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXGroupZoneItem);
  FBorderRayCastEnabled := True;
  FOuterColor := VectorMake(1, 0, 0, 0);
  FInnerColor := VectorMake(1, 0, 0, 1);
  FCurrentGroupDataViewerSelectionBorderSize := 0.5;
  FCurrentGroupDataViewerSelectionBorderOffset := 0;
  FCurrentGroupDataViewerSelectionBorderTouchLength := 1;
  FCurrentGroupDataViewerSelectionBorderTouchEmptyLength := 0.5;
  FCurrentGroupDataViewerSelectionBorderTouchEnabled := False;
  FCurrentGroupDataViewerSelectionBorderAngleStep := Pi * 15 / 180;
  FZoneCenters := TAffineVectorList.Create;
  FZoneCenters.ReleaseOnClear := False;
  FBoundaryArcs := TAffineVectorList.Create;
  FBoundaryArcs.ReleaseOnClear := False;
end;
{ @end $5D76BC }

{ @routine $5D7798 TXGroupZonesCollection_Destroy }
destructor TXGroupZonesCollection.Destroy;
begin
  FZoneCenters.Free;
  FBoundaryArcs.Free;
  inherited Destroy;
end;
{ @end $5D7798 }

{ @routine $5D77D0 TXGroupZonesCollection_Add }
function TXGroupZonesCollection.Add(Group: TXGroup): TXGroupZoneItem;
begin
  Result := GetZoneByGroup(Group);
  if Result = nil then
  begin
    Result := TXGroupZoneItem(inherited Add);
    Result.FGroup := Group;
  end;
  Result.FMaterialIndex := FOwner.FGroupDataViewerMaterialIndex;
  Result.FSize := FOwner.FGroupDataViewerSize;
end;
{ @end $5D77D0 }

{ @routine $5D7808 TXGroupZonesCollection_GetZoneByGroup }
function TXGroupZonesCollection.GetZoneByGroup(Group: TXGroup): TXGroupZoneItem;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Result := TXGroupZoneItem(Items[I]);
    if Result.FGroup = Group then Exit;
  end;
  Result := nil;
end;
{ @end $5D7808 }

{ @routine $5D7838 TXGroupZonesCollection_GetZoneByIndex }
function TXGroupZonesCollection.GetZoneByIndex(Index: Integer): TXGroupZoneItem;
begin
  Result := TXGroupZoneItem(Items[Index]);
end;
{ @end $5D7838 }

{ @routine $5D7AA8 TXGroupZonesCollection_DoRender }
procedure TXGroupZonesCollection.DoRender(var RCI: TRenderContextInfo);
var
  MeasureGround: TRayCastFunction;
  I: Integer;
  CenterX, CenterZ, Height, Radius, FirstAngle, LastAngle, Angle: Single;
  UnreferencedArcLocals: array[0..15] of Byte;
  Segments: Integer;
  DepthEnabled, TextureEnabled, LightingEnabled: Boolean;
  J, TouchCount: Integer;

  // @nested $5D784C DrawArc
  procedure DrawArc(CenterX, CenterZ, Radius, FirstAngle, LastAngle: Single; Segments: Integer); // @addr $5D784C
  var
    I: Integer;
    Angle, Height: Single;
  begin
    glBegin(GLTriangleStrip);
    for I := 0 to Segments do
    begin
      Angle := OSWGeometry.Lerp(FirstAngle, LastAngle, I / Segments);
      if FBorderRayCastEnabled then
      begin
        MeasureGround(Cos(Angle) * Radius + CenterX, Sin(Angle) * Radius + CenterZ, Height);
        Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
      end
      else Height := FCurrentGroupDataViewerSelectionBorderOffset;
      glColor4fv(@FInnerColor);
      glVertex3f(Cos(Angle) * Radius + CenterX, Height, Sin(Angle) * Radius + CenterZ);
      glColor4fv(@FOuterColor);
      glVertex3f(Cos(Angle) * (Radius - FCurrentGroupDataViewerSelectionBorderSize) + CenterX,
        Height, Sin(Angle) * (Radius - FCurrentGroupDataViewerSelectionBorderSize) + CenterZ);
    end;
    for I := 0 to Segments do
    begin
      Angle := OSWGeometry.Lerp(FirstAngle, LastAngle, I / Segments);
      if FBorderRayCastEnabled then
      begin
        MeasureGround(Cos(Angle) * Radius + CenterX, Sin(Angle) * Radius + CenterZ, Height);
        Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
      end
      else Height := FCurrentGroupDataViewerSelectionBorderOffset;
      glColor4fv(@FInnerColor);
      glVertex3f(Cos(Angle) * Radius + CenterX, Height, Sin(Angle) * Radius + CenterZ);
      glColor4fv(@FOuterColor);
      glVertex3f(Cos(Angle) * (Radius + FCurrentGroupDataViewerSelectionBorderSize) + CenterX,
        Height, Sin(Angle) * (Radius + FCurrentGroupDataViewerSelectionBorderSize) + CenterZ);
    end;
    glEnd;
  end;

begin
  if RCI.IgnoreMaterials then Exit;
  if Assigned(FOwner.FOnMeasureGround) then MeasureGround := FOwner.FOnMeasureGround
  else MeasureGround := FOwner.DefaultGetLineNode;
  FZoneCenters.Clear;
  for I := Count - 1 downto 0 do
  begin
    if GetZoneByIndex(I).FGroup.Flagman <> nil then
      FZoneCenters.Add(GetZoneByIndex(I).FGroup.Flagman.FPosition.FCoords[0],
        GetZoneByIndex(I).FGroup.Flagman.FPosition.FCoords[2], GetZoneByIndex(I).FSize)
    else
      FZoneCenters.Add(GetZoneByIndex(I).FGroup.Position[0], GetZoneByIndex(I).FGroup.Position[2], GetZoneByIndex(I).FSize);
  end;
  MakeContourOfCircleListExt(FZoneCenters, FBoundaryArcs);
  DepthEnabled := stDepthTest in RCI.States.EnabledStates;
  TextureEnabled := stTexture2D in RCI.States.EnabledStates;
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  RCI.States.UnSetGLState(stDepthTest);
  RCI.States.UnSetGLState(stTexture2D);
  RCI.States.UnSetGLState(stLighting);
  for I := 0 to FBoundaryArcs.Count div 2 - 1 do
  begin
    CenterX := FBoundaryArcs[2 * I + 0][0];
    CenterZ := FBoundaryArcs[2 * I + 0][1];
    Radius := FBoundaryArcs[2 * I + 0][2];
    FirstAngle := FBoundaryArcs[2 * I + 1][0];
    LastAngle := FBoundaryArcs[2 * I + 1][1];
    if FirstAngle > LastAngle then FirstAngle := FirstAngle - 2 * Pi;
    if not FCurrentGroupDataViewerSelectionBorderTouchEnabled then
    begin
      Segments := Round((LastAngle - FirstAngle) / FCurrentGroupDataViewerSelectionBorderAngleStep + 1);
      glBegin(GLTriangleStrip);
      for J := 0 to Segments do
      begin
        Angle := OSWGeometry.Lerp(FirstAngle, LastAngle, J / Segments);
        if FBorderRayCastEnabled then
        begin
          MeasureGround(Cos(Angle) * Radius + CenterX, Sin(Angle) * Radius + CenterZ, Height);
          Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
        end
        else Height := FCurrentGroupDataViewerSelectionBorderOffset;
        glColor4fv(@FInnerColor);
        glVertex3f(Cos(Angle) * Radius + CenterX, Height, Sin(Angle) * Radius + CenterZ);
        glColor4fv(@FOuterColor);
        glVertex3f(Cos(Angle) * (Radius - FCurrentGroupDataViewerSelectionBorderSize) + CenterX,
          Height, Sin(Angle) * (Radius - FCurrentGroupDataViewerSelectionBorderSize) + CenterZ);
      end;
      glEnd;
      glBegin(GLTriangleStrip);
      for J := 0 to Segments do
      begin
        Angle := OSWGeometry.Lerp(FirstAngle, LastAngle, J / Segments);
        if FBorderRayCastEnabled then
        begin
          MeasureGround(Cos(Angle) * Radius + CenterX, Sin(Angle) * Radius + CenterZ, Height);
          Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
        end
        else Height := FCurrentGroupDataViewerSelectionBorderOffset;
        glColor4fv(@FInnerColor);
        glVertex3f(Cos(Angle) * Radius + CenterX, Height, Sin(Angle) * Radius + CenterZ);
        glColor4fv(@FOuterColor);
        glVertex3f(Cos(Angle) * (Radius + FCurrentGroupDataViewerSelectionBorderSize) + CenterX,
          Height, Sin(Angle) * (Radius + FCurrentGroupDataViewerSelectionBorderSize) + CenterZ);
      end;
      glEnd;
      Segments := Round(Pi / FCurrentGroupDataViewerSelectionBorderAngleStep + 1);
      glBegin(GLTriangleFan);
      if FBorderRayCastEnabled then
      begin
        MeasureGround(Cos(LastAngle) * Radius + CenterX, Sin(LastAngle) * Radius + CenterZ, Height);
        Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
      end
      else Height := FCurrentGroupDataViewerSelectionBorderOffset;
      glColor4fv(@FInnerColor);
      glVertex3f(Cos(LastAngle) * Radius + CenterX, Height, Sin(LastAngle) * Radius + CenterZ);
      for J := 0 to Segments do
      begin
        Angle := OSWGeometry.Lerp(LastAngle, LastAngle + Pi, J / Segments);
        glColor4fv(@FOuterColor);
        glVertex3f((Cos(LastAngle) * Radius + CenterX) + Cos(Angle) * FCurrentGroupDataViewerSelectionBorderSize,
          Height, (Sin(LastAngle) * Radius + CenterZ) + Sin(Angle) * FCurrentGroupDataViewerSelectionBorderSize);
      end;
      glEnd;
      glBegin(GLTriangleFan);
      if FBorderRayCastEnabled then
      begin
        MeasureGround(Cos(FirstAngle) * Radius + CenterX, Sin(FirstAngle) * Radius + CenterZ, Height);
        Height := Height + FCurrentGroupDataViewerSelectionBorderOffset;
      end
      else Height := FCurrentGroupDataViewerSelectionBorderOffset;
      glColor4fv(@FInnerColor);
      glVertex3f(Cos(FirstAngle) * Radius + CenterX, Height, Sin(FirstAngle) * Radius + CenterZ);
      for J := 0 to Segments do
      begin
        Angle := OSWGeometry.Lerp(FirstAngle - Pi, FirstAngle + Pi, J / Segments);
        glColor4fv(@FOuterColor);
        glVertex3f((Cos(FirstAngle) * Radius + CenterX) + Cos(Angle) * FCurrentGroupDataViewerSelectionBorderSize,
          Height, (Sin(FirstAngle) * Radius + CenterZ) + Sin(Angle) * FCurrentGroupDataViewerSelectionBorderSize);
      end;
      glEnd;
    end
    else
    begin
      TouchCount := Round((LastAngle - FirstAngle) /
        ((FCurrentGroupDataViewerSelectionBorderTouchLength + FCurrentGroupDataViewerSelectionBorderTouchEmptyLength) / Radius));
      Angle := FirstAngle;
      for J := 0 to TouchCount - 1 do
      begin
        DrawArc(CenterX, CenterZ, Radius, Angle, Angle + FCurrentGroupDataViewerSelectionBorderTouchLength / Radius,
          Round(FCurrentGroupDataViewerSelectionBorderTouchLength /
          Radius / FCurrentGroupDataViewerSelectionBorderAngleStep));
        Angle := Angle + (FCurrentGroupDataViewerSelectionBorderTouchLength +
          FCurrentGroupDataViewerSelectionBorderTouchEmptyLength) / Radius;
      end;
    end;
  end;
  if DepthEnabled then RCI.States.SetGLState(stDepthTest);
  if TextureEnabled then RCI.States.SetGLState(stTexture2D);
  if LightingEnabled then RCI.States.SetGLState(stLighting);
end;
{ @end $5D7AA8 }

{ @routine $5D831C TXGroupDataViewer_Create }
constructor TXGroupDataViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FPlayerSelections := TPersistentObjectList.Create;
  FPlayerSelections.ReleaseStorageOnClear := False;
  FGroups := TXGroupDataViewerCollection.Create(Self);
  FTransientGroups := TXGroupDataViewerCollection.Create(Self);
  FFixedGroups := TXGroupDataViewerCollection.Create(Self);
  FGroupZones := TXGroupZonesCollection.Create(Self);
  FPlayerZones := TXPlayerZonesCollection.Create(Self);
  ObjectStyle := [osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling];
end;
{ @end $5D831C }

{ @routine $5D83E4 TXGroupDataViewer_Destroy }
destructor TXGroupDataViewer.Destroy;
begin
  Clear;
  FGroups.Free;
  FTransientGroups.Free;
  FFixedGroups.Free;
  FGroupZones.Free;
  FPlayerZones.Free;
  FPlayerSelections.CleanFree;
  inherited Destroy;
end;
{ @end $5D83E4 }

{ @routine $5D8454 TXGroupDataViewer_DefaultGetLineNode }
procedure TXGroupDataViewer.DefaultGetLineNode(const X, Z: Single; var Height: Single);
begin
  Height := 0;
end;
{ @end $5D8454 }

{ @routine $5D8460 TXGroupDataViewer_Clear }
procedure TXGroupDataViewer.Clear;
begin
  FGroups.Clear;
  FTransientGroups.Clear;
  FFixedGroups.Clear;
  FGroupZones.Clear;
  FPlayerZones.Clear;
  FPlayerSelections.Clean;
end;
{ @end $5D8460 }

{ @routine $5D84A8 TXGroupDataViewer_ClearSelections }
procedure TXGroupDataViewer.ClearSelections;
begin
  FPlayerSelections.Clean;
end;
{ @end $5D84A8 }

{ @routine $5D84B4 TXGroupDataViewer_SetSelectionViewer }
function TXGroupDataViewer.SetSelectionViewer(Player: TXPlayer): TXGroupSelectionViewer;
var
  I: Integer;
begin
  Result := nil;
  FCurrentSelection := nil;
  if Player = nil then Exit;
  for I := FPlayerSelections.Count - 1 downto 0 do
  begin
    Result := TXGroupSelectionViewer(FPlayerSelections.Items[I]);
    if Result.FPlayer = Player then
    begin
      FCurrentSelection := Result;
      Exit;
    end;
  end;
  Result := TXGroupSelectionViewer.Create(Self, Player);
  FPlayerSelections.Add(Result);
  FCurrentSelection := Result;
end;
{ @end $5D84B4 }

{ @routine $5D8528 TXGroupDataViewer_DoProgress }
procedure TXGroupDataViewer.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  for I := 0 to FTransientGroups.Count - 1 do
    FTransientGroups.GetGroupDataViewerItem(I).FElapsedTime := FTransientGroups.GetGroupDataViewerItem(I).FElapsedTime + Times.DeltaTime;
  for I := 0 to FFixedGroups.Count - 1 do
    FFixedGroups.GetGroupDataViewerItem(I).FElapsedTime := FFixedGroups.GetGroupDataViewerItem(I).FElapsedTime + Times.DeltaTime;
  inherited DoProgress(Times);
end;
{ @end $5D8528 }

{ @routine $5D85C0 TXGroupDataViewer_DoRender }
procedure TXGroupDataViewer.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  I: Integer;
  Pending, Item: TXGroupDataViewerItem;
  ShaderSuspended, TextureDisabled: Boolean;
  ShaderID: Integer;
  ShaderType: TXShaderType;
  Target: TXShaderTarget;
  Projection, ModelView: TMatrix;
begin
  if RCI.IgnoreMaterials or (RCI.DrawState = dsPrinting) then Exit;
  I := 0;
  while I < FTransientGroups.Count do
  begin
    Item := FTransientGroups.GetGroupDataViewerItem(I);
    if FGroups.GetGroupDataViewerItemIndexByGroup(Item.FGroup) < 0 then
    begin
      if (Item.FBlinked and (Item.FBlinkingCount < Item.FElapsedTime * Item.FBlinkingFrequency)) or
        (Item.FFade and (Item.FFadeCount < Item.FElapsedTime * Item.FFadeFrequency)) or
        (not Item.FBlinked and not Item.FFade) then FTransientGroups.Delete(I)
      else Inc(I);
    end
    else Inc(I);
  end;
  for I := 0 to FGroups.Count - 1 do
  begin
    Pending := FGroups.GetGroupDataViewerItem(I);
    Item := FTransientGroups.GetGroupDataViewerItemByGroup(Pending.FGroup);
    if Item <> nil then
    begin
      if (Pending.FFade <> Item.FFade) or (Pending.FBlinked <> Item.FBlinked) then
        Item.Assign(Pending);
    end
    else FTransientGroups.AddGroupDataViewerItem.Assign(FGroups.GetGroupDataViewerItem(I));
  end;
  if (FPlayerZones.Count > 0) or (FGroupZones.Count > 0) or (FTransientGroups.Count > 0) or
    (FFixedGroups.Count > 0) or (FPlayerSelections.Count > 0) then
  begin
    if RCI.DrawState = dsCustom then
    begin
      glGetFloatv($0BA7, @Projection);
      glGetFloatv($0BA6, @ModelView);
      FClipPlanes := ExtractFrustumFromModelViewProjection(MatrixMultiply(ModelView, Projection));
      FClipPlanes.pNear := VectorNegate(RCI.Frustum.Planes.pFar);
      FClipPlanes.pNear[3] := -FClipPlanes.pNear[3];
    end
    else FClipPlanes := RCI.Frustum.Planes;
    TXShadowMap(FParent).UnApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
    if osIgnoreDepthBuffer in ObjectStyle then RCI.States.UnSetGLState(stDepthTest);
    for I := FPlayerSelections.Count - 1 downto 0 do
      TXGroupSelectionViewer(FPlayerSelections[I]).DoRender(RCI);
    FPlayerZones.DoRender(RCI);
    FGroupZones.DoRender(RCI);
    FTransientGroups.DoRender(RCI);
    FFixedGroups.DoRender(RCI);
    if osIgnoreDepthBuffer in ObjectStyle then RCI.States.SetGLState(stDepthTest);
    RCI.States.ResetGLMaterialColors;
    TXShadowMap(FParent).ApplyLSSM(RCI, ShaderSuspended, TextureDisabled, ShaderID, ShaderType, Target);
  end;
end;
{ @end $5D85C0 }

{ @routine $5D88CC TXGroupSelectionViewer_Create }
constructor TXGroupSelectionViewer.Create(AOwner: TXGroupDataViewer; Player: TXPlayer);
begin
  FPlayer := Player;
  FGroups := TPersistentObjectList.Create;
  FGroups.ReleaseStorageOnClear := False;
  FOwner := AOwner;
  FEnabled := True;
  ApplyProperties;
end;
{ @end $5D88CC }

{ @routine $5D8930 TXGroupSelectionViewer_Destroy }
destructor TXGroupSelectionViewer.Destroy;
begin
  FGroups.Free;
  if FOwner.FCurrentSelection = Self then FOwner.FCurrentSelection := nil;
  inherited Destroy;
end;
{ @end $5D8930 }

{ @routine $5D8970 TXGroupSelectionViewer_AddGroup }
procedure TXGroupSelectionViewer.AddGroup(Group: TXGroup);
begin
  if (Group <> nil) and (GroupIndex(Group) < 0) and (Group.GetCountGameObjects > 0) then
    FGroups.Add(Group);
end;
{ @end $5D8970 }

{ @routine $5D89A0 TXGroupSelectionViewer_DeleteGroup }
procedure TXGroupSelectionViewer.DeleteGroup(Group: TXGroup);
begin
  FGroups.Remove(Group);
end;
{ @end $5D89A0 }

function TXGroupSelectionViewer.GetGroupByIndex(Index: Integer): TXGroup;
begin
  if (Index < 0) or (Index >= FGroups.Count) then Result := nil
  else Result := TXGroup(FGroups.Get(Index));
end;

function TXGroupSelectionViewer.GetGroupsCount: Integer;
begin
  Result := FGroups.Count;
end;

{ @routine $5D89AC TXGroupSelectionViewer_GroupIndex }
function TXGroupSelectionViewer.GroupIndex(Group: TXGroup): Integer;
begin
  Result := FGroups.IndexOf(Group);
end;
{ @end $5D89AC }

{ @routine $5D89B8 TXGroupSelectionViewer_Clear }
procedure TXGroupSelectionViewer.Clear;
begin
  FGroups.Clear;
end;
{ @end $5D89B8 }

{ @routine $5D89C4 TXGroupSelectionViewer_ApplyProperties }
procedure TXGroupSelectionViewer.ApplyProperties;
begin
  FMaterialIndex := FOwner.FGroupDataViewerMaterialIndex;
  FSize := FOwner.FGroupDataViewerSize;
  FMinDistance := FOwner.FGroupDataViewerMinDistance;
  FMidDistance := FOwner.FGroupDataViewerMidDistance;
  FMaxDistance := FOwner.FGroupDataViewerMaxDistance;
  FAutoDestroy := FOwner.FGroupDataViewerAutoDestroy;
end;
{ @end $5D89C4 }

{ @routine $5D8A10 TXGroupSelectionViewer_DoRender }
procedure TXGroupSelectionViewer.DoRender(var RCI: TRenderContextInfo);
var
  Index, UnitIndex: Integer;
  Material: TOSWMaterial;
  UseFade, Selected: Boolean;
  Position, Direction: TAffineVector;
  Group: TXGroup;
  ForwardStep, LeftStep, RightStep, A, B, C, D: TAffineVector;
  Color, MaterialColor: TVector;
  Distance, Size: Single;
begin
  if not FEnabled or (FOwner.FMaterialLibrary = nil) or (FMaterialIndex < 0) or
    (FOwner.FMaterialLibrary.GetCountMaterials <= FMaterialIndex) then Exit;
  Material := FOwner.FMaterialLibrary.MaterialLibrary.Materials.GetItems(FMaterialIndex).Material;
  if Material.LibMaterial <> nil then
    MaterialColor := Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
  else
    MaterialColor := Material.FrontProperties.Diffuse.Channels;
  UseFade := (FMinDistance >= 0) and (FMidDistance >= FMinDistance) and (FMaxDistance > FMidDistance);
  for Index := FPlayer.FGroups.Count - 1 downto 0 do
  begin
    Group := TXGroups(FPlayer.FGroups).GetItems(Index);
    Selected := FGroups.IndexOf(Group) >= 0;
    if (Group.GetCountGameObjects = 0) or not Group.Enabled or not Group.FVisible then
    begin
      if Selected and FAutoDestroy then FGroups.Remove(Group);
    end
    else
    begin
      Color := MaterialColor;
      if UseFade and not Selected then
      begin
        Distance := VectorDistance(AffineVectorMake(RCI.CameraPosition), Group.Position);
        if (Distance < FMinDistance) or (Distance > FMaxDistance) then Continue;
        Material.Apply(RCI);
        if Distance < FMidDistance then
        begin
          RCI.States.SetGLState(stBlend);
          RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          RCI.States.SetGLColorMaterial($408, $1602);
          Color[3] := (1 - (FMidDistance - Distance) / (FMidDistance - FMinDistance)) * Color[3];
        end;
      end
      else
      begin
        if not Selected then Continue;
        Material.Apply(RCI);
      end;
      glColor4fv(@Color);
      repeat
        glBegin(GLQuads);
        for UnitIndex := 0 to Group.GetCountGameObjects - 1 do
        begin
          Position := Group.GetGameObject(UnitIndex).FPosition.AsAffineVector;
          if IsPointClipped(Position, FOwner.FClipPlanes) then
          begin
            if (FSize > 0) or not Group.GetGameObject(UnitIndex).FObjectData.FSelection.FEnabled then
              Size := FSize
            else
              Size := 2 * Group.GetGameObject(UnitIndex).FObjectData.FSelection.FSelectionSize *
                Group.GetGameObject(UnitIndex).FScale.FCoords[0];
            Direction := Group.GetGameObject(UnitIndex).GetVirtualDirectionTransformed;
            ForwardStep := VectorScale(Direction, 0.5 * Size);
            LeftStep := VectorScale(VectorRotateAroundY(Direction, Pi / 2), 0.5 * Size);
            RightStep := VectorScale(VectorRotateAroundY(Direction, -Pi / 2), 0.5 * Size);
            A := VectorAdd(VectorSubtract(Position, ForwardStep), LeftStep);
            B := VectorAdd(VectorAdd(Position, ForwardStep), LeftStep);
            C := VectorAdd(VectorAdd(Position, ForwardStep), RightStep);
            D := VectorAdd(VectorSubtract(Position, ForwardStep), RightStep);
            xglTexCoord2f(0, 0);
            glVertex3fv(@A);
            xglTexCoord2f(0, 1);
            glVertex3fv(@B);
            xglTexCoord2f(1, 1);
            glVertex3fv(@C);
            xglTexCoord2f(1, 0);
            glVertex3fv(@D);
          end;
        end;
        glEnd;
      until not Material.UnApply(RCI);
    end;
  end;
end;
{ @end $5D8A10 }

{ @routine $5D8F04 TXPlayerZoneItem_Create }
constructor TXPlayerZoneItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FOuterColor := VectorMake(1, 0, 0, 0);
  FInnerColor := VectorMake(1, 0, 0, 1);
  FPlayer := nil;
  FVertices := TAffineVectorList.Create;
  FVertices.ReleaseOnClear := False;
  FWidthScale := 1;
end;
{ @end $5D8F04 }

{ @routine $5D8FA8 TXPlayerZoneItem_Destroy }
destructor TXPlayerZoneItem.Destroy;
begin
  FVertices.Free;
  inherited Destroy;
end;
{ @end $5D8FA8 }

{ @routine $5D8FD8 TXPlayerZonesCollection_GetZoneByPlayer }
function TXPlayerZonesCollection.GetZoneByPlayer(Player: TXPlayer): TXPlayerZoneItem;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
  begin
    Result := TXPlayerZoneItem(Items[I]);
    if Result.FPlayer = Player then Exit;
  end;
  Result := nil;
end;
{ @end $5D8FD8 }

{ @routine $5D9008 TXPlayerZonesCollection_GetZoneByIndex }
function TXPlayerZonesCollection.GetZoneByIndex(Index: Integer): TXPlayerZoneItem;
begin
  Result := TXPlayerZoneItem(Items[Index]);
end;
{ @end $5D9008 }

{ @routine $5D901C TXPlayerZonesCollection_Create }
constructor TXPlayerZonesCollection.Create(AOwner: TXGroupDataViewer);
begin
  FOwner := AOwner;
  inherited Create(TXPlayerZoneItem);
  FBorderRayCastEnabled := True;
  FBorderWidth := 0.5;
  FBorderOffset := 0;
  FSampleStep := 1;
end;
{ @end $5D901C }

{ @routine $5D9074 TXPlayerZonesCollection_Destroy }
destructor TXPlayerZonesCollection.Destroy;
begin
  inherited Destroy;
end;
{ @end $5D9074 }

{ @routine $5D909C TXPlayerZonesCollection_Add }
function TXPlayerZonesCollection.Add(Player: TXPlayer): TXPlayerZoneItem;
begin
  Result := GetZoneByPlayer(Player);
  if Result = nil then
  begin
    Result := TXPlayerZoneItem(inherited Add);
    Result.FPlayer := Player;
  end;
end;
{ @end $5D909C }

{ @routine $5D90BC TXPlayerZonesCollection_AddZone }
function TXPlayerZonesCollection.AddZone: TXPlayerZoneItem;
begin
  Result := TXPlayerZoneItem(inherited Add);
end;
{ @end $5D90BC }

{ @routine $5D90C8 TXPlayerZonesCollection_DoRenderPlayer }
procedure TXPlayerZonesCollection.DoRenderPlayer(var RCI: TRenderContextInfo; Index: Integer);
var
  MeasureGround: TRayCastFunction;
  Item: TXPlayerZoneItem;
  I, J, SegmentCount: Integer;
  Direction, LeftNormal, RightNormal: TAffineVector;
  LeftStart, LeftEnd, RightStart, RightEnd: TAffineVector;
  LeftPoint, RightPoint: TAffineVector;
  LeftHeight, RightHeight: Single;
begin
  if Assigned(FOwner.FOnMeasureGround) then MeasureGround := FOwner.FOnMeasureGround
  else MeasureGround := FOwner.DefaultGetLineNode;
  Item := GetZoneByIndex(Index);
  for I := 0 to Item.FVertices.Count - 2 do
  begin
    Direction := VectorSubtract(Item.FVertices[I + 1], Item.FVertices[I]);
    LeftNormal := VectorNormalize(VectorRotateAroundY(Direction, Pi / 2));
    RightNormal := VectorNormalize(VectorRotateAroundY(Direction, -Pi / 2));
    LeftStart := VectorAdd(Item.FVertices[I], VectorScale(LeftNormal, FBorderWidth * Item.FWidthScale));
    LeftEnd := VectorAdd(Item.FVertices[I + 1], VectorScale(LeftNormal, FBorderWidth * Item.FWidthScale));
    RightStart := VectorAdd(Item.FVertices[I], VectorScale(RightNormal, FBorderWidth * Item.FWidthScale));
    RightEnd := VectorAdd(Item.FVertices[I + 1], VectorScale(RightNormal, FBorderWidth * Item.FWidthScale));
    if not (IsPointClipped(LeftStart, FOwner.FClipPlanes) or IsPointClipped(RightEnd, FOwner.FClipPlanes)) then Continue;
    glBegin(GLTriangleStrip);
    SegmentCount := Math.Ceil(VectorDistance(Item.FVertices[I + 1], Item.FVertices[I]) / FSampleStep);
    for J := 0 to SegmentCount do
    begin
      LeftPoint := VectorLerp(LeftStart, LeftEnd, J / SegmentCount);
      RightPoint := VectorLerp(RightStart, RightEnd, J / SegmentCount);
      if FBorderRayCastEnabled then
      begin
        MeasureGround(LeftPoint[0], LeftPoint[2], LeftHeight);
        MeasureGround(RightPoint[0], RightPoint[2], RightHeight);
        LeftHeight := LeftHeight + FBorderOffset;
        RightHeight := RightHeight + FBorderOffset;
      end
      else
      begin
        LeftHeight := FBorderOffset;
        RightHeight := FBorderOffset;
      end;
      glColor4fv(@Item.FInnerColor);
      glVertex3f(LeftPoint[0], LeftHeight, LeftPoint[2]);
      glColor4fv(@Item.FOuterColor);
      glVertex3f(RightPoint[0], RightHeight, RightPoint[2]);
    end;
    glEnd;
  end;
end;
{ @end $5D90C8 }

{ @routine $5D948C TXPlayerZonesCollection_DoRender }
procedure TXPlayerZonesCollection.DoRender(var RCI: TRenderContextInfo);
var
  PreserveDepth, PreserveTexture, PreserveLighting, PreserveFaceCulling: Boolean;
  I: Integer;
begin
  if not RCI.IgnoreMaterials and (Count <> 0) and (RCI.DrawState <> dsPrinting) then
  begin
    PreserveDepth := stDepthTest in RCI.States.EnabledStates;
    PreserveTexture := stTexture2D in RCI.States.EnabledStates;
    PreserveLighting := stLighting in RCI.States.EnabledStates;
    PreserveFaceCulling := stCullFace in RCI.States.EnabledStates;
    RCI.States.UnSetGLState(stDepthTest);
    RCI.States.UnSetGLState(stTexture2D);
    RCI.States.UnSetGLState(stLighting);
    RCI.States.SetGLState(stCullFace);
    for I := Count - 1 downto 0 do
      DoRenderPlayer(RCI, I);
    RCI.States.SetGLState(stDepthTest, PreserveDepth);
    RCI.States.SetGLState(stTexture2D, PreserveTexture);
    RCI.States.SetGLState(stLighting, PreserveLighting);
    RCI.States.SetGLState(stCullFace, PreserveFaceCulling);
  end;
end;
{ @end $5D948C }

{ @routine $5D957C TXPlayerZonesCollection_BuildRestrictPointList }
procedure TXPlayerZonesCollection.BuildRestrictPointList;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    if GetZoneByIndex(I).FPlayer <> nil then
    begin
      GetZoneByIndex(I).FVertices.Clear;
      GetZoneByIndex(I).FVertices.Add(GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMin);
      GetZoneByIndex(I).FVertices.Add(GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMax[0], 0,
        GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMin[2]);
      GetZoneByIndex(I).FVertices.Add(GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMax);
      GetZoneByIndex(I).FVertices.Add(GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMin[0], 0,
        GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMax[2]);
      GetZoneByIndex(I).FVertices.Add(GetZoneByIndex(I).FPlayer.StretchGroups.RestrictMin);
    end;
end;
{ @end $5D957C }

// @unit-initialization $5D96D4
// @unit-finalization $5D96A4
initialization
end.

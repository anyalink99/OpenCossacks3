unit OSWTrail;

interface

uses OSWState, OSWPersistentClasses, Classes, OSWMisc, OSWScene, OSWCollection, OSWSerializer, OSWTexture, OSWCadencer, OSWGeometry, OSWMesh, SysUtils;

type
  TMarkStyle = (msUp, msDirection, msFaceCamera); // @size $01
  TOSWTrailFXManager = class;
  TOSWTrailFXRenderer = class;
  TOSWBTrailFX = class;


  TOSWTrail = class(TOSWMesh) // @size $DC2C
  public
    destructor Destroy; override; // @addr $80237C
  public
    FVertLimit: Integer; // @offset $C0
    FTimeLimit: Single; // @offset $C4
    FMinDistance: Single; // @offset $C8
    FAlpha: Single; // @offset $CC
    FAlphaFade: Boolean; // @offset $D0
    FUVScale: Single; // @offset $D4
    FPositions: array[1..2000] of TAffineVector; // @offset $D8
    FTexCoords: array[1..2000] of TTexPoint; // @offset $5E98
    FTimeStamps: array[1..2000] of Double; // @offset $9D18
    FVertStart: Integer; // @offset $DB98
    FVertEnd: Integer; // @offset $DB9C
    FVertCount: Integer; // @offset $DBA0
    FLastCenter: TAffineVector; // @offset $DBA4
    FLastPos: TAffineVector; // @offset $DBB0
    FLastDir: TAffineVector; // @offset $DBBC
    FLastUp: TAffineVector; // @offset $DBC8
    FLastUV: Single; // @offset $DBD4
    FLastP1: TAffineVector; // @offset $DBD8
    FLastP2: TAffineVector; // @offset $DBE4
    FTarget: TOSWBaseSceneObject; // @offset $DBF0
    FMarkStyle: TMarkStyle; // @offset $DBF4
    FMarkWidth: Single; // @offset $DBF8
    FEnabled: Boolean; // @offset $DBFC
    FZWrite: Boolean; // @offset $DBFD
    FZTest: Boolean; // @offset $DBFE
    FUVRepeat: Boolean; // @offset $DBFF
    FFinish: Boolean; // @offset $DC00
    FUseDiff: Boolean; // @offset $DC01
    FDiffuse: TVector; // @offset $DC04
    FUseTLF: Boolean; // @offset $DC14
    FUseAnim: Boolean; // @offset $DC15
    FAnimIgnoreBlend: Boolean; // @offset $DC16
    FAnimNameOnly: AnsiString; // @offset $DC18
    FAnimIndOnly: Integer; // @offset $DC1C
    FAnimStartFrame: Integer; // @offset $DC20
    FAnimEndFrame: Integer; // @offset $DC24
    FAlphaFactor: Single; // @offset $DC28
    procedure SetTrailObject(Value: TOSWBaseSceneObject); // @addr $803094
    procedure ClearMarks; // @unbound
    procedure SetMarkStyle(Value: TMarkStyle); // @addr $80309C
    procedure SetAlpha(Value: Single); // @addr $8030D4
    procedure SetAlphaFade(Value: Boolean); // @addr $8030E4
    procedure SetMinDistance(Value: Single); // @addr $8030EC
    procedure SetTimeLimit(Value: Single); // @addr $8030FC
    procedure SetUVScale(Value: Single); // @addr $80310C
    procedure SetVertLimit(Value: Integer); // @addr $80311C
    procedure SetMarkWidth(Value: Single); // @addr $803138
    procedure SetEnabled(Value: Boolean); // @addr $803148
    procedure AssignData(Source: TPersistent); // @addr $8023A4
    procedure Assign(Source: TPersistent); override; // @addr $80251C @slot $08
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $802558 @slot $90
    function IsNeedTrail: Boolean; // @addr $802774
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $802884 @slot $30
    procedure CreateMark(Target: TOSWBaseSceneObject; Width: Single; CurrentTime: Double); overload; // @addr $8028EC
    function CreateMark(P1, P2: TAffineVector; CurrentTime: Double): Boolean; overload; // @addr $802B9C @identity AddMark @ida "bool __userpurge $name@<al>(TOSWTrail *Self@<eax>, const TAffineVector *P1@<edx>, const TAffineVector *P2@<ecx>, double CurrentTime@<^0.8>);"
    procedure CreateMark(Position, Direction, Up: TAffineVector; Width: Single; CurrentTime: Double); overload; // @unbound
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $8030A4 @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $8021F8 @slot $2C
  published
    property VertLimit: Integer read FVertLimit write SetVertLimit;
    property TimeLimit: Single read FTimeLimit write SetTimeLimit;
    property MinDistance: Single read FMinDistance write SetMinDistance;
    property Alpha: Single read FAlpha write SetAlpha;
    property AlphaFade: Boolean read FAlphaFade write SetAlphaFade;
    property UVScale: Single read FUVScale write SetUVScale;
    property MarkStyle: TMarkStyle read FMarkStyle write SetMarkStyle;
    property TrailObject: TOSWBaseSceneObject read FTarget write SetTrailObject;
    property MarkWidth: Single read FMarkWidth write SetMarkWidth;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property ZWrite: Boolean read FZWrite write FZWrite;
    property ZTest: Boolean read FZTest write FZTest;
    property UVRepeat: Boolean read FUVRepeat write FUVRepeat;
    property Finish: Boolean read FFinish write FFinish;
    property UseDiff: Boolean read FUseDiff write FUseDiff;
    property UseTLF: Boolean read FUseTLF write FUseTLF;
    property UseAnim: Boolean read FUseAnim write FUseAnim;
    property AnimIgnoreBlend: Boolean read FAnimIgnoreBlend write FAnimIgnoreBlend;
    property AnimNameOnly: AnsiString read FAnimNameOnly write FAnimNameOnly;
    property AnimIndOnly: Integer read FAnimIndOnly write FAnimIndOnly;
    property AnimStartFrame: Integer read FAnimStartFrame write FAnimStartFrame;
    property AnimEndFrame: Integer read FAnimEndFrame write FAnimEndFrame;
  end;

  TOSWTrailFXManager = class(TOSWCadenceAbleComponent) // @size $48
  public
    FEffects: TList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FRenderer: TOSWTrailFXRenderer; // @offset $38
    LibManagerName: AnsiString; // @offset $3C
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $40
    FVisibilityCulling: Boolean; // @offset $44
    destructor Destroy; override; // @addr $803330
    procedure UnRegisterAllClients; // @addr $8031DC
    procedure UnRegisterClient(Effect: TOSWBTrailFX); // @addr $8031C8
    procedure RegisterClient(Effect: TOSWBTrailFX); // @addr $80317C
    procedure SetRenderer(Value: TOSWTrailFXRenderer); // @addr $803150
    procedure SetCadencer(Value: TOSWCadencer); // @addr $803210
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $80323C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $8033D4
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $803414
    procedure Assign(Source: TPersistent); override; // @addr $803380 @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $80328C @slot $10
    constructor Create(AOwner: TComponent); override; // @addr $8032C8 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8033D0 @slot $30
  published
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Renderer: TOSWTrailFXRenderer read FRenderer write SetRenderer;
    property ManagerName: AnsiString read LibManagerName write LibManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

  TOSWBTrailFX = class(TOSWObjectPostEffect) // @size $18
  public
    FManager: TOSWTrailFXManager; // @offset $10
    FTrail: TOSWTrail; // @offset $14
    {$IFDEF FPC}
    FClientListIndex: Integer;
    {$ENDIF}
    destructor Destroy; override; // @addr $803938
    procedure AssignData(Source: TPersistent); // @addr $803970
    procedure SetManager(Value: TOSWTrailFXManager); // @addr $8038A8
    procedure Assign(Source: TPersistent); override; // @addr $803998 @slot $08
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @addr $8039D0 @slot $34
    procedure WriteToFiler(Writer: TWriter); override; // @addr $80344C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $803624 @slot $14
    constructor Create(AOwner: TOSWCollection); override; // @addr $8038D0 @slot $1C
    class function FriendlyName: AnsiString; override; // @addr $8039EC @slot $20
    class function FriendlyDescription: AnsiString; override; // @addr $803A10 @slot $24
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $803A38 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); override; // @addr $803C14 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); override; // @addr $803CE4 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); override; // @addr $803DE0 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); override; // @addr $803EE8 @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); override; // @addr $803F30 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $803FE4 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; override; // @addr $8041BC @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; override; // @addr $80428C @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; override; // @addr $804394 @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); override; // @addr $804460 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); override; // @addr $8044C4 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $80459C @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $804C3C @slot $6C
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $805190 @slot $88
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); override; // @addr $8051EC @slot $90
  end;

  TOSWTrailFXRenderer = class(TOSWBaseSceneObject) // @size $A4
  public
    FManagers: TPersistentObjectList; // @offset $A0
    destructor Destroy; override; // @addr $8052C8
    procedure UnRegisterAll; // @addr $805244
    procedure UnRegisterManager(Manager: TOSWTrailFXManager); // @addr $805238
    procedure RegisterManager(Manager: TOSWTrailFXManager); // @addr $805210
    constructor Create(AOwner: TComponent); override; // @addr $805270 @slot $2C
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $805300 @slot $90
  end;

function GetOrCreateTrailFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX; overload; // @addr $80546C

function GetTrailFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX; // @addr $805484

const
  cTMarkStyle: array[TMarkStyle] of AnsiString = ('msUp', 'msDirection', 'msFaceCamera'); // @addr $8FA678

function GetOrCreateTrailFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBTrailFX; overload; // @addr $8053E0 @identity GetOrCreateTrailEffectInCollection

implementation

uses XParticleFX, XGameObject, OSWOpenGLTokens, OSWOpenGL, OSWXOpenGL;

{ @routine $8021F8 TOSWTrail_Create }
constructor TOSWTrail.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Vertices.Clear;
  Mode := mmTriangleStrip;
  VertexMode := vmVNCT;
  FVertStart := 1;
  FVertEnd := 0;
  FVertCount := 0;
  FVertLimit := 150;
  FTimeLimit := 0.5;
  FMinDistance := 0.05;
  FAlphaFade := True;
  FAlpha := 1.5;
  FLastUV := 0;
  FUVScale := 1;
  FMarkWidth := 0.5;
  FEnabled := True;
  FZWrite := False;
  FZTest := True;
  FMarkStyle := msFaceCamera;
  Material.BlendingMode := bmAdditive;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moIgnoreFog, moNoLighting];
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FUVRepeat := True;
  FFinish := False;
  FUseDiff := False;
  FDiffuse := clrWhite;
  FUseTLF := False;
  FUseAnim := False;
  FAnimIgnoreBlend := True;
  FAnimNameOnly := '';
  FAnimIndOnly := -1;
  FAnimStartFrame := -1;
  FAnimEndFrame := -1;
  FAlphaFactor := 1;
end;
{ @end $8021F8 }

{ @routine $80237C TOSWTrail_Destroy }
destructor TOSWTrail.Destroy;
begin
  inherited Destroy;
end;
{ @end $80237C }

{ @routine $8023A4 TOSWTrail_AssignData }
procedure TOSWTrail.AssignData(Source: TPersistent);
begin
  if Source is TOSWTrail then
    with TOSWTrail(Source) do
    begin
      Self.SetVertLimit(FVertLimit);
      Self.SetTimeLimit(FTimeLimit);
      Self.SetMinDistance(FMinDistance);
      Self.SetAlpha(FAlpha);
      Self.SetAlphaFade(FAlphaFade);
      Self.SetUVScale(FUVScale);
      Self.SetMarkStyle(FMarkStyle);
      Self.SetMarkWidth(FMarkWidth);
      Self.SetEnabled(FEnabled);
      Self.FZWrite := FZWrite;
      Self.FZTest := FZTest;
      Self.Material.SetLibMaterialName(Material.LibMaterialName);
      Self.SetMatrix(GetMatrix);
      Self.SetVisible(FVisible);
      Self.FUVRepeat := FUVRepeat;
      Self.FFinish := FFinish;
      Self.FUseDiff := FUseDiff;
      Self.FDiffuse := FDiffuse;
      Self.FUseTLF := FUseTLF;
      Self.FUseAnim := FUseAnim;
      Self.FAnimIgnoreBlend := FAnimIgnoreBlend;
      Self.FAnimNameOnly := FAnimNameOnly;
      Self.FAnimIndOnly := FAnimIndOnly;
      Self.FAnimStartFrame := FAnimStartFrame;
      Self.FAnimEndFrame := FAnimEndFrame;
    end;
end;
{ @end $8023A4 }

{ @routine $80251C TOSWTrail_Assign }
procedure TOSWTrail.Assign(Source: TPersistent);
begin
  if Source is TOSWTrail then
  begin
    AssignData(Source);
    SetTrailObject(TOSWTrail(Source).FTarget);
  end;
  inherited Assign(Source);
end;
{ @end $80251C }

{ @routine $802558 TOSWTrail_BuildList }
procedure TOSWTrail.BuildList(var RCI: TRenderContextInfo);
var
  PreviousZWrite: ByteBool;
  PreviousZTest, ColorMaterialEnabled: Boolean;
  ColorMaterialMode, ColorMaterialFace: Cardinal;
  Color: TVector;
begin
  if Vertices.Count > 3 then
  begin
    if not FZWrite then
    begin
      PreviousZWrite := RCI.States.DepthWriteMask;
      RCI.States.SetDepthWriteMask(False);
    end;
    if not FZTest then
    begin
      PreviousZTest := stDepthTest in RCI.States.EnabledStates;
      if PreviousZTest then RCI.States.Disable(stDepthTest);
    end;
    Material.Apply(RCI);
    repeat
      ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
      ColorMaterialFace := RCI.States.ColorMaterialFace;
      ColorMaterialMode := RCI.States.ColorMaterialMode;
      glGetFloatv($0B00, @Color);
      RCI.States.SetGLState(stColorMaterial);
      RCI.States.SetGLColorMaterial($0408, $1602);
      glEnableClientState($8074);
      glVertexPointer(3, $1406, SizeOf(TVertexData), Vertices.FirstVertex);
      glEnableClientState($8076);
      glColorPointer(4, $1406, SizeOf(TVertexData), Vertices.FirstColor);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, SizeOf(TVertexData), Vertices.FirstTexPoint);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, Vertices.Count);
      glDrawArrays(5, 0, Vertices.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      xglDisableClientState($8078);
      glDisableClientState($8076);
      glDisableClientState($8074);
      glColor4fv(@Color);
      RCI.States.SetGLColorMaterial(ColorMaterialFace, ColorMaterialMode);
      RCI.States.SetGLState(stColorMaterial, ColorMaterialEnabled);
    until not Material.UnApply(RCI);
    glTexEnvi($2300, $2200, $2100);
    if not FZTest then
      if PreviousZTest then RCI.States.Enable(stDepthTest);
    if not FZWrite then RCI.States.SetDepthWriteMask(PreviousZWrite);
  end;
end;
{ @end $802558 }

{ @routine $802774 TOSWTrail_IsNeedTrail }
function TOSWTrail.IsNeedTrail: Boolean;
var
  Target: TXGameObject;
begin
  if FTarget is TXGameObject then
  begin
    Target := TXGameObject(FTarget);
    Result := (Target.GetEndFrame > Target.GetStartFrame) and
      (not FAnimIgnoreBlend or (Target.FActor.FTransitionFrame = -1)) and
      ((FAnimNameOnly = '') or SameText(Target.FActor.GetFrameAnimationName, FAnimNameOnly)) and
      ((FAnimIndOnly = -1) or (FAnimIndOnly = Target.FActor.CurrentAnimationIndex)) and
      ((FAnimStartFrame = -1) or (Target.FActor.FCurrentFrame >= FAnimStartFrame)) and
      ((FAnimEndFrame = -1) or (Target.FActor.FCurrentFrame <= FAnimEndFrame))
  end
  else
    Result := False;
end;
{ @end $802774 }

{ @routine $802884 TOSWTrail_DoProgress }
procedure TOSWTrail.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  if Assigned(FTarget) then
  begin
    if FUseAnim then
    begin
      if IsNeedTrail then
      begin
        FEnabled := True;
        FFinish := False;
      end
      else
        FFinish := True;
    end;
    if FEnabled then CreateMark(FTarget, FMarkWidth, Times.NewTime);
  end;
end;
{ @end $802884 }

procedure TOSWTrail.ClearMarks;
begin
  Vertices.Clear;
  FVertCount := 0;
  FVertEnd := 0;
  FVertStart := 1;
end;

{ @routine $8028EC TOSWTrail_CreateMark }
procedure TOSWTrail.CreateMark(Target: TOSWBaseSceneObject; Width: Single; CurrentTime: Double);
var
  Side: TAffineVector;
  Camera: TOSWCamera;
  Matrix: TMatrix;
  Direction, Up, Position: TVector;
  Center, Movement, P1, P2: TAffineVector;
begin
  if FFinish then
  begin
    if Vertices.Count > 0 then
      CreateMark(FLastP1, FLastP2, CurrentTime)
    else
    begin
      FEnabled := False;
      FFinish := False;
    end;
  end
  else
  begin
    if FUseTLF and (Target is TXGameObject) then
    begin
      Matrix := TXGameObject(Target).GetAbsoluteTransformedFrameMatrix;
      Up := VectorNormalize(Matrix[1]);
      Direction := VectorNormalize(Matrix[2]);
      Position := Matrix[3];
    end
    else
    begin
      Up := Target.GetAbsoluteUp;
      Direction := Target.GetAbsoluteDirection;
      Position := Target.GetAbsolutePosition;
    end;
    case FMarkStyle of
      msUp: Side := AffineVectorMake(Up);
      msDirection: Side := AffineVectorMake(Direction);
      msFaceCamera:
        begin
          if Assigned(Target.Scene) then Camera := Target.Scene.CurrentCamera else Camera := nil;
          if Assigned(Camera) then
          begin
            Movement := VectorSubtract(FLastCenter, AffineVectorMake(Position));
            Side := VectorCrossProduct(
              AffineVectorMake(VectorSubtract(Camera.GetAbsolutePosition, Position)), Movement);
            NormalizeVector(Side);
          end;
        end;
    end;
    Center := AffineVectorMake(Position);
    VectorScale(Side, Width, Side);
    P1 := VectorSubtract(Center, Side);
    P2 := VectorAdd(Center, Side);
    if not PointIsInHalfSpace(P1, FLastCenter, VectorSubtract(Center, FLastCenter)) then
      P1 := FLastP1;
    if not PointIsInHalfSpace(P2, FLastCenter, VectorSubtract(Center, FLastCenter)) then
      P2 := FLastP2;
    if CreateMark(P1, P2, CurrentTime) then FLastCenter := Center;
  end;
end;
{ @end $8028EC }

{ @routine $802B9C TOSWTrail_AddMark }
function TOSWTrail.CreateMark(P1, P2: TAffineVector; CurrentTime: Double): Boolean; // @identity AddMark
var
  I, VertexIndex, Extra: Integer;
  Color: TVector;
  Offset: TAffineVector;
  UV1, UV2: TTexPoint;
  Point1, Point2: TAffineVector;
  Ramp, Distance, UVSize: Single;
begin
  Point1 := P1;
  Point2 := P2;
  Distance := (VectorDistance(FLastP1, P1) + VectorDistance(FLastP2, P2)) * 0.5;
  if Distance = 0 then
  begin
    Point1 := FLastP1;
    Point2 := FLastP2;
  end;

  UVSize := Distance / FUVScale;
  UV2.S := 0 + FLastUV + UVSize;
  UV2.T := 0;
  UV1.S := 0 + FLastUV + UVSize;
  UV1.T := 1;
  if (FVertEnd >= 1999) or (FVertEnd < 0) then FVertEnd := 0;
  FPositions[FVertEnd + 1] := Point2;
  FPositions[FVertEnd + 2] := Point1;
  FTexCoords[FVertEnd + 1] := UV2;
  FTexCoords[FVertEnd + 2] := UV1;
  FTimeStamps[FVertEnd + 1] := CurrentTime;
  FTimeStamps[FVertEnd + 2] := CurrentTime;

  Result := False;
  if Distance >= FMinDistance then
  begin
    Inc(FVertCount, 2);
    Inc(FVertEnd, 2);
    FLastUV := FLastUV + UVSize;
    FLastP1 := P1;
    FLastP2 := P2;
    Result := True;
  end;

  if FVertCount > FVertLimit then
  begin
    Extra := FVertCount - FVertLimit;
    Inc(FVertStart, Extra);
    Dec(FVertCount, Extra);
    Result := True;
  end;
  for I := 0 to FVertCount - 1 do
  begin
    if I + FVertStart > 2000 then VertexIndex := I + FVertStart - 2000
    else VertexIndex := I + FVertStart;
    VertexIndex := ClampValue(VertexIndex, 1, 2000);
    if (FTimeLimit > 0) and (CurrentTime - FTimeStamps[VertexIndex] > FTimeLimit) then
    begin
      Inc(FVertStart);
      Dec(FVertCount);
      Result := True;
    end;
  end;
  if FVertStart > 2000 then
  begin
    FVertStart := 0 + (FVertStart - 2000);
    Result := True;
  end;
  if (FVertCount > 0) and (FVertCount mod 2 <> 0) then
  begin
    Inc(FVertStart);
    Dec(FVertCount);
    Result := True;
  end;

  if Result then
  begin
    Ramp := FAlpha / FVertCount;
    if FUseDiff then Color := FDiffuse
    else if Assigned(Material.LibMaterial) then
      Color := Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
    else
      Color := Material.FrontProperties.Diffuse.Channels;
    Vertices.Clear;
    for I := 0 to FVertCount - 1 do
    begin
      if I + FVertStart > 2000 then VertexIndex := I + FVertStart - 2000
      else VertexIndex := I + FVertStart;
      VertexIndex := ClampValue(VertexIndex, 1, 2000);
      if FAlphaFade then Color[3] := Ramp * I else Color[3] := FAlpha;
      if (I < 2) or (I > FVertCount - 3) then Color[3] := 0;
      Color[3] := Color[3] * FAlphaFactor;
      Offset[0] := 0.0000266 * I;
      Offset[1] := 0.0000266 * I;
      Offset[2] := 0.0000266 * I;
      Offset := VectorAdd(FPositions[VertexIndex], Offset);
      if not FUVRepeat then
      begin
        if FVertCount > 2 then FTexCoords[VertexIndex].S := (I div 2) / ((FVertCount - 1) div 2)
        else FTexCoords[VertexIndex].S := 0;
      end;
      Vertices.AddVertex(Offset, NullVector, Color, FTexCoords[VertexIndex]);
    end;
  end;
end;
{ @end $802B9C }

procedure TOSWTrail.CreateMark(Position, Direction, Up: TAffineVector; Width: Single; CurrentTime: Double);
var
  P1, P2, Side: TAffineVector;
begin
  if (FMinDistance > 0) and (VectorDistance(Position, FLastPos) < FMinDistance) then Exit;
  FLastPos := Position;
  FLastDir := Direction;
  FLastUp := Up;
  P1 := Position;
  P2 := Position;
  Side := VectorCrossProduct(Direction, Up);
  CombineVector(P1, VectorNormalize(Side), Width);
  CombineVector(P2, VectorNormalize(VectorNegate(Side)), Width);
  CreateMark(P1, P2, CurrentTime);
end;

{ @routine $803094 TOSWTrail_SetTrailObject }
procedure TOSWTrail.SetTrailObject(Value: TOSWBaseSceneObject);
begin
  FTarget := Value;
end;
{ @end $803094 }

{ @routine $80309C TOSWTrail_SetMarkStyle }
procedure TOSWTrail.SetMarkStyle(Value: TMarkStyle);
begin
  FMarkStyle := Value;
end;
{ @end $80309C }

{ @routine $8030A4 TOSWTrail_Notification }
procedure TOSWTrail.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FTarget) then SetTrailObject(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $8030A4 }

{ @routine $8030D4 TOSWTrail_SetAlpha }
procedure TOSWTrail.SetAlpha(Value: Single);
begin
  FAlpha := Value;
end;
{ @end $8030D4 }

{ @routine $8030E4 TOSWTrail_SetAlphaFade }
procedure TOSWTrail.SetAlphaFade(Value: Boolean);
begin
  FAlphaFade := Value;
end;
{ @end $8030E4 }

{ @routine $8030EC TOSWTrail_SetMinDistance }
procedure TOSWTrail.SetMinDistance(Value: Single);
begin
  FMinDistance := Value;
end;
{ @end $8030EC }

{ @routine $8030FC TOSWTrail_SetTimeLimit }
procedure TOSWTrail.SetTimeLimit(Value: Single);
begin
  FTimeLimit := Value;
end;
{ @end $8030FC }

{ @routine $80310C TOSWTrail_SetUVScale }
procedure TOSWTrail.SetUVScale(Value: Single);
begin
  FUVScale := Value;
end;
{ @end $80310C }

{ @routine $80311C TOSWTrail_SetVertLimit }
procedure TOSWTrail.SetVertLimit(Value: Integer);
begin
  if Value < 2000 then
    FVertLimit := Value
  else
    FVertLimit := 2000;
end;
{ @end $80311C }

{ @routine $803138 TOSWTrail_SetMarkWidth }
procedure TOSWTrail.SetMarkWidth(Value: Single);
begin
  FMarkWidth := Value;
end;
{ @end $803138 }

{ @routine $803148 TOSWTrail_SetEnabled }
procedure TOSWTrail.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
end;
{ @end $803148 }

{ @routine $803150 TOSWTrailFXManager_SetRenderer }
procedure TOSWTrailFXManager.SetRenderer(Value: TOSWTrailFXRenderer);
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
{ @end $803150 }

{ @routine $80317C TOSWTrailFXManager_RegisterClient }
procedure TOSWTrailFXManager.RegisterClient(Effect: TOSWBTrailFX);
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
    Effect.FTrail.Material.SetMaterialLibrary(FMaterialLibrary);
    Effect.FTrail.Material.SetLibMaterialName(Effect.FTrail.Material.LibMaterialName);
  end;
  {$ELSE}
  if Assigned(Effect) and (FEffects.IndexOf(Effect) < 0) then
  begin
    FEffects.Add(Effect);
    Effect.FManager := Self;
    Effect.FTrail.Material.SetMaterialLibrary(FMaterialLibrary);
    Effect.FTrail.Material.SetLibMaterialName(Effect.FTrail.Material.LibMaterialName);
  end;
  {$ENDIF}
end;
{ @end $80317C }

{ @routine $8031C8 TOSWTrailFXManager_UnRegisterClient }
procedure TOSWTrailFXManager.UnRegisterClient(Effect: TOSWBTrailFX);
{$IFDEF FPC}
var
  Idx, LastIdx: Integer;
  LastEff: TOSWBTrailFX;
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
        LastEff := TOSWBTrailFX(FEffects.List^[LastIdx]);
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
{ @end $8031C8 }

{ @routine $8031DC TOSWTrailFXManager_UnRegisterAllClients }
procedure TOSWTrailFXManager.UnRegisterAllClients;
var
  I: Integer;
begin
  for I := 0 to FEffects.Count - 1 do
  begin
    TOSWBTrailFX(FEffects[I]).FManager := nil;
    {$IFDEF FPC}
    TOSWBTrailFX(FEffects[I]).FClientListIndex := -1;
    {$ENDIF}
  end;
  FEffects.Clear;
end;
{ @end $8031DC }

{ @routine $803210 TOSWTrailFXManager_SetCadencer }
procedure TOSWTrailFXManager.SetCadencer(Value: TOSWCadencer);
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
{ @end $803210 }

{ @routine $80323C TOSWTrailFXManager_SetMaterialLibrary }
procedure TOSWTrailFXManager.SetMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FMaterialLibrary := Value;
  for I := 0 to FEffects.Count - 1 do
    with TOSWBTrailFX(FEffects[I]) do
    begin
      FTrail.Material.SetMaterialLibrary(FMaterialLibrary);
      FTrail.Material.SetLibMaterialName(FTrail.Material.LibMaterialName);
    end;
end;
{ @end $80323C }

{ @routine $80328C TOSWTrailFXManager_Notification }
procedure TOSWTrailFXManager.Notification(AComponent: TComponent; Operation: TOperation);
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
{ @end $80328C }

{ @routine $8032C8 TOSWTrailFXManager_Create }
constructor TOSWTrailFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FEffects := TList.Create;
  RegisterManager(Self);
  FCadencer := nil;
  FRenderer := nil;
  LibManagerName := '';
  FMaterialLibrary := nil;
  FVisibilityCulling := False;
end;
{ @end $8032C8 }

{ @routine $803330 TOSWTrailFXManager_Destroy }
destructor TOSWTrailFXManager.Destroy;
begin
  SetCadencer(nil);
  SetRenderer(nil);
  UnRegisterAllClients;
  OSWMisc.UnregisterManager(Self);
  FEffects.Free;
  inherited Destroy;
end;
{ @end $803330 }

{ @routine $803380 TOSWTrailFXManager_Assign }
procedure TOSWTrailFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWTrailFXManager then
    with TOSWTrailFXManager(Source) do
    begin
      Self.SetCadencer(FCadencer);
      Self.SetRenderer(FRenderer);
      Self.LibManagerName := LibManagerName;
      Self.SetMaterialLibrary(FMaterialLibrary);
      Self.FVisibilityCulling := FVisibilityCulling;
    end;
end;
{ @end $803380 }

{ @routine $8033D0 TOSWTrailFXManager_DoProgress }
procedure TOSWTrailFXManager.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $8033D0 }

{ @routine $8033D4 TOSWTrailFXManager_LoadFromStruct }
function TOSWTrailFXManager.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    FVisibilityCulling := Node.ReadAsBoolean('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;
{ @end $8033D4 }

{ @routine $803414 TOSWTrailFXManager_SaveToStruct }
function TOSWTrailFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.WriteAsBoolean('VisibilityCulling', FVisibilityCulling);
    Result := True;
  end;
end;
{ @end $803414 }

{ @routine $80344C TOSWBTrailFX_WriteToFiler }
procedure TOSWBTrailFX.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  if Assigned(FManager) then
    Writer.WriteString(FManager.LibManagerName)
  else
    Writer.WriteString('');
  Writer.WriteInteger(FTrail.FVertLimit);
  Writer.WriteSingle(FTrail.FTimeLimit);
  Writer.WriteSingle(FTrail.FMinDistance);
  Writer.WriteSingle(FTrail.FAlpha);
  Writer.WriteBoolean(FTrail.FAlphaFade);
  Writer.WriteSingle(FTrail.FUVScale);
  Writer.WriteInteger(Ord(FTrail.FMarkStyle));
  Writer.WriteSingle(FTrail.FMarkWidth);
  Writer.WriteBoolean(FTrail.FEnabled);
  Writer.WriteBoolean(FTrail.FZWrite);
  Writer.WriteBoolean(FTrail.FZTest);
  Writer.WriteString(FTrail.Material.LibMaterialName);
  FTrail.FPosition.WriteToFiler(Writer);
  FTrail.FDirection.WriteToFiler(Writer);
  FTrail.FUp.WriteToFiler(Writer);
  Writer.WriteBoolean(FTrail.FUVRepeat);
  Writer.WriteBoolean(FTrail.FFinish);
  Writer.WriteBoolean(FTrail.FUseDiff);
  Writer.Write(FTrail.FDiffuse, SizeOf(FTrail.FDiffuse));
  Writer.WriteBoolean(FTrail.FUseTLF);
  Writer.WriteBoolean(FTrail.FUseAnim);
  Writer.WriteBoolean(FTrail.FAnimIgnoreBlend);
  Writer.WriteString(FTrail.FAnimNameOnly);
  Writer.WriteInteger(FTrail.FAnimIndOnly);
  Writer.WriteInteger(FTrail.FAnimStartFrame);
  Writer.WriteInteger(FTrail.FAnimEndFrame);
end;
{ @end $80344C }

{ @routine $803624 TOSWBTrailFX_ReadFromFiler }
procedure TOSWBTrailFX.ReadFromFiler(Reader: TReader);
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
      (Item.PFXType = pfxTrail) then
      SetManager(TOSWTrailFXManager(Item.FManager));
  end;
  FTrail.SetVertLimit(Reader.ReadInteger);
  FTrail.SetTimeLimit(Reader.ReadSingle);
  FTrail.SetMinDistance(Reader.ReadSingle);
  FTrail.SetAlpha(Reader.ReadSingle);
  FTrail.SetAlphaFade(Reader.ReadBoolean);
  FTrail.SetUVScale(Reader.ReadSingle);
  FTrail.SetMarkStyle(TMarkStyle(Reader.ReadInteger));
  FTrail.SetMarkWidth(Reader.ReadSingle);
  FTrail.SetEnabled(Reader.ReadBoolean);
  FTrail.FZWrite := Reader.ReadBoolean;
  FTrail.FZTest := Reader.ReadBoolean;
  FTrail.Material.SetLibMaterialName(Reader.ReadString);
  FTrail.FPosition.ReadFromFiler(Reader);
  FTrail.FDirection.ReadFromFiler(Reader);
  FTrail.FUp.ReadFromFiler(Reader);
  FTrail.FUVRepeat := Reader.ReadBoolean;
  FTrail.FFinish := Reader.ReadBoolean;
  FTrail.FUseDiff := Reader.ReadBoolean;
  Reader.Read(FTrail.FDiffuse, SizeOf(FTrail.FDiffuse));
  FTrail.FUseTLF := Reader.ReadBoolean;
  FTrail.FUseAnim := Reader.ReadBoolean;
  FTrail.FAnimIgnoreBlend := Reader.ReadBoolean;
  FTrail.FAnimNameOnly := Reader.ReadString;
  FTrail.FAnimIndOnly := Reader.ReadInteger;
  FTrail.FAnimStartFrame := Reader.ReadInteger;
  FTrail.FAnimEndFrame := Reader.ReadInteger;
end;
{ @end $803624 }

{ @routine $8038A8 TOSWBTrailFX_SetManager }
procedure TOSWBTrailFX.SetManager(Value: TOSWTrailFXManager);
begin
  if Value <> FManager then
  begin
    if Assigned(FManager) then
      FManager.UnRegisterClient(Self);
    if Assigned(Value) then
      Value.RegisterClient(Self);
  end;
end;
{ @end $8038A8 }

{ @routine $8038D0 TOSWBTrailFX_Create }
constructor TOSWBTrailFX.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FManager := nil;
  {$IFDEF FPC}
  FClientListIndex := -1;
  {$ENDIF}
  FTrail := TOSWTrail.Create(nil);
  FTrail.SetTrailObject(OwnerBaseSceneObject);
end;
{ @end $8038D0 }

{ @routine $803938 TOSWBTrailFX_Destroy }
destructor TOSWBTrailFX.Destroy;
begin
  SetManager(nil);
  FTrail.Free;
  inherited Destroy;
end;
{ @end $803938 }

{ @routine $803970 TOSWBTrailFX_AssignData }
procedure TOSWBTrailFX.AssignData(Source: TPersistent);
begin
  if Source is TOSWBTrailFX then
    with TOSWBTrailFX(Source) do
    begin
      Self.FTrail.AssignData(FTrail);
    end;
end;
{ @end $803970 }

{ @routine $803998 TOSWBTrailFX_Assign }
procedure TOSWBTrailFX.Assign(Source: TPersistent);
begin
  if Source is TOSWBTrailFX then
  begin
    SetManager(TOSWBTrailFX(Source).FManager);
    AssignData(Source);
  end;
  inherited;
end;
{ @end $803998 }

{ @routine $8039D0 TOSWBTrailFX_DoProgress }
procedure TOSWBTrailFX.DoProgress(const ProgressTime: TProgressTimes);
begin
  inherited DoProgress(ProgressTime);
  FTrail.DoProgress(ProgressTime);
end;
{ @end $8039D0 }

{ @routine $8039EC TOSWBTrailFX_FriendlyName }
class function TOSWBTrailFX.FriendlyName: AnsiString;
begin
  Result := 'TrailFX';
end;
{ @end $8039EC }

{ @routine $803A10 TOSWBTrailFX_FriendlyDescription }
class function TOSWBTrailFX.FriendlyDescription: AnsiString;
begin
  Result := 'Trail FX';
end;
{ @end $803A10 }

{ @routine $803A38 TOSWBTrailFX_SetBoolProperty }
procedure TOSWBTrailFX.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SameText(Key, 'AlphaFade') then
    FTrail.SetAlphaFade(Value)
  else if SameText(Key, 'Enabled') then
    FTrail.SetEnabled(Value)
  else if SameText(Key, 'ZWrite') then
    FTrail.FZWrite := Value
  else if SameText(Key, 'ZTest') then
    FTrail.FZTest := Value
  else if SameText(Key, 'UVRepeat') then
    FTrail.FUVRepeat := Value
  else if SameText(Key, 'Finish') then
    FTrail.FFinish := Value
  else if SameText(Key, 'UseDiff') then
    FTrail.FUseDiff := Value
  else if SameText(Key, 'UseTLF') then
    FTrail.FUseTLF := Value
  else if SameText(Key, 'UseAnim') then
    FTrail.FUseAnim := Value
  else if SameText(Key, 'AnimIgnoreBlend') then
    FTrail.FAnimIgnoreBlend := Value;
end;
{ @end $803A38 }

{ @routine $803C14 TOSWBTrailFX_SetIntProperty }
procedure TOSWBTrailFX.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
  if SameText(Key, 'VertLimit') then
    FTrail.SetVertLimit(Value)
  else if SameText(Key, 'AnimIndOnly') then
    FTrail.FAnimIndOnly := Value
  else if SameText(Key, 'AnimStartFrame') then
    FTrail.FAnimStartFrame := Value
  else if SameText(Key, 'AnimEndFrame') then
    FTrail.FAnimEndFrame := Value;
end;
{ @end $803C14 }

{ @routine $803CE4 TOSWBTrailFX_SetFloatProperty }
procedure TOSWBTrailFX.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
  if SameText(Key, 'TimeLimit') then
    FTrail.SetTimeLimit(Value)
  else if SameText(Key, 'MinDistance') then
    FTrail.SetMinDistance(Value)
  else if SameText(Key, 'Alpha') then
    FTrail.SetAlpha(Value)
  else if SameText(Key, 'UVScale') then
    FTrail.SetUVScale(Value)
  else if SameText(Key, 'MarkWidth') then
    FTrail.SetMarkWidth(Value);
end;
{ @end $803CE4 }

{ @routine $803DE0 TOSWBTrailFX_SetStringProperty }
procedure TOSWBTrailFX.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
  if SameText(Key, 'MarkStyle') then
    FTrail.SetMarkStyle(TMarkStyle(GetEnumByName(cTMarkStyle, Value, Ord(FTrail.FMarkStyle))))
  else if SameText(Key, 'LibMaterialName') then
    FTrail.Material.SetLibMaterialName(Value)
  else if SameText(Key, 'AnimNameOnly') then
    FTrail.FAnimNameOnly := Value;
end;
{ @end $803DE0 }

{ @routine $803EE8 TOSWBTrailFX_SetVectorProperty }
procedure TOSWBTrailFX.SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single);
begin
  if SameText(Key, 'Diffuse') then
    SetVector(FTrail.FDiffuse, X, Y, Z, W);
end;
{ @end $803EE8 }

{ @routine $803F30 TOSWBTrailFX_SetAffineVectorProperty }
procedure TOSWBTrailFX.SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
    FTrail.FPosition.SetPoint(X, Y, Z)
  else if SameText(Key, 'Direction') then
    FTrail.FDirection.SetVector(X, Y, Z)
  else if SameText(Key, 'Up') then
    FTrail.FUp.SetVector(X, Y, Z);
end;
{ @end $803F30 }

{ @routine $803FE4 TOSWBTrailFX_GetBoolProperty }
function TOSWBTrailFX.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'AlphaFade') then
    Result := FTrail.FAlphaFade
  else if SameText(Key, 'Enabled') then
    Result := FTrail.FEnabled
  else if SameText(Key, 'ZWrite') then
    Result := FTrail.FZWrite
  else if SameText(Key, 'ZTest') then
    Result := FTrail.FZTest
  else if SameText(Key, 'UVRepeat') then
    Result := FTrail.FUVRepeat
  else if SameText(Key, 'Finish') then
    Result := FTrail.FFinish
  else if SameText(Key, 'UseDiff') then
    Result := FTrail.FUseDiff
  else if SameText(Key, 'UseTLF') then
    Result := FTrail.FUseTLF
  else if SameText(Key, 'UseAnim') then
    Result := FTrail.FUseAnim
  else if SameText(Key, 'AnimIgnoreBlend') then
    Result := FTrail.FAnimIgnoreBlend
  else
    Result := False;
end;
{ @end $803FE4 }

{ @routine $8041BC TOSWBTrailFX_GetIntProperty }
function TOSWBTrailFX.GetIntProperty(const Key: AnsiString): Integer;
begin
  if SameText(Key, 'VertLimit') then
    Result := FTrail.FVertLimit
  else if SameText(Key, 'AnimIndOnly') then
    Result := FTrail.FAnimIndOnly
  else if SameText(Key, 'AnimStartFrame') then
    Result := FTrail.FAnimStartFrame
  else if SameText(Key, 'AnimEndFrame') then
    Result := FTrail.FAnimEndFrame
  else
    Result := 0;
end;
{ @end $8041BC }

{ @routine $80428C TOSWBTrailFX_GetFloatProperty }
function TOSWBTrailFX.GetFloatProperty(const Key: AnsiString): Single;
begin
  if SameText(Key, 'TimeLimit') then
    Result := FTrail.FTimeLimit
  else if SameText(Key, 'MinDistance') then
    Result := FTrail.FMinDistance
  else if SameText(Key, 'Alpha') then
    Result := FTrail.FAlpha
  else if SameText(Key, 'UVScale') then
    Result := FTrail.FUVScale
  else if SameText(Key, 'MarkWidth') then
    Result := FTrail.FMarkWidth
  else
    Result := 0;
end;
{ @end $80428C }

{ @routine $804394 TOSWBTrailFX_GetStringProperty }
function TOSWBTrailFX.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  if SameText(Key, 'MarkStyle') then
    Result := cTMarkStyle[FTrail.FMarkStyle]
  else if SameText(Key, 'LibMaterialName') then
    Result := FTrail.Material.LibMaterialName
  else if SameText(Key, 'AnimNameOnly') then
    Result := FTrail.FAnimNameOnly
  else
    Result := '';
end;
{ @end $804394 }

{ @routine $804460 TOSWBTrailFX_GetVectorProperty }
procedure TOSWBTrailFX.GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single);
begin
  if SameText(Key, 'Diffuse') then
  begin
    X := FTrail.FDiffuse[0];
    Y := FTrail.FDiffuse[1];
    Z := FTrail.FDiffuse[2];
    W := FTrail.FDiffuse[3];
  end;
end;
{ @end $804460 }

{ @routine $8044C4 TOSWBTrailFX_GetAffineVectorProperty }
procedure TOSWBTrailFX.GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single);
begin
  if SameText(Key, 'Position') then
  begin
    X := FTrail.FPosition.FCoords[0];
    Y := FTrail.FPosition.FCoords[1];
    Z := FTrail.FPosition.FCoords[2];
  end
  else if SameText(Key, 'Direction') then
  begin
    X := FTrail.FDirection.FCoords[0];
    Y := FTrail.FDirection.FCoords[1];
    Z := FTrail.FDirection.FCoords[2];
  end
  else if SameText(Key, 'Up') then
  begin
    X := FTrail.FUp.FCoords[0];
    Y := FTrail.FUp.FCoords[1];
    Z := FTrail.FUp.FCoords[2];
  end;
end;
{ @end $8044C4 }

{ @routine $80459C TOSWBTrailFX_LoadFromStruct }
function TOSWBTrailFX.LoadFromStruct(Node: TOSWParserStruct): Boolean;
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
        (Item.PFXType = pfxTrail) then
        SetManager(TOSWTrailFXManager(Item.FManager));
    end;
    FTrail.SetVertLimit(Node.ReadAsInteger('VertLimit', FTrail.FVertLimit));
    FTrail.SetTimeLimit(Node.ReadAsSingle('TimeLimit', FTrail.FTimeLimit));
    FTrail.SetMinDistance(Node.ReadAsSingle('MinDistance', FTrail.FMinDistance));
    FTrail.SetAlpha(Node.ReadAsSingle('Alpha', FTrail.FAlpha));
    FTrail.SetAlphaFade(Node.ReadAsBoolean('AlphaFade', FTrail.FAlphaFade));
    FTrail.SetUVScale(Node.ReadAsSingle('UVScale', FTrail.FUVScale));
    FTrail.SetMarkStyle(TMarkStyle(GetEnumByName(cTMarkStyle, Node.ReadAsString('MarkStyle', cTMarkStyle[FTrail.FMarkStyle]), Ord(FTrail.FMarkStyle))));
    FTrail.SetMarkWidth(Node.ReadAsSingle('MarkWidth', FTrail.FMarkWidth));
    FTrail.SetEnabled(Node.ReadAsBoolean('Enabled', FTrail.FEnabled));
    FTrail.FZWrite := Node.ReadAsBoolean('ZWrite', FTrail.FZWrite);
    FTrail.FZTest := Node.ReadAsBoolean('ZTest', FTrail.FZTest);
    FTrail.Material.SetLibMaterialName(Node.ReadAsString('LibMaterialName', FTrail.Material.LibMaterialName));
    FTrail.FPosition.SetAsAffineVector(Node.ReadAsAffineVector('Position', FTrail.FPosition.GetAsAffineVector, 3));
    FTrail.FDirection.SetAsAffineVector(Node.ReadAsAffineVector('Direction', FTrail.FDirection.GetAsAffineVector, 3));
    FTrail.FUp.SetAsAffineVector(Node.ReadAsAffineVector('Up', FTrail.FUp.GetAsAffineVector, 3));
    FTrail.FUVRepeat := Node.ReadAsBoolean('UVRepeat', FTrail.FUVRepeat);
    FTrail.FFinish := Node.ReadAsBoolean('Finish', FTrail.FFinish);
    FTrail.FUseDiff := Node.ReadAsBoolean('UseDiff', FTrail.FUseDiff);
    FTrail.FDiffuse := Node.ReadAsVector('Diffuse', FTrail.FDiffuse, 4);
    FTrail.FUseTLF := Node.ReadAsBoolean('UseTLF', FTrail.FUseTLF);
    FTrail.FUseAnim := Node.ReadAsBoolean('UseAnim', FTrail.FUseAnim);
    FTrail.FAnimIgnoreBlend := Node.ReadAsBoolean('AnimIgnoreBlend', FTrail.FAnimIgnoreBlend);
    FTrail.FAnimNameOnly := Node.ReadAsString('AnimNameOnly', FTrail.FAnimNameOnly);
    FTrail.FAnimIndOnly := Node.ReadAsInteger('AnimIndOnly', FTrail.FAnimIndOnly);
    FTrail.FAnimStartFrame := Node.ReadAsInteger('AnimStartFrame', FTrail.FAnimStartFrame);
    FTrail.FAnimEndFrame := Node.ReadAsInteger('AnimEndFrame', FTrail.FAnimEndFrame);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $80459C }

{ @routine $804C3C TOSWBTrailFX_SaveToStruct }
function TOSWBTrailFX.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('LibSourceName', FName);
    if Assigned(FManager) then
      Node.WriteAsString('LibManagerName', FManager.LibManagerName);
    Node.WriteAsInteger('VertLimit', FTrail.FVertLimit);
    Node.WriteAsSingle('TimeLimit', FTrail.FTimeLimit);
    Node.WriteAsSingle('MinDistance', FTrail.FMinDistance);
    Node.WriteAsSingle('Alpha', FTrail.FAlpha);
    Node.WriteAsBoolean('AlphaFade', FTrail.FAlphaFade);
    Node.WriteAsSingle('UVScale', FTrail.FUVScale);
    Node.WriteAsString('MarkStyle', cTMarkStyle[FTrail.FMarkStyle]);
    Node.WriteAsSingle('MarkWidth', FTrail.FMarkWidth);
    Node.WriteAsBoolean('Enabled', FTrail.FEnabled);
    Node.WriteAsBoolean('ZWrite', FTrail.FZWrite);
    Node.WriteAsBoolean('ZTest', FTrail.FZTest);
    Node.WriteAsString('LibMaterialName', FTrail.Material.LibMaterialName);
    Node.WriteAsAffineVector('Position', FTrail.FPosition.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Direction', FTrail.FDirection.GetAsAffineVector, 3);
    Node.WriteAsAffineVector('Up', FTrail.FUp.GetAsAffineVector, 3);
    Node.WriteAsBoolean('UVRepeat', FTrail.FUVRepeat);
    Node.WriteAsBoolean('Finish', FTrail.FFinish);
    Node.WriteAsBoolean('UseDiff', FTrail.FUseDiff);
    Node.WriteAsVector('Diffuse', FTrail.FDiffuse, 4);
    Node.WriteAsBoolean('UseTLF', FTrail.FUseTLF);
    Node.WriteAsBoolean('UseAnim', FTrail.FUseAnim);
    Node.WriteAsBoolean('AnimIgnoreBlend', FTrail.FAnimIgnoreBlend);
    Node.WriteAsString('AnimNameOnly', FTrail.FAnimNameOnly);
    Node.WriteAsInteger('AnimIndOnly', FTrail.FAnimIndOnly);
    Node.WriteAsInteger('AnimStartFrame', FTrail.FAnimStartFrame);
    Node.WriteAsInteger('AnimEndFrame', FTrail.FAnimEndFrame);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $804C3C }

{ @routine $805190 TOSWBTrailFX_Render }
procedure TOSWBTrailFX.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if FTrail.FVisible and OwnerHierarchicalVisibility then
  begin
    FTrail.FAlphaFactor := ClampValue(GetOwnerAlphaBlend, 0, 1);
    FTrail.BuildList(RCI);
    FTrail.FAlphaFactor := 1;
  end;
end;
{ @end $805190 }

{ @routine $8051EC TOSWBTrailFX_PostRender }
procedure TOSWBTrailFX.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
  if Assigned(FManager) and not Assigned(FManager.FRenderer) then
    Render(Buffer, RCI);
end;
{ @end $8051EC }

{ @routine $805210 TOSWTrailFXRenderer_RegisterManager }
procedure TOSWTrailFXRenderer.RegisterManager(Manager: TOSWTrailFXManager);
begin
  if FManagers.IndexOf(Manager) = -1 then
    FManagers.Add(Manager);
end;
{ @end $805210 }

{ @routine $805238 TOSWTrailFXRenderer_UnRegisterManager }
procedure TOSWTrailFXRenderer.UnRegisterManager(Manager: TOSWTrailFXManager);
begin
  FManagers.Remove(Manager);
end;
{ @end $805238 }

{ @routine $805244 TOSWTrailFXRenderer_UnRegisterAll }
procedure TOSWTrailFXRenderer.UnRegisterAll;
begin
  while FManagers.Count > 0 do
    TOSWTrailFXManager(FManagers[FManagers.Count - 1]).SetRenderer(nil);
end;
{ @end $805244 }

{ @routine $805270 TOSWTrailFXRenderer_Create }
constructor TOSWTrailFXRenderer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FManagers := TPersistentObjectList.Create;
end;
{ @end $805270 }

{ @routine $8052C8 TOSWTrailFXRenderer_Destroy }
destructor TOSWTrailFXRenderer.Destroy;
begin
  UnRegisterAll;
  FManagers.Free;
  inherited Destroy;
end;
{ @end $8052C8 }

{ @routine $805300 TOSWTrailFXRenderer_BuildList }
procedure TOSWTrailFXRenderer.BuildList(var RCI: TRenderContextInfo);
var
  I, J: Integer;
  Manager: TOSWTrailFXManager;
  Effect: TOSWBTrailFX;
begin
  glMatrixMode($1700);
  glPushMatrix;
  for I := FManagers.Count - 1 downto 0 do
  begin
    Manager := TOSWTrailFXManager(FManagers.List^[I]);
    for J := Manager.FEffects.Count - 1 downto 0 do
    begin
      Effect := TOSWBTrailFX(Manager.FEffects[J]);
      if not Manager.FVisibilityCulling or
        IsVolumeClipped1(Effect.OwnerBaseSceneObject.GetAbsolutePosition, 0, RCI.Frustum) then
      begin
        glLoadMatrixf(@RCI.ViewMatrix^[0, 0]);
        glMultMatrixf(PGLfloat(Effect.FTrail.MatrixAsAddress));
        Effect.Render(TOSWScene(RCI.Scene).CurrentBuffer, RCI);
      end;
    end;
  end;
  glPopMatrix;
end;
{ @end $805300 }

{ @routine $8053E0 GetOrCreateTrailEffectInCollection }
function GetOrCreateTrailFX(Effects: TOSWObjectEffects; const Name: AnsiString): TOSWBTrailFX; // @identity GetOrCreateTrailEffectInCollection
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Effects.IndexOfClass(TOSWBTrailFX);
    if Index >= 0 then
      Result := TOSWBTrailFX(Effects.GetEffect(Index))
    else
      Result := TOSWBTrailFX.Create(Effects);
  end
  else
  begin
    Index := Effects.IndexOfName(Name, TOSWBTrailFX);
    if Index >= 0 then
      Result := Effects.GetEffect(Index) as TOSWBTrailFX
    else
    begin
      Result := TOSWBTrailFX.Create(Effects);
      Result.SetName(Name);
    end;
  end;
end;
{ @end $8053E0 }

{ @routine $80546C GetOrCreateTrailFX }
function GetOrCreateTrailFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;
begin
  Result := GetOrCreateTrailFX(Owner.Effects, Name);
end;
{ @end $80546C }

{ @routine $805484 GetTrailFX }
function GetTrailFX(Owner: TOSWBaseSceneObject; const Name: AnsiString): TOSWBTrailFX;
var
  Index: Integer;
begin
  if Name = '' then
  begin
    Index := Owner.Effects.IndexOfClass(TOSWBTrailFX);
    if Index >= 0 then
      Result := TOSWBTrailFX(Owner.Effects.GetEffect(Index))
    else
      Result := nil;
  end
  else
  begin
    Index := Owner.Effects.IndexOfName(Name, TOSWBTrailFX);
    if Index >= 0 then
      Result := Owner.Effects.GetEffect(Index) as TOSWBTrailFX
    else
      Result := nil;
  end;
end;
{ @end $805484 }

// @unit-initialization $805548
initialization
  RegisterOSWCollectionItemClass(TOSWBTrailFX);
// @unit-finalization $8054F8
finalization
  UnregisterOSWCollectionItemClass(TOSWBTrailFX);
end.

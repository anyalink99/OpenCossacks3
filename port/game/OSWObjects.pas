unit OSWObjects;
{$I oc3.inc}

{ Basic scene objects of the OSW engine (a fork of the GLScene objects unit): dummy cube, sprite (extended with
  life colours, scale/rotation lerps, texture scrolling and alpha fading), line base, noded lines, lines, quadric
  object and sphere. Ported from this repository's decomp/ recovery and the game binary (0x875028..0x879420).
  Field order and types follow the native classes (InstanceSize: DummyCube $C8, Sprite $17C, LinesNode $20,
  LineBase $DC, NodedLines $100, Lines $114, QuadricObject $AC, Sphere $C4). None of these objects is written as
  raw memory: the published properties are streamed by the VCL/LCL filer, the line style by the OSW serializer. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWOpenGL, OSWXOpenGL, OSWMisc, OSWState, OSWContext,
  OSWTexture, OSWScene, OSWSilhouette, OSWVectorLists, OSWSpline, OSWSerializer;

type
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;

  { ------------------------------------------------------------------ TOSWDummyCube (VMT 0x8739A4) }
  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FCubeSize: Single;                                                   { B0 }
    FEdgeColor: TOSWColor;                                               { B4 }
    FVisibleAtRunTime: Boolean;                                          { B8 }
    FAmalgamate: Boolean;                                                { B9 }
    FGroupList: TOSWListHandle;                                          { BC }
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent;        { C0 }
    procedure SetCubeSize(const Val: Single);                            { 0x875708 }
    procedure SetEdgeColor(const Val: TOSWColor);                        { 0x875734 }
    procedure SetVisibleAtRunTime(const Val: Boolean);                   { 0x875758 }
    procedure SetAmalgamate(const Val: Boolean);                         { 0x875770 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x8753B8 }
    destructor Destroy; override;                                        { 0x875450 }
    procedure Assign(Source: TPersistent); override;                     { 0x87548C }
    function Sub_004CA690: TVector; override;                            { 0x8754E0 AxisAlignedDimensionsUnscaled }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;                { 0x875510 RayCastIntersect }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;       { 0x87551C BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x875544 DoRender }
    procedure Sub_004CB85C; override;                                    { 0x875644 StructureChanged }
    function Sub_004CA590: TVector; override;                            { 0x875664 BarycenterAbsolutePosition }
  published
    property CubeSize: Single read FCubeSize write SetCubeSize;
    property EdgeColor: TOSWColor read FEdgeColor write SetEdgeColor;
    property VisibleAtRunTime: Boolean read FVisibleAtRunTime write SetVisibleAtRunTime default False;
    property Amalgamate: Boolean read FAmalgamate write SetAmalgamate default False;
    property CamInvarianceMode default cimNone;
    property OnVisibilityDetermination: TOSWVisibilityDeterminationEvent read FOnVisibilityDetermination
      write FOnVisibilityDetermination;
  end;

  { ------------------------------------------------------------------ TOSWSprite (VMT 0x873BD4) }
  TOSWSprite = class(TOSWCustomSceneObject)
  private
    FWidth: Single;                                                      { A8 }
    FHeight: Single;                                                     { AC }
    FRotation: Single;                                                   { B0 }
    FTurn: Single;                                                       { B4 }
    FAlphaChannel: Single;                                               { B8 }
    FMirrorU: Boolean;                                                   { BC }
    FMirrorV: Boolean;                                                   { BD }
    FNoZWrite: Boolean;                                                  { BE }
    FNoZTest: Boolean;                                                   { BF }
    FUseLifeColor: Boolean;                                              { C0 }
    FLerpScale: Boolean;                                                 { C1 }
    FLerpRotation: Boolean;                                              { C2 }
    FStartScale: Single;                                                 { C4 }
    FStartRotation: Single;                                              { C8 }
    FStartColor: TOSWColor;                                              { CC }
    FStartTime: Single;                                                  { D0 }
    FStartPower: Single;                                                 { D4 }
    FLifeColor: TOSWColor;                                               { D8 }
    FLifeTime: Single;                                                   { DC }
    FEndScale: Single;                                                   { E0 }
    FEndRotation: Single;                                                { E4 }
    FEndColor: TOSWColor;                                                { E8 }
    FEndTime: Single;                                                    { EC }
    FEndPower: Single;                                                   { F0 }
    FBirthTime: Single;                                                  { F4 }
    FCurrTime: Single;                                                   { F8 }
    FOnEndTimeReached: TNotifyEvent;                                     { 100 }
    FTimeLoop: Boolean;                                                  { 108 }
    FTimeLoopBackward: Boolean;                                          { 109 }
    FTimeBounceBackward: Boolean;                                        { 10A }
    FSleepTime: Single;                                                  { 10C }
    FStartOffset: TAffineVector;                                         { 110 }
    FEndOffset: TAffineVector;                                           { 11C }
    FUseOffset: Boolean;                                                 { 128 }
    FOffsetAfterRotation: Boolean;                                       { 129 }
    FTexScale: TAffineVector;                                            { 12C }
    FTexScroll: TAffineVector;                                           { 138 }
    FTexOffset: TAffineVector;                                           { 144 }
    FTurnTime: Single;                                                   { 150 }
    FTurnDelta: Single;                                                  { 154 }
    FScrollTime: Single;                                                 { 158 }
    FScrollDelta: Single;                                                { 15C }
    FAlphaStartFactor: Single;                                           { 160 }
    FAlphaEndFactor: Single;                                             { 164 }
    FAlphaTime: Single;                                                  { 168 }
    FAlphaDelta: Single;                                                 { 16C }
    FAlphaPower: Single;                                                 { 170 }
    FAlphaReset: Boolean;                                                { 174 }
    FAlphaDisabled: Boolean;                                             { 175 }
    FAlphaInvisible: Boolean;                                            { 176 }
    FEnabled: Boolean;                                                   { 177 }
    FAlphaBlend: Single;                                                 { 178 }
    procedure SetWidth(const Val: Single);                               { 0x876B7C }
    procedure SetHeight(const Val: Single);                              { 0x876B9C }
    procedure SetRotation(const Val: Single);                            { 0x876BBC }
    procedure SetAlphaChannel(const Val: Single);                        { 0x876BDC }
    function IsStoredAlphaChannel: Boolean;                              { 0x876C38 }
    procedure SetNoZWrite(const Val: Boolean);                           { 0x876C54 }
    procedure SetNoZTest(const Val: Boolean);                            { 0x876C5C }
    procedure SetMirrorU(const Val: Boolean);                            { 0x876C64 }
    procedure SetMirrorV(const Val: Boolean);                            { 0x876C6C }
    function GetFrontProperties: TOSWFaceProperties;                     { 0x876C74 }
    procedure SetStartColor(const Val: TOSWColor);                       { 0x876C8C }
    procedure SetLifeColor(const Val: TOSWColor);                        { 0x876C98 }
    procedure SetEndColor(const Val: TOSWColor);                         { 0x876CA4 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x87579C }
    destructor Destroy; override;                                        { 0x875A1C }
    procedure Sub_00875A64(Source: TPersistent);                         { AssignProperties }
    procedure Assign(Source: TPersistent); override;                     { 0x875D78 }
    function Sub_004CA690: TVector; override;                            { 0x875DBC AxisAlignedDimensionsUnscaled }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;       { 0x875E00 BuildList }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x8767D4 DoRender }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override; { 0x8767FC DoProgress }
    procedure Sub_00876CB0(const Val: Single);                           { SetSquareSize }
    function Sub_00876CCC: TVector;                                      { current colour }
    function Sub_00876E48: Single;                                       { current scale factor }
    function Sub_00876FB4: Single;                                       { current rotation }
    function Sub_00877100: TAffineVector;                                { current offset }
    property StartOffset: TAffineVector read FStartOffset write FStartOffset;
    property EndOffset: TAffineVector read FEndOffset write FEndOffset;
    property UseOffset: Boolean read FUseOffset write FUseOffset;
    property OffsetAfterRotation: Boolean read FOffsetAfterRotation write FOffsetAfterRotation;
    property TexScale: TAffineVector read FTexScale write FTexScale;
    property TexScroll: TAffineVector read FTexScroll write FTexScroll;
    property TexOffset: TAffineVector read FTexOffset write FTexOffset;
  published
    property Material;
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property Rotation: Single read FRotation write SetRotation;
    property Turn: Single read FTurn write FTurn;
    property AlphaChannel: Single read FAlphaChannel write SetAlphaChannel stored IsStoredAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write SetNoZWrite;
    property NoZTest: Boolean read FNoZTest write SetNoZTest;
    property MirrorU: Boolean read FMirrorU write SetMirrorU default False;
    property MirrorV: Boolean read FMirrorV write SetMirrorV default False;
    property FrontProperties: TOSWFaceProperties read GetFrontProperties;
    property UseLifeColor: Boolean read FUseLifeColor write FUseLifeColor;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StartTime: Single read FStartTime write FStartTime;
    property StartPower: Single read FStartPower write FStartPower;
    property LifeColor: TOSWColor read FLifeColor write SetLifeColor;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property EndColor: TOSWColor read FEndColor write SetEndColor;
    property EndTime: Single read FEndTime write FEndTime;
    property EndPower: Single read FEndPower write FEndPower;
    property BirthTime: Single read FBirthTime write FBirthTime;
    property CurrTime: Single read FCurrTime write FCurrTime;
    property OnEndTimeReached: TNotifyEvent read FOnEndTimeReached write FOnEndTimeReached;
    property TimeLoop: Boolean read FTimeLoop write FTimeLoop;
    property TimeLoopBackward: Boolean read FTimeLoopBackward write FTimeLoopBackward;
    property TimeBounceBackward: Boolean read FTimeBounceBackward write FTimeBounceBackward;
    property LerpScale: Boolean read FLerpScale write FLerpScale;
    property LerpRotation: Boolean read FLerpRotation write FLerpRotation;
    property StartScale: Single read FStartScale write FStartScale;
    property StartRotation: Single read FStartRotation write FStartRotation;
    property EndScale: Single read FEndScale write FEndScale;
    property EndRotation: Single read FEndRotation write FEndRotation;
    property SleepTime: Single read FSleepTime write FSleepTime;
    property TurnTime: Single read FTurnTime write FTurnTime;
    property TurnDelta: Single read FTurnDelta write FTurnDelta;
    property ScrollTime: Single read FScrollTime write FScrollTime;
    property ScrollDelta: Single read FScrollDelta write FScrollDelta;
    property AlphaStartFactor: Single read FAlphaStartFactor write FAlphaStartFactor;
    property AlphaEndFactor: Single read FAlphaEndFactor write FAlphaEndFactor;
    property AlphaTime: Single read FAlphaTime write FAlphaTime;
    property AlphaDelta: Single read FAlphaDelta write FAlphaDelta;
    property AlphaPower: Single read FAlphaPower write FAlphaPower;
    property AlphaReset: Boolean read FAlphaReset write FAlphaReset;
    property AlphaDisabled: Boolean read FAlphaDisabled write FAlphaDisabled;
    property AlphaInvisible: Boolean read FAlphaInvisible write FAlphaInvisible;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AlphaBlend: Single read FAlphaBlend write FAlphaBlend;
  end;

  { ------------------------------------------------------------------ lines }
  TLineNodesAspect = (lnaInvisible, lnaAxes, lnaCube, lnaDodecahedron);
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);
  TLinesOption = (loUseNodeColorForLines, loColorLogicXor);
  TLinesOptions = set of TLinesOption;

  TOSWLinesNodes = class;

  { VMT 0x87447C }
  TOSWLinesNode = class(TOSWNode)
  private
    FColor: TOSWColor;                                                   { 1C }
    procedure SetColor(Value: TOSWColor);                                { 0x8778F8 }
    procedure OnColorChange(Sender: TObject);                            { 0x877904 }
    function IsStoredColor: Boolean;                                     { 0x87791C }
  public
    constructor Create(ACollection: TCollection); override;              { 0x87780C }
    destructor Destroy; override;                                        { 0x877898 }
    procedure Assign(Source: TPersistent); override;                     { 0x8778C8 }
  published
    property Color: TOSWColor read FColor write SetColor stored IsStoredColor;
  end;

  { VMT 0x874544 }
  TOSWLinesNodes = class(TOSWNodes)
  public
    constructor Create(AOwner: TComponent); overload;                    { 0x877950 }
    procedure Sub_00890F6C; override;                                    { 0x87798C NotifyChange }
  end;

  { VMT 0x8745F8 }
  TOSWLineBase = class(TOSWImmaterialSceneObject)
  private
    FLineColor: TOSWColor;                                               { A8 }
    FLinePattern: Word;                                                  { AC }
    FLineWidth: Single;                                                  { B0 }
    FAntiAliased: Boolean;                                               { B4 }
    { line style saved by SetupLineStyle, restored by RestoreLineStyle }
    FOldLineWidth: Single;                                               { B8 }
    FOldStippleFactor: LongInt;                                          { BC }
    FOldStipplePattern: Word;                                            { C0 }
    FOldColor: TVector;                                                  { C4 }
    FOldBlendSrc: Byte;                                                  { D4 }
    FOldBlendDst: Byte;                                                  { D5 }
    FOldLighting: Boolean;                                               { D6 }
    FOldLineSmooth: Boolean;                                             { D7 }
    FOldLineStipple: Boolean;                                            { D8 }
    FOldBlend: Boolean;                                                  { D9 }
    procedure SetLineColor(const Value: TOSWColor);                      { 0x877384 }
    procedure SetLinePattern(const Value: Word);                         { 0x8773A4 }
    procedure SetLineWidth(const Val: Single);                           { 0x8773C0 }
    function StoreLineWidth: Boolean;                                    { 0x8773EC }
    procedure SetAntiAliased(const Val: Boolean);                        { 0x877408 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x8772B4 }
    destructor Destroy; override;                                        { 0x877330 }
    procedure Sub_00890854(Sender: TObject); override;                   { 0x877360 NotifyChange }
    procedure Assign(Source: TPersistent); override;                     { 0x877420 }
    procedure Sub_00877478(var rci: TRenderContextInfo);                 { SetupLineStyle }
    procedure Sub_00877624(var rci: TRenderContextInfo);                 { RestoreLineStyle }
    function Sub_008776B8(Node: TOSWParserStruct): Boolean;              { load the line style from a parser node }
  published
    property AntiAliased: Boolean read FAntiAliased write SetAntiAliased default False;
    property LineColor: TOSWColor read FLineColor write SetLineColor;
    property LinePattern: Word read FLinePattern write SetLinePattern default $FFFF;
    property LineWidth: Single read FLineWidth write SetLineWidth stored StoreLineWidth;
    property Visible;
  end;

  { VMT 0x8747E4 }
  TOSWNodedLines = class(TOSWLineBase)
  private
    FNodes: TOSWLinesNodes;                                              { E0 }
    FNodesAspect: TLineNodesAspect;                                      { E4 }
    FNodeColor: TOSWColor;                                               { E8 }
    FNodeSize: Single;                                                   { EC }
    FOldNodeColor: TVector;                                              { F0 }
    procedure SetNodesAspect(const Value: TLineNodesAspect);             { 0x877AA8 }
    procedure SetNodeColor(const Value: TOSWColor);                      { 0x877AC0 }
    procedure OnNodeColorChanged(Sender: TObject);                       { 0x877AE0 }
    procedure SetNodeSize(const Val: Single);                            { 0x877B70 }
    function StoreNodeSize: Boolean;                                     { 0x877BAC }
  protected
    procedure Sub_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor); { DrawNode }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x8779C0 }
    destructor Destroy; override;                                        { 0x877A6C }
    procedure SetNodes(const ANodes: TOSWLinesNodes);                    { 0x877B54 }
    procedure Assign(Source: TPersistent); override;                     { 0x877BC8 }
    function Sub_004CA690: TVector; override;                            { 0x877D34 AxisAlignedDimensionsUnscaled }
    procedure Sub_00877D88(const Value: TVector);                        { AddNode }
  published
    property Nodes: TOSWLinesNodes read FNodes write SetNodes;
    property NodeColor: TOSWColor read FNodeColor write SetNodeColor;
    property NodesAspect: TLineNodesAspect read FNodesAspect write SetNodesAspect default lnaAxes;
    property NodeSize: Single read FNodeSize write SetNodeSize stored StoreNodeSize;
  end;

  { VMT 0x874A14 }
  TOSWLines = class(TOSWNodedLines)
  private
    FDivision: Integer;                                                  { 100 }
    FSplineMode: TLineSplineMode;                                        { 104 }
    FOptions: TLinesOptions;                                             { 105 }
    FNURBSOrder: Integer;                                                { 108 }
    FNURBSTolerance: Single;                                             { 10C }
    FNURBSKnots: TSingleList;                                            { 110 }
    procedure SetDivision(const Value: Integer);                         { 0x877E4C }
    procedure SetOptions(const Val: TLinesOptions);                      { 0x877E74 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x877DB0 }
    destructor Destroy; override;                                        { 0x877E1C }
    procedure SetSplineMode(const Val: TLineSplineMode);                 { 0x877E8C }
    procedure Assign(Source: TPersistent); override;                     { 0x877EA4 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;       { 0x877F38 BuildList }
    property NURBSKnots: TSingleList read FNURBSKnots;
    property NURBSOrder: Integer read FNURBSOrder write FNURBSOrder;
    property NURBSTolerance: Single read FNURBSTolerance write FNURBSTolerance;
  published
    property Division: Integer read FDivision write SetDivision default 10;
    property SplineMode: TLineSplineMode read FSplineMode write SetSplineMode default lsmLines;
    property Options: TLinesOptions read FOptions write SetOptions;
  end;

type
  { Seventh route (class-metadata-witness-7): the quadric objects of the OSW fork (GLScene TGLQuadricObject /
    TGLSphere). Every own field but one is a published property's field accessor (RTTI); each property setter is
    the installed static method at its native PropInfo address (dep_<VA> boundary). The enumerations' and
    subranges' TypeInfo name OSWObjects; names of the fields are those of the GLScene ancestor. TOSWSphere's own
    fields start at $B0, not at the parent's InstanceSize $AC: Delphi 7 aligns the start of a class's own field
    block to the largest field alignment of its ancestors (8: TOSWBaseSceneObject's method pointers under $A8);
    the 4-byte hole is no field (a witness with an extra Integer there has InstanceSize $C8, the native one $C4). }
  TNormalSmoothing = (nsFlat, nsSmooth, nsNone);
  TCapType = (ctNone, ctCenter, ctFlat);
  TAngleLimit1 = -90..90;
  TAngleLimit2 = 0..360;

  TOSWQuadricObject = class(TOSWCustomSceneObject)
  private
    FNormals: TNormalSmoothing;                                          { A8 }
    FNormalDirection: TNormalDirection;                                  { A9 }
    procedure SetNormals(const Value: TNormalSmoothing);                 { 0x878658 }
    procedure SetNormalDirection(const Value: TNormalDirection);         { 0x878670 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x878614 }
    procedure Assign(Source: TPersistent); override;                     { 0x878688 }
  published
    property Normals: TNormalSmoothing read FNormals write SetNormals default nsSmooth;
    property NormalDirection: TNormalDirection read FNormalDirection write SetNormalDirection default ndOutside;
  end;

  TOSWSphere = class(TOSWQuadricObject)
  private
    FRadius: Single;                                                     { B0 }
    FSlices, FStacks: Integer;                                           { B4, B8 }
    FTop: TAngleLimit1;                                                  { BC }
    FBottom: TAngleLimit1;                                               { BD }
    FStart: TAngleLimit2;                                                { BE }
    FStop: TAngleLimit2;                                                 { C0 }
    FTopCap, FBottomCap: TCapType;                                       { C2, C3 }
    procedure SetBottom(const Value: TAngleLimit1);                      { 0x879220 }
    procedure SetBottomCap(const Value: TCapType);                       { 0x879238 }
    procedure SetRadius(const Value: Single);                            { 0x879250 }
    procedure SetSlices(Value: Integer);                                 { 0x87927C }
    procedure SetStacks(Value: Integer);                                 { 0x8792A4 }
    procedure SetStart(const Value: TAngleLimit2);                       { 0x8792CC }
    procedure SetStop(const Value: TAngleLimit2);                        { 0x8792E8 }
    procedure SetTop(const Value: TAngleLimit1);                         { 0x879304 }
    procedure SetTopCap(const Value: TCapType);                          { 0x87931C }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x8786CC }
    procedure Assign(Source: TPersistent); override;                     { 0x879334 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;       { 0x878740 BuildList }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;                { 0x878FEC RayCastIntersect }
    function Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; { 0x8790A8 }
    function Sub_004CA690: TVector; override;                            { 0x8793B8 AxisAlignedDimensionsUnscaled }
  published
    property Bottom: TAngleLimit1 read FBottom write SetBottom default -90;
    property BottomCap: TCapType read FBottomCap write SetBottomCap default ctNone;
    property Radius: Single read FRadius write SetRadius;
    property Slices: Integer read FSlices write SetSlices default 16;
    property Stacks: Integer read FStacks write SetStacks default 16;
    property Start: TAngleLimit2 read FStart write SetStart default 0;
    property Stop: TAngleLimit2 read FStop write SetStop default 360;
    property Top: TAngleLimit1 read FTop write SetTop default 90;
    property TopCap: TCapType read FTopCap write SetTopCap default ctNone;
  end;

procedure Sub_00875028(var rci: TRenderContextInfo; Stipple: Boolean; const Color: TVector; Size: Single); { CubeWireframeBuildList }
procedure Sub_00875304;                                                  { DodecahedronBuildList }
procedure CubeWireframeBuildList(var rci: TRenderContextInfo; Stipple: Boolean; const Color: TVector; Size: Single); inline;
procedure DodecahedronBuildList; inline;

implementation

uses
  XDateTimeManager;

type
  { access to the protected TPersistent.GetOwner of a collection (a dynamic method in the game's VCL) }
  TCollectionAccess = class(TCollection);

{ ------------------------------------------------------------------ standalone }

{ 0x875028 }
procedure Sub_00875028(var rci: TRenderContextInfo; Stipple: Boolean; const Color: TVector; Size: Single);
var
  LineWidth: Single;
  StippleFactor: LongInt;
  StipplePattern: Word;
  ColorMaterialFace, ColorMaterialMode: LongWord;
  BlendSrc, BlendDst: Byte;
  OldLighting, OldLineSmooth, OldLineStipple, OldBlend, OldColorMaterial: Boolean;
  OldColor: TVector;
  A, B: Single;
begin
  OldLighting := stLighting in rci.GLStates.States;
  OldLineSmooth := stLineSmooth in rci.GLStates.States;
  LineWidth := rci.GLStates.LineWidth;
  OldColorMaterial := stColorMaterial in rci.GLStates.States;
  ColorMaterialFace := rci.GLStates.ColorMaterialFace;
  ColorMaterialMode := rci.GLStates.ColorMaterialMode;
  glGetFloatv(GL_CURRENT_COLOR, @OldColor);
  rci.GLStates.Sub_0088EFE8(stLighting);
  rci.GLStates.Sub_0088EF90(stLineSmooth);
  if Stipple then
  begin
    OldLineStipple := stLineStipple in rci.GLStates.States;
    OldBlend := stBlend in rci.GLStates.States;
    BlendSrc := Ord(rci.GLStates.BlendSrc);
    BlendDst := Ord(rci.GLStates.BlendDst);
    StippleFactor := rci.GLStates.LineStippleFactor;
    StipplePattern := rci.GLStates.LineStipplePattern;
    rci.GLStates.Sub_0088EF90(stLineStipple);
    rci.GLStates.Sub_0088EF90(stBlend);
    rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
    rci.GLStates.Sub_0088FBE8(1);
    rci.GLStates.Sub_0088FC08($CCCC);
  end;
  rci.GLStates.Sub_0088FBC0(1.0);
  A := 0.5 * Size;
  B := -A;
  rci.GLStates.Sub_0088F7BC;
  rci.GLStates.Sub_0088FC8C($404, $1600);
  rci.GLStates.Sub_0088EF90(stColorMaterial);
  glColor4fv(@Color);
  glBegin(GL_LINE_STRIP);
  glVertex3f(A, B, B);
  glVertex3f(A, A, B);
  glVertex3f(A, A, A);
  glVertex3f(A, B, A);
  glVertex3f(A, B, B);
  glVertex3f(B, B, B);
  glVertex3f(B, B, A);
  glVertex3f(B, A, A);
  glVertex3f(B, A, B);
  glVertex3f(A, A, B);
  glEnd;
  glBegin(GL_LINES);
  glVertex3f(A, A, A);
  glVertex3f(B, A, A);
  glVertex3f(B, B, B);
  glVertex3f(B, A, B);
  glVertex3f(A, B, A);
  glVertex3f(B, B, A);
  glEnd;
  glColor4fv(@OldColor);
  rci.GLStates.Sub_0088F0E0(stColorMaterial, OldColorMaterial);
  rci.GLStates.Sub_0088FC8C(ColorMaterialFace, ColorMaterialMode);
  rci.GLStates.Sub_0088FBC0(LineWidth);
  if Stipple then
  begin
    rci.GLStates.Sub_0088FC08(StipplePattern);
    rci.GLStates.Sub_0088FBE8(StippleFactor);
    rci.GLStates.Sub_0088F0E0(stBlend, OldBlend);
    rci.GLStates.Sub_0088FB78(BlendSrc, BlendDst);
    rci.GLStates.Sub_0088F0E0(stLineStipple, OldLineStipple);
  end;
  rci.GLStates.Sub_0088F0E0(stLineSmooth, OldLineSmooth);
  rci.GLStates.Sub_0088F0E0(stLighting, OldLighting);
end;

procedure CubeWireframeBuildList(var rci: TRenderContextInfo; Stipple: Boolean; const Color: TVector; Size: Single);
begin
  Sub_00875028(rci, Stipple, Color, Size);
end;

const
  cDodecahedronVertices: packed array[0..19] of TAffineVector = (
    (-0.4854101836681366, 0.0, 0.18541020154953003),
    (-0.4854101836681366, 0.0, -0.18541020154953003),
    (0.4854101836681366, 0.0, -0.18541020154953003),
    (0.4854101836681366, 0.0, 0.18541020154953003),
    (0.18541020154953003, -0.4854101836681366, 0.0),
    (-0.18541020154953003, -0.4854101836681366, 0.0),
    (-0.18541020154953003, 0.4854101836681366, 0.0),
    (0.18541020154953003, 0.4854101836681366, 0.0),
    (0.0, 0.18541020154953003, -0.4854101836681366),
    (0.0, -0.18541020154953003, -0.4854101836681366),
    (0.0, -0.18541020154953003, 0.4854101836681366),
    (0.0, 0.18541020154953003, 0.4854101836681366),
    (-0.30000001192092896, -0.30000001192092896, 0.30000001192092896),
    (-0.30000001192092896, -0.30000001192092896, -0.30000001192092896),
    (0.30000001192092896, -0.30000001192092896, -0.30000001192092896),
    (0.30000001192092896, -0.30000001192092896, 0.30000001192092896),
    (-0.30000001192092896, 0.30000001192092896, 0.30000001192092896),
    (-0.30000001192092896, 0.30000001192092896, -0.30000001192092896),
    (0.30000001192092896, 0.30000001192092896, -0.30000001192092896),
    (0.30000001192092896, 0.30000001192092896, 0.30000001192092896));
  cDodecahedronPolygons: packed array[0..11] of packed array[0..4] of Byte = (
    (0, 12, 10, 11, 16), (1, 17, 8, 9, 13), (2, 14, 9, 8, 18), (3, 19, 11, 10, 15),
    (4, 14, 2, 3, 15), (5, 12, 0, 1, 13), (6, 17, 1, 0, 16), (7, 19, 3, 2, 18),
    (8, 17, 6, 7, 18), (9, 14, 4, 5, 13), (10, 12, 5, 4, 15), (11, 19, 7, 6, 16));

{ 0x875304 }
procedure Sub_00875304;
var
  I, J: Integer;
  N: TAffineVector;
  FaceIndices: PByteArray;
begin
  for I := 0 to 11 do
  begin
    FaceIndices := @cDodecahedronPolygons[I];
    Sub_004A5654(cDodecahedronVertices[FaceIndices^[0]], cDodecahedronVertices[FaceIndices^[1]],
      cDodecahedronVertices[FaceIndices^[2]], N);
    glNormal3fv(@N);
    glBegin(GL_TRIANGLES);
    for J := 1 to 3 do
    begin
      glVertex3fv(@cDodecahedronVertices[FaceIndices^[0]]);
      glVertex3fv(@cDodecahedronVertices[FaceIndices^[J]]);
      glVertex3fv(@cDodecahedronVertices[FaceIndices^[J + 1]]);
    end;
    glEnd;
  end;
end;

procedure DodecahedronBuildList;
begin
  Sub_00875304;
end;

{ ------------------------------------------------------------------ TOSWDummyCube }

constructor TOSWDummyCube.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];                 { byte $01 at 0x87544C }
  FCubeSize := 1;
  FEdgeColor := TOSWColor.Create(Self);
  FEdgeColor.Sub_004E9A58(clrWhite);
  FGroupList := TOSWListHandle.Create;
  CamInvarianceMode := cimNone;
end;

destructor TOSWDummyCube.Destroy;
begin
  FGroupList.Free;
  FEdgeColor.Free;
  inherited Destroy;
end;

procedure TOSWDummyCube.Assign(Source: TPersistent);
begin
  if Source is TOSWDummyCube then
  begin
    FCubeSize := TOSWDummyCube(Source).FCubeSize;
    FEdgeColor.Sub_004E9A90(TOSWDummyCube(Source).FEdgeColor.Color);
    FVisibleAtRunTime := TOSWDummyCube(Source).FVisibleAtRunTime;
  end;
  inherited Assign(Source);
end;

function TOSWDummyCube.Sub_004CA690: TVector;
begin
  Result[0] := 0.5 * Abs(FCubeSize);
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;

function TOSWDummyCube.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  Result := False;
end;

procedure TOSWDummyCube.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  if (csDesigning in ComponentState) or FVisibleAtRunTime then
    Sub_00875028(rci, True, FEdgeColor.Color, FCubeSize);
end;

procedure TOSWDummyCube.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if (not Assigned(FOnVisibilityDetermination)) or FOnVisibilityDetermination(Self, rci) then
  begin
    if FAmalgamate and (not rci.amalgamating) then
    begin
      if FGroupList.Handle = 0 then
      begin
        FGroupList.Sub_004C06C0;
        glNewList(FGroupList.Handle, GL_COMPILE);
        rci.amalgamating := True;
        try
          inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
        finally
          rci.amalgamating := False;
          glEndList;
        end;
      end;
      glCallList(FGroupList.Handle);
    end
    else
      inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  end;
end;

procedure TOSWDummyCube.Sub_004CB85C;
begin
  if FAmalgamate then
    FGroupList.Sub_004C0710;
  inherited Sub_004CB85C;
end;

function TOSWDummyCube.Sub_004CA590: TVector;
var
  I: Integer;
begin
  if Sub_004C9D90 > 0 then
  begin
    Result := Sub_004C9D70(0).Sub_004CA590;
    for I := 1 to Sub_004C9D90 - 1 do
      Result := Sub_004A238C(Result, Sub_004C9D70(I).Sub_004CA590);
    Sub_004A35F4(Result, 1 / Sub_004C9D90);
  end
  else
    Result := Sub_004CA428;
end;

procedure TOSWDummyCube.SetCubeSize(const Val: Single);
begin
  if Val = FCubeSize then Exit;
  FCubeSize := Val;
  Sub_004CB85C;
end;

procedure TOSWDummyCube.SetEdgeColor(const Val: TOSWColor);
begin
  if Val <> FEdgeColor then
  begin
    FEdgeColor.Assign(Val);
    Sub_004CB85C;
  end;
end;

procedure TOSWDummyCube.SetVisibleAtRunTime(const Val: Boolean);
begin
  if FVisibleAtRunTime <> Val then
  begin
    FVisibleAtRunTime := Val;
    Sub_004CB85C;
  end;
end;

procedure TOSWDummyCube.SetAmalgamate(const Val: Boolean);
begin
  if Val = FAmalgamate then Exit;
  FAmalgamate := Val;
  if not Val then
    FGroupList.Sub_004C0710;
  inherited Sub_004CB85C;
end;

{ ------------------------------------------------------------------ TOSWSprite }

constructor TOSWSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];   { byte $09 at 0x875A18 }
  FAlphaChannel := 1;
  FWidth := 1;
  FHeight := 1;
  FUseLifeColor := True;
  FStartColor := TOSWColor.Create(Self, clrWhite, nil);
  FStartTime := 0;
  FStartPower := 1;
  FLifeColor := TOSWColor.Create(Self, clrWhite, nil);
  FLifeTime := 0;
  FEndColor := TOSWColor.Create(Self, clrWhite, nil);
  FEndTime := 0;
  FEndPower := 1;
  FBirthTime := 0;
  FCurrTime := 0;
  FOnEndTimeReached := nil;
  FTimeLoop := False;
  FTimeLoopBackward := False;
  FTimeBounceBackward := False;
  FTurn := 0;
  FLerpScale := False;
  FLerpRotation := False;
  FStartScale := 1;
  FStartRotation := 0;
  FEndScale := 1;
  FEndRotation := 0;
  FSleepTime := 0;
  FStartOffset := NullVector;
  FEndOffset := NullVector;
  FUseOffset := False;
  FOffsetAfterRotation := False;
  FTexScale := XYZVector;
  FTexScroll := NullVector;
  FTexOffset := NullVector;
  FTurnTime := 0;
  FTurnDelta := 0;
  FScrollTime := 0;
  FScrollDelta := 0;
  FAlphaStartFactor := 1;
  FAlphaEndFactor := 0;
  FAlphaTime := 0;
  FAlphaDelta := 0;
  FAlphaPower := 1;
  FAlphaReset := False;
  FAlphaDisabled := False;
  FAlphaInvisible := False;
  FEnabled := True;
  FAlphaBlend := 1;
end;

destructor TOSWSprite.Destroy;
begin
  FStartColor.Free;
  FLifeColor.Free;
  FEndColor.Free;
  inherited Destroy;
end;

procedure TOSWSprite.Sub_00875A64(Source: TPersistent);
var
  S: TOSWSprite;
  R: TMatrix;
begin
  if Source is TOSWSprite then
  begin
    S := TOSWSprite(Source);
    FWidth := S.FWidth;
    FHeight := S.FHeight;
    FRotation := S.FRotation;
    FTurn := S.FTurn;
    FAlphaChannel := S.FAlphaChannel;
    FNoZWrite := S.FNoZWrite;
    FNoZTest := S.FNoZTest;
    FMirrorU := S.FMirrorU;
    FMirrorV := S.FMirrorV;
    FUseLifeColor := S.FUseLifeColor;
    SetStartColor(S.FStartColor);
    FStartTime := S.FStartTime;
    FStartPower := S.FStartPower;
    SetLifeColor(S.FLifeColor);
    FLifeTime := S.FLifeTime;
    SetEndColor(S.FEndColor);
    FEndTime := S.FEndTime;
    FEndPower := S.FEndPower;
    FTimeLoop := S.FTimeLoop;
    FTimeLoopBackward := S.FTimeLoopBackward;
    FTimeBounceBackward := S.FTimeBounceBackward;
    Material.Sub_004EF2C0(S.Material.FLibMaterialName);
    R := S.Sub_004CC268;
    Sub_004CC298(R);
    SetVisible(S.Visible);
    FLerpScale := S.FLerpScale;
    FLerpRotation := S.FLerpRotation;
    FStartScale := S.FStartScale;
    FStartRotation := S.FStartRotation;
    FEndScale := S.FEndScale;
    FEndRotation := S.FEndRotation;
    FSleepTime := S.FSleepTime;
    FStartOffset := S.FStartOffset;
    FEndOffset := S.FEndOffset;
    FUseOffset := S.FUseOffset;
    FOffsetAfterRotation := S.FOffsetAfterRotation;
    FTexScale := S.FTexScale;
    FTexScroll := S.FTexScroll;
    FTexOffset := S.FTexOffset;
    FTurnTime := S.FTurnTime;
    FTurnDelta := S.FTurnDelta;
    FScrollTime := S.FScrollTime;
    FScrollDelta := S.FScrollDelta;
    FAlphaStartFactor := S.FAlphaStartFactor;
    FAlphaEndFactor := S.FAlphaEndFactor;
    FAlphaTime := S.FAlphaTime;
    FAlphaDelta := S.FAlphaDelta;
    FAlphaPower := S.FAlphaPower;
    FAlphaReset := S.FAlphaReset;
    FAlphaDisabled := S.FAlphaDisabled;
    FAlphaInvisible := S.FAlphaInvisible;
    FEnabled := S.FEnabled;
  end;
end;

procedure TOSWSprite.Assign(Source: TPersistent);
begin
  if Source is TOSWSprite then
  begin
    Sub_00875A64(Source);
    FOnEndTimeReached := TOSWSprite(Source).FOnEndTimeReached;
  end;
  inherited Assign(Source);
end;

function TOSWSprite.Sub_004CA690: TVector;
begin
  { the game writes three components only (0x875DBC) }
  Result[0] := Abs(FWidth) * 0.5;
  Result[1] := Abs(FHeight) * 0.5;
  Result[2] := Abs(FWidth) * 0.5;
end;

procedure TOSWSprite.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  S0, S4, S8, SC, S10: Single;
  U0, V0, U1, V1: Integer;
  OldDepthTest, OldDepthWrite: Boolean;
  R, U: TAffineVector;
  M: array[0..15] of Single;
  TexMat: TMatrix;
  Color: TVector;
  N, VD4, VE0, VEC, VF8, Offset, OffsetStart, OffsetEnd: TAffineVector;
begin
  if (not Sub_004A3858(XYZVector, FTexScale)) or (not Sub_004A3858(NullVector, FTexOffset)) then
  begin
    glMatrixMode(GL_TEXTURE);
    glPushMatrix;
    glMatrixMode(GL_MODELVIEW);
    TexMat := Sub_004A3E30(Sub_004A21C8(FTexScale, 1), Sub_004A21C8(FTexOffset, 0));
    rci.GLStates.Sub_0088F8F0(TexMat);
  end;
  if FNoZWrite then
  begin
    OldDepthWrite := rci.GLStates.DepthWriteMask;
    rci.GLStates.Sub_0088FAF8(False);
  end;
  if FNoZTest then
  begin
    OldDepthTest := stDepthTest in rci.GLStates.States;
    rci.GLStates.Sub_0088F148(stDepthTest);
  end;
  if FUseLifeColor then
    Color := FLifeColor.Color
  else
    Color := GetFrontProperties.FDiffuse.Color;
  if FAlphaChannel <> 1 then
    Color[3] := FAlphaChannel;
  S0 := FWidth * 0.5;
  S4 := FHeight * 0.5;
  SC := FRotation;
  if FUseOffset then
  begin
    OffsetStart := Sub_004A2504(FStartOffset, Position.Sub_00890D28);
    OffsetEnd := Sub_004A2504(FEndOffset, Position.Sub_00890D28);
    Offset := NullVector;
  end;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    S8 := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    Color := Sub_004A2DB0(FStartColor.Color, Color, S8);
    if FLerpScale and (FStartScale <> 1) then
    begin
      S0 := Sub_004A2B6C(S0 * FStartScale, S0, S8);
      S4 := Sub_004A2B6C(S4 * FStartScale, S4, S8);
    end;
    if FLerpRotation and (FStartRotation <> SC) then
      SC := Sub_004A2B6C(FStartRotation, SC, S8);
    if FUseOffset then
      Offset := Sub_004A2C00(OffsetStart, Offset, S8);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    S8 := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    Color := Sub_004A2DB0(Color, FEndColor.Color, S8);
    if FLerpScale and (FEndScale <> 1) then
    begin
      S0 := Sub_004A2B6C(S0, S0 * FEndScale, S8);
      S4 := Sub_004A2B6C(S4, S4 * FEndScale, S8);
    end;
    if FLerpRotation and (FEndRotation <> SC) then
      SC := Sub_004A2B6C(SC, FEndRotation, S8);
    if FUseOffset then
      Offset := Sub_004A2C00(Offset, OffsetEnd, S8);
  end;
  if FAlphaTime > 0 then
  begin
    S10 := Sub_004A2B6C(FAlphaStartFactor, FAlphaEndFactor,
      Sub_004A6410(Sub_004A6E64(FAlphaDelta, 0, 1), FAlphaPower));
    Color[3] := Color[3] * S10;
  end;
  Color[3] := Color[3] * FAlphaBlend;
  if stLighting in rci.GLStates.States then
  begin
    rci.GLStates.Sub_0088F650($404, Color);
    rci.GLStates.Sub_0088F5C0($404, Color);
  end
  else
    glColor4fv(@Color);
  glGetFloatv(GL_MODELVIEW_MATRIX, @M);
  R[0] := M[0];
  U[0] := M[1];
  R[1] := M[4];
  U[1] := M[5];
  R[2] := M[8];
  U[2] := M[9];
  Sub_004A35D4(R, S0 / Sub_004A31FC(R));
  Sub_004A35D4(U, S4 / Sub_004A31FC(U));
  if FMirrorU then
  begin
    U0 := 1;
    U1 := 0;
  end
  else
  begin
    U0 := 0;
    U1 := 1;
  end;
  if FMirrorV then
  begin
    V0 := 1;
    V1 := 0;
  end
  else
  begin
    V0 := 0;
    V1 := 1;
  end;
  if (SC <> 0) or FUseOffset then
    glPushMatrix;
  if FOffsetAfterRotation then
  begin
    if SC <> 0 then
      glRotatef(SC, M[2], M[6], M[10]);
    if FUseOffset then
      glTranslatef(Offset[0], Offset[1], Offset[2]);
  end
  else
  begin
    if FUseOffset then
      glTranslatef(Offset[0], Offset[1], Offset[2]);
    if SC <> 0 then
      glRotatef(SC, M[2], M[6], M[10]);
  end;
  VD4 := Sub_004A2144(R[0] + U[0], R[1] + U[1], R[2] + U[2]);
  VE0 := Sub_004A2144(-R[0] + U[0], -R[1] + U[1], -R[2] + U[2]);
  VEC := Sub_004A2144(-R[0] - U[0], -R[1] - U[1], -R[2] - U[2]);
  VF8 := Sub_004A2144(R[0] - U[0], R[1] - U[1], R[2] - U[2]);
  Sub_004A569C(VD4, VE0, VEC, N);
  glBegin(GL_QUADS);
  xglTexCoord2f(U1, V1);
  glNormal3fv(@N);
  glVertex3fv(@VD4);
  xglTexCoord2f(U0, V1);
  glNormal3fv(@N);
  glVertex3fv(@VE0);
  xglTexCoord2f(U0, V0);
  glNormal3fv(@N);
  glVertex3fv(@VEC);
  xglTexCoord2f(U1, V0);
  glNormal3fv(@N);
  glVertex3fv(@VF8);
  glEnd;
  if (SC <> 0) or FUseOffset then
    glPopMatrix;
  if FNoZTest then
    rci.GLStates.Sub_0088F0E0(stDepthTest, OldDepthTest);
  if FNoZWrite then
    rci.GLStates.Sub_0088FAF8(OldDepthWrite);
  if (not Sub_004A3858(XYZVector, FTexScale)) or (not Sub_004A3858(NullVector, FTexOffset)) then
  begin
    glMatrixMode(GL_TEXTURE);
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW);
  end;
end;

procedure TOSWSprite.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
end;

procedure TOSWSprite.Sub_00890850(const ProgressTime: TProgressTimes);
var
  S0: Double;
begin
  inherited Sub_00890850(ProgressTime);
  if not FEnabled then Exit;
  if FTurn <> 0 then
  begin
    if FTurnTime > 0 then
      FTurnDelta := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / FTurnTime + FTurnDelta
    else
      FTurnDelta := 1;
    if FTurnDelta >= 1 then
    begin
      FRotation := FRotation + FTurn;
      FTurnDelta := 0;
    end;
  end;
  if not Sub_004A3858(NullVector, FTexScroll) then
  begin
    if FScrollTime > 0 then
      FScrollDelta := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / FScrollTime + FScrollDelta
    else
      FScrollDelta := 1;
    if FScrollDelta >= 1 then
    begin
      FTexOffset := Sub_004A2338(FTexOffset, FTexScroll);
      FTexOffset := Sub_004A6A20(FTexOffset);
      FScrollDelta := 0;
    end;
  end;
  if FAlphaTime > 0 then
  begin
    FAlphaDelta := Sub_00872CE4.GetCurrentIntervalFactor * ProgressTime.deltaTime / FAlphaTime + FAlphaDelta;
    if FAlphaDelta > 1 then
    begin
      if FAlphaReset then
      begin
        FAlphaTime := 0;
        FAlphaDelta := 0;
      end;
      if FAlphaEndFactor = 0 then
      begin
        if FAlphaInvisible and Visible then
          SetVisible(False);
        if FAlphaDisabled and FEnabled then
          FEnabled := False;
      end;
    end;
  end;
  if FStartTime + FLifeTime + FEndTime > 0 then
  begin
    if FTimeBounceBackward then
    begin
      FBirthTime := (ProgressTime.newTime - FCurrTime) * 2 + FBirthTime;
      if FBirthTime > FCurrTime then
      begin
        FBirthTime := ProgressTime.newTime;
        FTimeBounceBackward := False;
        if Assigned(FOnEndTimeReached) then
          FOnEndTimeReached(Self);
        if not FTimeLoop then
        begin
          FStartTime := 0;
          FLifeTime := 0;
          FEndTime := 0;
        end;
      end;
    end;
    if FBirthTime = 0 then
      FBirthTime := ProgressTime.newTime;
    S0 := FBirthTime + FStartTime + FLifeTime + FEndTime;
    if S0 + FSleepTime < ProgressTime.newTime then
    begin
      FCurrTime := ProgressTime.newTime;
      if Assigned(FOnEndTimeReached) then
        FOnEndTimeReached(Self);
      if FTimeLoop then
      begin
        if FTimeLoopBackward then
          FTimeBounceBackward := True
        else
        begin
          FTimeBounceBackward := False;
          FBirthTime := ProgressTime.newTime;
        end;
      end
      else
      begin
        FStartTime := 0;
        FLifeTime := 0;
        FEndTime := 0;
      end;
    end
    else if ProgressTime.newTime <= S0 then
      FCurrTime := ProgressTime.newTime;
  end;
end;

procedure TOSWSprite.SetWidth(const Val: Single);
begin
  if FWidth <> Val then
    FWidth := Val;
end;

procedure TOSWSprite.SetHeight(const Val: Single);
begin
  if FHeight <> Val then
    FHeight := Val;
end;

procedure TOSWSprite.SetRotation(const Val: Single);
begin
  if FRotation <> Val then
    FRotation := Val;
end;

procedure TOSWSprite.SetAlphaChannel(const Val: Single);
begin
  if Val <> FAlphaChannel then
  begin
    if Val < 0 then
      FAlphaChannel := 0
    else if Val > 1 then
      FAlphaChannel := 1
    else
      FAlphaChannel := Val;
  end;
end;

function TOSWSprite.IsStoredAlphaChannel: Boolean;
begin
  Result := FAlphaChannel <> 1.0;
end;

procedure TOSWSprite.SetNoZWrite(const Val: Boolean);
begin
  FNoZWrite := Val;
end;

procedure TOSWSprite.SetNoZTest(const Val: Boolean);
begin
  FNoZTest := Val;
end;

procedure TOSWSprite.SetMirrorU(const Val: Boolean);
begin
  FMirrorU := Val;
end;

procedure TOSWSprite.SetMirrorV(const Val: Boolean);
begin
  FMirrorV := Val;
end;

function TOSWSprite.GetFrontProperties: TOSWFaceProperties;
begin
  if Material.FLibMaterial <> nil then
    Result := Material.FLibMaterial.FMaterial.FFrontProperties
  else
    Result := Material.FFrontProperties;
end;

procedure TOSWSprite.SetStartColor(const Val: TOSWColor);
begin
  FStartColor.Assign(Val);
end;

procedure TOSWSprite.SetLifeColor(const Val: TOSWColor);
begin
  FLifeColor.Assign(Val);
end;

procedure TOSWSprite.SetEndColor(const Val: TOSWColor);
begin
  FEndColor.Assign(Val);
end;

procedure TOSWSprite.Sub_00876CB0(const Val: Single);
begin
  FWidth := Val;
  FHeight := Val;
end;

function TOSWSprite.Sub_00876CCC: TVector;
var
  S: Single;
  V: TVector;
begin
  if FUseLifeColor then
    V := FLifeColor.Color
  else
    V := GetFrontProperties.FDiffuse.Color;
  if FAlphaChannel <> 1 then
    V[3] := FAlphaChannel;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    S := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    V := Sub_004A2DB0(FStartColor.Color, V, S);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    S := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    V := Sub_004A2DB0(V, FEndColor.Color, S);
  end;
  Result := V;
end;

function TOSWSprite.Sub_00876E48: Single;
var
  V, T: Single;
begin
  V := 1;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FLerpScale and (FStartScale <> 1) then
      V := Sub_004A2B6C(V * FStartScale, V, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FLerpScale and (FEndScale <> 1) then
      V := Sub_004A2B6C(V, V * FEndScale, T);
  end;
  Result := V;
end;

function TOSWSprite.Sub_00876FB4: Single;
var
  V, T: Single;
begin
  V := FRotation;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FLerpRotation and (FStartRotation <> V) then
      V := Sub_004A2B6C(FStartRotation, V, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FLerpRotation and (FEndRotation <> V) then
      V := Sub_004A2B6C(V, FEndRotation, T);
  end;
  Result := V;
end;

function TOSWSprite.Sub_00877100: TAffineVector;
var
  T: Single;
  R, A, B: TAffineVector;
begin
  R := NullVector;
  if FUseOffset then
  begin
    A := Sub_004A2504(FStartOffset, Position.Sub_00890D28);
    B := Sub_004A2504(FEndOffset, Position.Sub_00890D28);
  end;
  if (FStartTime > 0) and (FCurrTime - FBirthTime < FStartTime) then
  begin
    T := Sub_004A6410((FCurrTime - FBirthTime) / FStartTime, FStartPower);
    if FUseOffset then
      R := Sub_004A2C00(A, R, T);
  end
  else if (FEndTime > 0) and (FCurrTime - FBirthTime > FStartTime + FLifeTime) then
  begin
    T := Sub_004A6410((FCurrTime - (FBirthTime + FStartTime + FLifeTime)) / FEndTime, FEndPower);
    if FUseOffset then
      R := Sub_004A2C00(R, B, T);
  end;
  Result := R;
end;

{ ------------------------------------------------------------------ TOSWLinesNode }

constructor TOSWLinesNode.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FColor := TOSWColor.Create(Self);
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  FColor.Sub_004E9A58((TCollectionAccess(ACollection).GetOwner as TOSWLines).FNodeColor.Color);
  {$POP}
  FColor.OnNotifyChange := OnColorChange;
end;

destructor TOSWLinesNode.Destroy;
begin
  FColor.Free;
  inherited Destroy;
end;

procedure TOSWLinesNode.Assign(Source: TPersistent);
begin
  if Source is TOSWLinesNode then
    FColor.Assign(TOSWLinesNode(Source).FColor);
  inherited Assign(Source);
end;

procedure TOSWLinesNode.SetColor(Value: TOSWColor);
begin
  FColor.Assign(Value);
end;

procedure TOSWLinesNode.OnColorChange(Sender: TObject);
begin
  (Collection as TOSWNodes).Sub_00890F6C;
end;

function TOSWLinesNode.IsStoredColor: Boolean;
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  Result := not Sub_004A3830((TCollectionAccess(Collection).GetOwner as TOSWLines).FNodeColor.Color, FColor.Color);
  {$POP}
end;

{ ------------------------------------------------------------------ TOSWLinesNodes }

constructor TOSWLinesNodes.Create(AOwner: TComponent);
begin
  inherited Create(AOwner, TOSWLinesNode);
end;

procedure TOSWLinesNodes.Sub_00890F6C;
begin
  if GetOwner <> nil then
    (GetOwner as TOSWBaseSceneObject).Sub_004CB85C;
end;

{ ------------------------------------------------------------------ TOSWLineBase }

constructor TOSWLineBase.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLineColor := TOSWColor.Create(Self);
  FLineColor.Sub_004E9A58(clrWhite);
  FLinePattern := $FFFF;
  FAntiAliased := False;
  FLineWidth := 1.0;
end;

destructor TOSWLineBase.Destroy;
begin
  FLineColor.Free;
  inherited Destroy;
end;

procedure TOSWLineBase.Sub_00890854(Sender: TObject);
begin
  if Sender = FLineColor then
    Sub_004CB85C;
  inherited Sub_00890854(Sender);
end;

procedure TOSWLineBase.SetLineColor(const Value: TOSWColor);
begin
  FLineColor.Sub_004E9A90(Value.Color);
  Sub_004CB85C;
end;

procedure TOSWLineBase.SetLinePattern(const Value: Word);
begin
  if FLinePattern <> Value then
  begin
    FLinePattern := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWLineBase.SetLineWidth(const Val: Single);
begin
  if FLineWidth <> Val then
  begin
    FLineWidth := Val;
    Sub_004CB85C;
  end;
end;

function TOSWLineBase.StoreLineWidth: Boolean;
begin
  Result := FLineWidth <> 1.0;
end;

procedure TOSWLineBase.SetAntiAliased(const Val: Boolean);
begin
  if FAntiAliased <> Val then
  begin
    FAntiAliased := Val;
    Sub_004CB85C;
  end;
end;

procedure TOSWLineBase.Assign(Source: TPersistent);
begin
  if Source is TOSWLineBase then
  begin
    { the game copies the colour object reference, not the colour (0x87743F) }
    FLineColor := TOSWLineBase(Source).FLineColor;
    FLinePattern := TOSWLineBase(Source).FLinePattern;
    FLineWidth := TOSWLineBase(Source).FLineWidth;
    FAntiAliased := TOSWLineBase(Source).FAntiAliased;
  end;
  inherited Assign(Source);
end;

procedure TOSWLineBase.Sub_00877478(var rci: TRenderContextInfo);
begin
  FOldLighting := stLighting in rci.GLStates.States;
  FOldLineStipple := stLineStipple in rci.GLStates.States;
  FOldBlend := stBlend in rci.GLStates.States;
  FOldBlendSrc := Ord(rci.GLStates.BlendSrc);
  FOldBlendDst := Ord(rci.GLStates.BlendDst);
  FOldStipplePattern := rci.GLStates.LineStipplePattern;
  FOldStippleFactor := rci.GLStates.LineStippleFactor;
  FOldLineSmooth := stLineSmooth in rci.GLStates.States;
  FOldLineWidth := rci.GLStates.LineWidth;
  glGetFloatv(GL_CURRENT_COLOR, @FOldColor);
  rci.GLStates.Sub_0088EFE8(stLighting);
  if FLinePattern <> $FFFF then
  begin
    rci.GLStates.Sub_0088EF90(stLineStipple);
    rci.GLStates.Sub_0088EF90(stBlend);
    rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
    rci.GLStates.Sub_0088FBE8(1);
    rci.GLStates.Sub_0088FC08(FLinePattern);
  end
  else
    rci.GLStates.Sub_0088EFE8(stLineStipple);
  if FAntiAliased then
  begin
    rci.GLStates.Sub_0088EF90(stLineSmooth);
    rci.GLStates.Sub_0088EF90(stBlend);
    rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
  end
  else
    rci.GLStates.Sub_0088EFE8(stLineSmooth);
  rci.GLStates.Sub_0088FBC0(FLineWidth);
  if FLineColor.Alpha <> 1 then
  begin
    if not FAntiAliased then
    begin
      rci.GLStates.Sub_0088EF90(stBlend);
      rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
    end;
    glColor4fv(FLineColor.Sub_004E9BEC);
  end
  else
    glColor3fv(FLineColor.Sub_004E9BEC);
end;

procedure TOSWLineBase.Sub_00877624(var rci: TRenderContextInfo);
begin
  glColor4fv(@FOldColor);
  rci.GLStates.Sub_0088FBC0(FOldLineWidth);
  rci.GLStates.Sub_0088F0E0(stLineSmooth, FOldLineSmooth);
  rci.GLStates.Sub_0088FBE8(FOldStippleFactor);
  rci.GLStates.Sub_0088FC08(FOldStipplePattern);
  rci.GLStates.Sub_0088F0E0(stBlend, FOldBlend);
  rci.GLStates.Sub_0088FB78(FOldBlendSrc, FOldBlendDst);
  rci.GLStates.Sub_0088F0E0(stLineStipple, FOldLineStipple);
  rci.GLStates.Sub_0088F0E0(stLighting, FOldLighting);
end;

function TOSWLineBase.Sub_008776B8(Node: TOSWParserStruct): Boolean;
var
  B: Boolean;
  W: Integer;
  S: Single;
  V: TVector;
begin
  Result := False;
  if Node <> nil then
  begin
    B := False;
    Node.Sub_00895DFC(B, 'AntiAliased');
    SetAntiAliased(B);
    V := NullHmgVector;
    Node.Sub_0089667C(V, 'LineColor', 4);
    FLineColor.Sub_004E9A90(V);
    W := $FFFF;
    Node.Sub_00895E58(W, 'LinePattern');
    SetLinePattern(W);
    S := 1;
    Node.Sub_00895F10(S, 'LineWidth');
    SetLineWidth(S);
    B := False;
    Node.Sub_00895DFC(B, 'Visible');
    SetVisible(B);
    Result := True;
  end;
end;

{ ------------------------------------------------------------------ TOSWNodedLines }

constructor TOSWNodedLines.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNodes := TOSWLinesNodes.Create(Self);
  FNodeColor := TOSWColor.Create(Self);
  FNodeColor.Sub_004E9A58(clrBlue);
  FNodeColor.OnNotifyChange := OnNodeColorChanged;
  FOldNodeColor := clrBlue;
  FNodesAspect := lnaAxes;
  FNodeSize := 1;
end;

destructor TOSWNodedLines.Destroy;
begin
  FNodes.Free;
  FNodeColor.Free;
  inherited Destroy;
end;

procedure TOSWNodedLines.SetNodesAspect(const Value: TLineNodesAspect);
begin
  if FNodesAspect <> Value then
  begin
    FNodesAspect := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWNodedLines.SetNodeColor(const Value: TOSWColor);
begin
  FNodeColor.Sub_004E9A90(Value.Color);
  Sub_004CB85C;
end;

procedure TOSWNodedLines.OnNodeColorChanged(Sender: TObject);
var
  I, N: Integer;
begin
  N := FNodes.Count;
  for I := 0 to N - 1 do
    if Sub_004A3830(TOSWLinesNode(FNodes.Sub_00890F2C(I)).FColor.Color, FOldNodeColor) then
      TOSWLinesNode(FNodes.Sub_00890F2C(I)).FColor.Assign(FNodeColor);
  Sub_004A229C(FOldNodeColor, FNodeColor.Color);
end;

procedure TOSWNodedLines.SetNodes(const ANodes: TOSWLinesNodes);
begin
  FNodes.Assign(ANodes);
  Sub_004CB85C;
end;

procedure TOSWNodedLines.SetNodeSize(const Val: Single);
begin
  if Val <= 0 then
    FNodeSize := 1
  else
    FNodeSize := Val;
  Sub_004CB85C;
end;

function TOSWNodedLines.StoreNodeSize: Boolean;
begin
  Result := FNodeSize <> 1;
end;

procedure TOSWNodedLines.Assign(Source: TPersistent);
begin
  if Source is TOSWNodedLines then
  begin
    SetNodes(TOSWNodedLines(Source).FNodes);
    FNodesAspect := TOSWNodedLines(Source).FNodesAspect;
    FNodeColor.Sub_004E9A90(TOSWNodedLines(Source).FNodeColor.Color);
    FNodeSize := TOSWNodedLines(Source).FNodeSize;
  end;
  inherited Assign(Source);
end;

procedure TOSWNodedLines.Sub_00877C28(var rci: TRenderContextInfo; X, Y, Z: Single; Color: TOSWColor);
begin
  glPushMatrix;
  glTranslatef(X, Y, Z);
  case FNodesAspect of
    lnaAxes:
      Sub_004C94A8(rci, $CCCC, FNodeSize * 0.5);
    lnaCube:
      Sub_00875028(rci, False, Color.Color, FNodeSize);
    lnaDodecahedron:
      if FNodeSize <> 1 then
      begin
        glPushMatrix;
        glScalef(FNodeSize, FNodeSize, FNodeSize);
        rci.GLStates.Sub_0088F3E8($404, clrBlack, clrGray20, Color.Color, clrBlack, 0);
        Sub_00875304;
        glPopMatrix;
      end
      else
      begin
        rci.GLStates.Sub_0088F3E8($404, clrBlack, clrGray20, Color.Color, clrBlack, 0);
        Sub_00875304;
      end;
  end;
  glPopMatrix;
end;

function TOSWNodedLines.Sub_004CA690: TVector;
var
  V: TVector;
  I: Integer;
begin
  Sub_004A2328(Result);
  for I := 0 to FNodes.Count - 1 do
  begin
    V := Sub_004A3D14(FNodes.Sub_00890F2C(I).FCoords);
    Sub_004A6DAC(Result, V);
  end;
end;

procedure TOSWNodedLines.Sub_00877D88(const Value: TVector);
begin
  FNodes.Sub_00890F54.Sub_00890E60(Value);
  Sub_004CB85C;
end;

{ ------------------------------------------------------------------ TOSWLines }

constructor TOSWLines.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDivision := 10;
  FSplineMode := lsmLines;
  FNURBSKnots := TSingleList.Create;
  FNURBSOrder := 0;
  FNURBSTolerance := 50;
end;

destructor TOSWLines.Destroy;
begin
  FNURBSKnots.Free;
  inherited Destroy;
end;

procedure TOSWLines.SetDivision(const Value: Integer);
begin
  if Value <> FDivision then
  begin
    if Value < 1 then
      FDivision := 1
    else
      FDivision := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWLines.SetOptions(const Val: TLinesOptions);
begin
  FOptions := Val;
  Sub_004CB85C;
end;

procedure TOSWLines.SetSplineMode(const Val: TLineSplineMode);
begin
  if FSplineMode <> Val then
  begin
    FSplineMode := Val;
    Sub_004CB85C;
  end;
end;

procedure TOSWLines.Assign(Source: TPersistent);
begin
  if Source is TOSWLines then
  begin
    FDivision := TOSWLines(Source).FDivision;
    FSplineMode := TOSWLines(Source).FSplineMode;
    FOptions := TOSWLines(Source).FOptions;
  end;
  inherited Assign(Source);
end;

procedure TOSWLines.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I, N: Integer;
  A, B, C: Single;
  F: Single;
  Spline: TCubicSpline;
  NodeBuffer: array of TAffineVector;
  ColorBuffer: array of TVector;
  NurbsRenderer: PGLUNurbs;
  OldBlend, OldColorLogicOp: Boolean;
  OldLogicOp: TLogicOp;
  OldBlendSrc, OldBlendDst: Byte;
  VertexColor: TVector;
begin
  if FNodes.Count > 1 then
  begin
    Sub_00877478(rci);
    OldColorLogicOp := stColorLogicOp in rci.GLStates.States;
    OldLogicOp := rci.GLStates.LogicOpMode;
    if loColorLogicXor in FOptions then
    begin
      rci.GLStates.Sub_0088EF90(stColorLogicOp);
      rci.GLStates.Sub_0088FD14(loXOr);
    end;
    if (FSplineMode = lsmBezierSpline) or (FSplineMode = lsmNURBSCurve) then
    begin
      SetLength(NodeBuffer, FNodes.Count);
      SetLength(ColorBuffer, FNodes.Count);
      for I := 0 to FNodes.Count - 1 do
        with TOSWLinesNode(FNodes.Sub_00890F2C(I)) do
        begin
          NodeBuffer[I] := Sub_00890E88;
          ColorBuffer[I] := FColor.Color;
        end;
    end;
    if FSplineMode = lsmBezierSpline then
    begin
      rci.GLStates.Sub_0088EF80(GL_EVAL_BIT);
      glEnable(GL_MAP1_VERTEX_3);
      glEnable(GL_MAP1_COLOR_4);
      glMap1f(GL_MAP1_VERTEX_3, 0, 1, 3, FNodes.Count, @NodeBuffer[0]);
      glMap1f(GL_MAP1_COLOR_4, 0, 1, 4, FNodes.Count, @ColorBuffer[0]);
    end;
    if (FSplineMode = lsmNURBSCurve) and (FDivision >= 2) then
    begin
      if (FNURBSOrder > 0) and (FNURBSKnots.Count > 0) then
      begin
        NurbsRenderer := gluNewNurbsRenderer;
        try
          gluNurbsProperty(NurbsRenderer, GLU_SAMPLING_TOLERANCE, FNURBSTolerance);
          gluNurbsProperty(NurbsRenderer, GLU_DISPLAY_MODE, GLU_FILL);
          gluBeginCurve(NurbsRenderer);
          gluNurbsCurve(NurbsRenderer, FNURBSKnots.Count, @FNURBSKnots.FList^[0], 3, @NodeBuffer[0],
            FNURBSOrder, GL_MAP1_VERTEX_3);
          gluEndCurve(NurbsRenderer);
        finally
          gluDeleteNurbsRenderer(NurbsRenderer);
        end;
      end;
    end
    else
    begin
      if FSplineMode = lsmSegments then
        glBegin(GL_LINES)
      else if FSplineMode = lsmLoop then
        glBegin(GL_LINE_LOOP)
      else
        glBegin(GL_LINE_STRIP);
      if (FDivision < 2) or (FSplineMode in [lsmLines, lsmSegments, lsmLoop]) then
      begin
        if loUseNodeColorForLines in FOptions then
        begin
          for I := 0 to FNodes.Count - 1 do
            with TOSWLinesNode(FNodes.Sub_00890F2C(I)) do
            begin
              glColor4fv(FColor.Sub_004E9BEC);
              glVertex3f(X, Y, Z);
            end;
        end
        else
        begin
          for I := 0 to FNodes.Count - 1 do
            with FNodes.Sub_00890F2C(I) do
              glVertex3f(X, Y, Z);
        end;
      end
      else if FSplineMode = lsmCubicSpline then
      begin
        Spline := TCubicSpline(FNodes.Sub_00891004);
        try
          F := 1 / FDivision;
          for I := 0 to (FNodes.Count - 1) * FDivision do
          begin
            Spline.Sub_004AFA44(I * F, A, B, C);
            if loUseNodeColorForLines in FOptions then
            begin
              N := I div FDivision;
              if N < FNodes.Count - 1 then
                Sub_004A2DF4(TOSWLinesNode(FNodes.Sub_00890F2C(N)).FColor.Color,
                  TOSWLinesNode(FNodes.Sub_00890F2C(N + 1)).FColor.Color, VertexColor, (I mod FDivision) * F)
              else
                Sub_004A229C(VertexColor, TOSWLinesNode(FNodes.Sub_00890F2C(FNodes.Count - 1)).FColor.Color);
              glColor4fv(@VertexColor);
            end;
            glVertex3f(A, B, C);
          end;
        finally
          Spline.Free;
        end;
      end
      else if FSplineMode = lsmBezierSpline then
      begin
        F := 1 / FDivision;
        for I := 0 to FDivision do
          glEvalCoord1f(I * F);
      end;
      glEnd;
    end;
    rci.GLStates.Sub_0088EFE8(stColorLogicOp);
    if FSplineMode = lsmBezierSpline then
      rci.GLStates.Sub_0088EF88;
    if Length(NodeBuffer) > 0 then
    begin
      SetLength(NodeBuffer, 0);
      SetLength(ColorBuffer, 0);
    end;
    rci.GLStates.Sub_0088F0E0(stColorLogicOp, OldColorLogicOp);
    rci.GLStates.Sub_0088FD14(OldLogicOp);
    Sub_00877624(rci);
    if FNodesAspect <> lnaInvisible then
    begin
      OldBlend := stBlend in rci.GLStates.States;
      OldBlendSrc := Ord(rci.GLStates.BlendSrc);
      OldBlendDst := Ord(rci.GLStates.BlendDst);
      if not rci.ignoreBlendingRequests then
      begin
        rci.GLStates.Sub_0088EF90(stBlend);
        rci.GLStates.Sub_0088FB78(Byte(6), Byte(7));
      end;
      for I := 0 to FNodes.Count - 1 do
        with TOSWLinesNode(FNodes.Sub_00890F2C(I)) do
          Self.Sub_00877C28(rci, X, Y, Z, FColor);
      rci.GLStates.Sub_0088F0E0(stBlend, OldBlend);
      rci.GLStates.Sub_0088FB78(OldBlendSrc, OldBlendDst);
    end;
  end;
end;

{ ------------------------------------------------------------------ TOSWQuadricObject }

constructor TOSWQuadricObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FNormals := nsSmooth;
  FNormalDirection := ndOutside;
end;

procedure TOSWQuadricObject.SetNormals(const Value: TNormalSmoothing);
begin
  if FNormals <> Value then
  begin
    FNormals := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWQuadricObject.SetNormalDirection(const Value: TNormalDirection);
begin
  if FNormalDirection <> Value then
  begin
    FNormalDirection := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWQuadricObject.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWQuadricObject) then
  begin
    FNormals := TOSWQuadricObject(Source).FNormals;
    FNormalDirection := TOSWQuadricObject(Source).FNormalDirection;
  end;
  inherited Assign(Source);
end;

{ ------------------------------------------------------------------ TOSWSphere }

constructor TOSWSphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRadius := 0.5;
  FSlices := 16;
  FStacks := 16;
  FTop := 90;
  FBottom := -90;
  FStart := 0;
  FStop := 360;
end;

procedure TOSWSphere.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  AngTop, AngBottom, AngStart, AngStop, StepV, StepH: Extended;
  SinP, CosP, SinP2, CosP2, SinT, CosT, Phi, Phi2, Theta: Extended;
  UTexCoord, UTexFactor, VTexFactor, VTexCoord1, VTexCoord2: Single;
  I, J, K: Integer;
  V1, V2, N1: TAffineVector;
  DoReverse: Boolean;
begin
  DoReverse := FNormalDirection = ndInside;
  if DoReverse then
    rci.GLStates.Sub_0088F970;
  AngTop := Sub_004A64E4(FTop);
  AngBottom := Sub_004A64E4(FBottom);
  AngStart := Sub_004A64E4(FStart);
  AngStop := Sub_004A64E4(FStop);
  StepH := (AngStop - AngStart) / FSlices;
  StepV := (AngTop - AngBottom) / FStacks;
  glPushMatrix;
  glScalef(FRadius, FRadius, FRadius);
  { top cap }
  if (FTop < 90) and (FTopCap in [ctCenter, ctFlat]) then
  begin
    glBegin(GL_TRIANGLE_FAN);
    Sub_004A6624(AngTop, SinP, CosP);
    xglTexCoord2f(0.5, 0.5);
    if DoReverse then
      glNormal3f(0, -1, 0)
    else
      glNormal3f(0, 1, 0);
    if FTopCap = ctCenter then
      glVertex3f(0, 0, 0)
    else
    begin
      glVertex3f(0, SinP, 0);
      N1 := YVector;
      if DoReverse then
        N1[1] := -N1[1];
    end;
    V1[1] := SinP;
    Theta := AngStart;
    for K := 0 to FSlices do
    begin
      Sub_004A6624(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V1[2] := CosP * CosT;
      if FTopCap = ctCenter then
      begin
        N1 := Sub_004A39D0(YVector, V1);
        if DoReverse then
          Sub_004A359C(N1);
      end;
      xglTexCoord2f(SinT * 0.5 + 0.5, CosT * 0.5 + 0.5);
      glNormal3fv(@N1);
      glVertex3fv(@V1);
      Theta := Theta + StepH;
    end;
    glEnd;
  end;
  { main body }
  Phi := AngTop;
  Phi2 := Phi - StepV;
  UTexFactor := 1 / FSlices;
  VTexFactor := 1 / FStacks;
  for J := 0 to FStacks - 1 do
  begin
    Theta := AngStart;
    Sub_004A6624(Phi, SinP, CosP);
    Sub_004A6624(Phi2, SinP2, CosP2);
    V1[1] := SinP;
    V2[1] := SinP2;
    VTexCoord1 := 1 - J * VTexFactor;
    VTexCoord2 := 1 - (J + 1) * VTexFactor;
    glBegin(GL_TRIANGLE_STRIP);
    for I := 0 to FSlices do
    begin
      Sub_004A6624(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V2[0] := CosP2 * SinT;
      V1[2] := CosP * CosT;
      V2[2] := CosP2 * CosT;
      UTexCoord := I * UTexFactor;
      xglTexCoord2f(UTexCoord, VTexCoord1);
      if DoReverse then
      begin
        N1 := Sub_004A3564(V1);
        glNormal3fv(@N1);
      end
      else
        glNormal3fv(@V1);
      glVertex3fv(@V1);
      xglTexCoord2f(UTexCoord, VTexCoord2);
      if DoReverse then
      begin
        N1 := Sub_004A3564(V2);
        glNormal3fv(@N1);
      end
      else
        glNormal3fv(@V2);
      glVertex3fv(@V2);
      Theta := Theta + StepH;
    end;
    glEnd;
    Phi := Phi2;
    Phi2 := Phi2 - StepV;
  end;
  { bottom cap }
  if (FBottom > -90) and (FBottomCap in [ctCenter, ctFlat]) then
  begin
    glBegin(GL_TRIANGLE_FAN);
    Sub_004A6624(AngBottom, SinP, CosP);
    xglTexCoord2f(0.5, 0.5);
    if DoReverse then
      glNormal3f(0, 1, 0)
    else
      glNormal3f(0, -1, 0);
    if FBottomCap = ctCenter then
      glVertex3f(0, 0, 0)
    else
    begin
      glVertex3f(0, SinP, 0);
      if DoReverse then
        Sub_004A22F4(N1, 0, -1, 0)
      else
        N1 := YVector;
    end;
    V1[1] := SinP;
    Theta := AngStop;
    for K := 0 to FSlices do
    begin
      Sub_004A6624(Theta, SinT, CosT);
      V1[0] := CosP * SinT;
      V1[2] := CosP * CosT;
      { the game tests the top cap here (0x878EFF) }
      if FTopCap = ctCenter then
      begin
        N1 := Sub_004A39D0(Sub_004A2144(0, -1, 0), V1);
        if DoReverse then
          Sub_004A359C(N1);
      end;
      xglTexCoord2f(SinT * 0.5 + 0.5, CosT * 0.5 + 0.5);
      glNormal3fv(@N1);
      glVertex3fv(@V1);
      Theta := Theta - StepH;
    end;
    glEnd;
  end;
  if DoReverse then
    rci.GLStates.Sub_0088F970;
  glPopMatrix;
end;

function TOSWSphere.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
var
  I1, I2: TVector;
  LocalStart, LocalVector: TVector;
begin
  Sub_004A229C(LocalStart, Sub_004CA4D8(RayStart));
  Sub_004A229C(LocalVector, Sub_004CA4D8(RayVector));
  Sub_004A3418(LocalVector);
  if Sub_004A76EC(LocalStart, LocalVector, NullHmgVector, Radius, I1, I2) > 0 then
  begin
    Result := True;
    if Assigned(IntersectPoint) then
      Sub_004A229C(IntersectPoint^, Sub_004CA518(I1));
    if Assigned(IntersectNormal) then
    begin
      I1[3] := 0;
      Sub_004A229C(IntersectNormal^, Sub_004CA518(I1));
    end;
  end
  else
    Result := False;
end;

function TOSWSphere.Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  I, J: Integer;
  S, C, AngleFactor: Single;
  SVec, TVec: TAffineVector;
  Segments: Integer;
begin
  Segments := Sub_004A6D18(FStacks, FSlices);
  SVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, XVector);
  if Sub_004A31FC(SVec) < 1e-3 then
    SVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, YVector);
  TVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, SVec);
  Sub_004A328C(SVec);
  Sub_004A328C(TVec);
  Result := TOSWSilhouette.Create;
  AngleFactor := (2 * PI) / Segments;
  for I := 0 to Segments - 1 do
  begin
    Sub_004A6644(I * AngleFactor, FRadius, S, C);
    Result.FVertices.Sub_004AA1FC(Sub_004A27D0(SVec, TVec, S, C));
    J := (I + 1) mod Segments;
    Result.FIndices.Sub_004AA598(I, J);
    if SilhouetteParameters.CappingRequired then
      Result.FCapIndices.Sub_004AA5D0(Segments, I, J);
  end;
  if SilhouetteParameters.CappingRequired then
    Result.FVertices.Sub_004AA168(NullHmgPoint);
end;

function TOSWSphere.Sub_004CA690: TVector;
begin
  Result[0] := Abs(FRadius);
  Result[1] := Result[0];
  Result[2] := Result[0];
  Result[3] := 0;
end;

procedure TOSWSphere.SetBottom(const Value: TAngleLimit1);
begin
  if FBottom <> Value then
  begin
    FBottom := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetBottomCap(const Value: TCapType);
begin
  if FBottomCap <> Value then
  begin
    FBottomCap := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetRadius(const Value: Single);
begin
  if Value <> FRadius then
  begin
    FRadius := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetSlices(Value: Integer);
begin
  if FSlices <> Value then
  begin
    if Value <= 0 then
      FSlices := 1
    else
      FSlices := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetStacks(Value: Integer);
begin
  if FStacks <> Value then
  begin
    if Value <= 0 then
      FStacks := 1
    else
      FStacks := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetStart(const Value: TAngleLimit2);
begin
  if FStart <> Value then
  begin
    FStart := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetStop(const Value: TAngleLimit2);
begin
  if FStop <> Value then
  begin
    FStop := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetTop(const Value: TAngleLimit1);
begin
  if FTop <> Value then
  begin
    FTop := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.SetTopCap(const Value: TCapType);
begin
  if FTopCap <> Value then
  begin
    FTopCap := Value;
    Sub_004CB85C;
  end;
end;

procedure TOSWSphere.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWSphere) then
  begin
    FRadius := TOSWSphere(Source).FRadius;
    FSlices := TOSWSphere(Source).FSlices;
    FStacks := TOSWSphere(Source).FStacks;
    FBottom := TOSWSphere(Source).FBottom;
    FTop := TOSWSphere(Source).FTop;
    FStart := TOSWSphere(Source).FStart;
    FStop := TOSWSphere(Source).FStop;
  end;
  inherited Assign(Source);
end;

{ The native initialization/finalization (0x879420/0x8793DC) only count the unit's init level and clear two
  unit-level AnsiStrings; FPC finalizes managed globals itself. }

end.

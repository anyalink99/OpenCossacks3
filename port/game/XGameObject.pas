unit XGameObject;
{$I oc3.inc}

{ TXGameObject: the game object (unit, building, prop) of the native unit XGameObject (0x7C32B8..0x7D06A4).
  Field layout from port/decl/XGameObject.pas (instance size 0x1B8, checked against the VMT at 0x7C31AC).
  Overridden virtual slots (VMT 0x7C31AC vs. parent 0x4C659C): 2 Assign, 11 Create, 12 DoProgress, 15 GetVisible,
  17 ToString, 18 Blended, 20..23 bounding, 25 RayCastIntersect, 27/28 AddNewChild(First), 29 AddChild,
  31 Insert, 37 RenderDeferred, 38 DoRender, 41 CoordinateChanged, 42 TransformationChanged.
  Sources: this repository's decomp/ recovery and the game binary. }

interface

uses
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWMisc, OSWTexture, OSWScene, XCollisionMask, XLODProxyActor, XProperty,
  XShaderLOD, XAnimation, XStateMachine, XStateMachineLibrary, XLODActor;

type
  { the height probe at +$1B0: terrain height at (X, Y, Z) plus Offset (set from TXTerrain, 0x7CA724) }
  TXGameObjectHeightFunc = function(X, Y, Z, Offset: Single): Single of object;
  { the frame events at +$110/+$118/+$120 }
  TXGameObjectFrameEvent = procedure(Sender: TObject) of object;

  TXGameObject = class(TOSWBaseSceneObject)
  public
    FActive: Boolean; { A0 }
    FActor: TXLODProxyActor; { A4 }
    FOwnerPlayer: TObject; { A8 TXPlayer }
    FGroup: Pointer; { AC TXGroup }
    FStateTargetObject: TObject; { B0 }
    FField0408: TXGameObject; { B4 last collided object }
    FStateTargetPosition: TAffineVector; { B8 }
    FField0794: Single; { C4 sync height; the low byte is the category (0x7CA6C4) }
    FObjectData: TXProperties; { C8 }
    FField0495: TObject; { CC TXTrackPoint (G_008FA5D8 = none) }
    FCollisionData: TXCollisionInterface; { D0 (G_008FA5DC = none) }
    FAnimationController: TXAnimationController; { D4 }
    FDecal: TOSWCustomSceneObject; { D8 }
    FField0433: TAffineVector; { DC virtual up }
    FField0148: TAffineVector; { E8 transformed up }
    FField0432: TAffineVector; { F4 virtual direction }
    FField0146: TAffineVector; { 100 transformed direction }
    FField0226: Boolean; { 10C transform dirty }
    FField0544: TXGameObjectFrameEvent; { 110 }
    OnEvent1081: TXGameObjectFrameEvent; { 118 }
    OnEvent1082: TXGameObjectFrameEvent; { 120 }
    FField0556: String; { 128 frame changed state name }
    FField0553: String; { 12C end frame state name }
    FField0558: String; { 130 start frame state name }
    FField0557: Integer; { 134 }
    FField0554: Integer; { 138 }
    FField0559: Integer; { 13C }
    FField0801: Single; { 140 state machine interval accumulator }
    FField0418: Double; { 148 last progress time }
    FPicked: Boolean; { 150 }
    FField0378: Integer; { 154 standing-on counter }
    FField0370: Integer; { 158 bounding test counter }
    FField0379: Boolean; { 15C height done }
    FField0163: Integer; { 160 collided state index }
    FField0164: Integer; { 164 uncollided state index }
    FField0165: Integer; { 168 }
    FField0166: Integer; { 16C }
    FCollidedTag: Integer; { 170 }
    FUniqueID: Integer; { 174 }
    FField0743: Single; { 178 delayed state time }
    FField0746: Integer; { 17C delayed state index }
    FField0694: TObject; { 180 }
    FField0771: TXRenderShaderLODList; { 184 }
    FField0808: Integer; { 188 }
    FField0638: Integer; { 18C }
    FField0799: Byte; { 190 sync flags }
    DynamicUniforms: TObject; { 194 TXDynamicUniforms }
    FCollisionInertia: TObject; { 198 TXCollisionInertia }
    FField0169: Boolean; { 19C collision inertia enabled }
    FField0651: TObject; { 1A0 }
    FField0843: Integer; { 1A4 }
    FField0741: Boolean; { 1A8 custom auto children }
    FField0337: TXGameObjectHeightFunc; { 1B0 }

    constructor Create(AOwner: TComponent); override;                         { 0x7C3458 }
    destructor Destroy; override;                                             { 0x7C3498 }
    function PortStateTargetObject: TObject;   { PORT }
    procedure FreeInstance; override;          { PORT: a tombstone for stale script handles (OC3Handles) }
    procedure Assign(Source: TPersistent); override;                          { 0x7C39E0 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;     { 12 0x7C4BD4 }
    function Sub_004CC3B0: Boolean; override;                                 { 15 0x7C32B8 }
    function Sub_004CAB0C: AnsiString; override;                              { 17 0x7CEEA8 }
    function Sub_004C99EC: Boolean; override;                                 { 18 0x7C5090 }
    function Sub_004CA590: TVector; override;                                 { 20 0x7C4F6C }
    function Sub_004CA690: TVector; override;                                 { 21 0x7C4F80 }
    function Sub_004CA6AC: TAABB; override;                                   { 22 0x7C4F98 }
    function Sub_004CA740: TAABB; override;                                   { 23 0x7C501C }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;                     { 25 0x7CD1A4 }
    function Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override; { 27 0x7C509C }
    function Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override; { 28 0x7C50BC }
    procedure Sub_004C9E8C(AChild: TOSWBaseSceneObject); override;            { 29 0x7C50DC }
    procedure Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject); override; { 31 0x7C5188 }
    procedure Sub_004CBD30(var rci: TRenderContextInfo); override;            { 37 0x7C3DC0 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 38 0x7C4478 }
    procedure Sub_004CB948(Sender: TOSWCoordinates); override;                { 41 0x7C7FE8 }
    procedure Sub_004CB8DC; override;                                         { 42 0x7C8030 }

    function Sub_007C32B8: Boolean;
    function Sub_007C32D4: Boolean;
    function Sub_007C32EC: TXStateMachine;
    function Sub_007C330C: Boolean;
    function Sub_007C3328: Boolean;
    procedure Sub_007C3338(Value: Boolean);
    function Sub_007C3384: Integer;
    procedure Sub_007C3394(Value: Integer);
    procedure Sub_007C33E0(Value: Integer);
    function Sub_007C342C: AnsiString;
    procedure Sub_007C34C8(AOwner: TComponent);
    procedure Sub_007C37B4(ARemoveFromParent: Boolean);
    procedure Sub_007C39A0;
    procedure Sub_007C3DC0(var rci: TRenderContextInfo);
    procedure Sub_007C4478(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
    procedure Sub_007C4520(var rci: TRenderContextInfo; var ARenderSelf, ARenderChildren: Boolean);
    function Sub_007C45E4(var rci: TRenderContextInfo): Integer;
    procedure Sub_007C46B8(var rci: TRenderContextInfo);
    procedure Sub_007C4798(var rci: TRenderContextInfo);
    procedure Sub_007C48B4(var rci: TRenderContextInfo; Distance2: Single);
    procedure Sub_007C4BA4;
    procedure Sub_007C4BBC;
    procedure Sub_007C4BD4(const ProgressTime: TProgressTimes);
    procedure Sub_007C4CC8(const ProgressTime: TProgressTimes);
    procedure Sub_007C4DB0(const ProgressTime: TProgressTimes);
    procedure Sub_007C4E98(const ProgressTime: TProgressTimes);
    procedure Sub_007C4EA4(const ProgressTime: TProgressTimes);
    procedure Sub_007C4EEC(const ProgressTime: TProgressTimes; AFlag: Boolean);
    procedure Sub_007C4F50(const ProgressTime: TProgressTimes);
    function Sub_007C5238(const AName, ARace: AnsiString; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty): TXGameObject;
    function Sub_007C52E4(const AName, ARace: AnsiString): TXGameObject;
    procedure Sub_007C5368(P: TXActorProperty);
    procedure Sub_007C5444(P: TXMaterialProperty);
    procedure Sub_007C5594(P: TXScaleProperty);
    procedure Sub_007C5640(P: TXDirectionUpProperty);
    procedure Sub_007C57C4(P: TXDispersitionProperty);
    procedure Sub_007C5958(P: TXAutoChildrenProperty);
    procedure Sub_007C5C68(P: TXDecalProperty);
    procedure Sub_007C5D70(P: TXCollisionMaskProperty);
    procedure Sub_007C5E44(P: TXMoveProperty);
    procedure Sub_007C5EC8(P: TXRotateProperty);
    procedure Sub_007C5F54(P: TXSoundProperty);
    procedure Sub_007C5FE8(P: TXPFXProperty);
    procedure Sub_007C6368(P: TXFrameAnimationProperty);
    procedure Sub_007C63F0(P: TXSelectionProperty);
    procedure Sub_007C6464(P: TXCollisionMeshProperty);
    procedure Sub_007C65A4(P: TXBaseProperty);
    procedure Sub_007C6E28(AProperties: TXProperties; const APosition: TAffineVector;
      A1, A2, A3, A4, A5, A6, A7: TXBaseProperty);
    procedure Sub_007C7170(AProperties: TXProperties);
    procedure Sub_007C7180(AProperties: TXProperties);
    procedure Sub_007C7300(APlayer: TObject);
    function Sub_007C73A8: AnsiString;
    function Sub_007C73D0: TObject;
    function Sub_007C73FC: TObject;
    function Sub_007C7458: AnsiString;
    procedure Sub_007C7470(const AName: AnsiString);
    function Sub_007C749C: Integer;
    procedure Sub_007C74AC(Index: Integer);
    function Sub_007C74C8: AnsiString;
    procedure Sub_007C74E8(const AName: AnsiString);
    procedure Sub_007C74E8_Apply(AItem: TObject);
    procedure Sub_007C75C8(Index: Integer);
    function Sub_007C76A8: TObject;
    procedure Sub_007C76B8(AActor: TObject);
    procedure Sub_007C76DC(Value: Integer);
    function Sub_007C76EC: Integer;
    procedure Sub_007C76FC(Value: Integer);
    function Sub_007C770C: Integer;
    procedure Sub_007C771C(Value: Integer);
    function Sub_007C772C: Integer;
    procedure Sub_007C773C(Value: Integer);
    function Sub_007C774C: Integer;
    procedure Sub_007C775C(Value: Integer);
    procedure Sub_007C776C(Value: Single);
    function Sub_007C7784: Byte;
    procedure Sub_007C7794(Value: Byte);
    function Sub_007C7898: AnsiString;
    procedure Sub_007C78B0(const AName: AnsiString);
    function Sub_007C7AA0: Integer;
    procedure Sub_007C7AB0(Index: Integer; AForce: Boolean);
    function Sub_007C7CA4: AnsiString;
    procedure Sub_007C7CBC(const AName: AnsiString);
    function Sub_007C7CD4: Integer;
    procedure Sub_007C7CE4(Value: Integer);
    procedure Sub_007C7CF8;
    function Sub_007C7D48: AnsiString;
    procedure Sub_007C7D84(const Value: AnsiString);
    function Sub_007C7DB8: AnsiString;
    function Sub_007C7DF4: AnsiString;
    procedure Sub_007C7E30(const AName: AnsiString);
    function Sub_007C7E58: AnsiString;
    function Sub_007C7E80: Integer;
    function Sub_007C7EAC: Boolean;
    procedure Sub_007C7ED8(Value: Boolean);
    procedure Sub_007C7F3C;
    procedure Sub_007C7FE8(Sender: TOSWCoordinates);
    procedure Sub_007C8030;
    procedure Sub_007C804C(const AName: AnsiString; ARandom, ABlend: Boolean);
    procedure Sub_007C8090(Index: Integer; ARandom, ABlend: Boolean);
    procedure Sub_007C80D8(Value: Single);
    procedure Sub_007C8170;
    function Sub_007C81A4(Stream: TStream): Boolean;
    procedure Sub_007C965C(Stream: TStream);
    procedure Sub_007CA2D8;
    procedure Sub_007CA2FC(const AState: AnsiString);
    procedure Sub_007CA310(const AState: AnsiString);
    procedure Sub_007CA360(const AState: AnsiString);
    procedure Sub_007CA374(Index: Integer);
    procedure Sub_007CA388(Index: Integer; Delay: Single);
    procedure Sub_007CA418(const AState: AnsiString; Delay: Single);
    procedure Sub_007CA4C0;
    procedure Sub_007CA4E4(Index: Integer);
    procedure Sub_007CA4F8(Index: Integer);
    procedure Sub_007CA548(Value: TObject);
    procedure Sub_007CA574(const Value: TAffineVector);
    procedure Sub_007CA5C0(X, Z: Single);
    procedure Sub_007CA610(Value: Single);
    function Sub_007CA648: Single;
    procedure Sub_007CA66C(Value: Single);
    function Sub_007CA6C4: Byte;
    procedure Sub_007CA6D0(Value: Byte);
    procedure Sub_007CA720(Sender: TObject);
    procedure Sub_007CA724(Value: Boolean);
    function Sub_007CA824: Boolean;
    function Sub_007CA844: Single;
    function Sub_007CA870: Boolean;
    function Sub_007CA8AC: Single;
    procedure Sub_007CA8D8;
    procedure Sub_007CAA80(ANotify: Boolean);
    function Sub_007CAE88(var Best: Single; const P: TVector; var R1, R2: TVector; var R3: TXLODPickInfo): Boolean;
    function Sub_007CB194(A, B: TVector; var O1, O2: TVector): Boolean;
    procedure Sub_007CB778(P: PSingle);
    procedure Sub_007CBA68(ANotify: Boolean);
    procedure Sub_007CBD3C;
    function Sub_007CBE5C: TObject;
    function Sub_007CBE88: Byte;
    procedure Sub_007CBEB4(Value: Single);
    procedure Sub_007CBFE4;
    procedure Sub_007CC138(const Value: TAffineVector);
    function Sub_007CC15C: TAffineVector;
    function Sub_007CC1B8: TAffineVector;
    function Sub_007CC340: TAffineVector;
    function Sub_007CC45C: TAffineVector;
    procedure Sub_007CC578(var V: TAffineVector);
    function Sub_007CC638(AObject: TXGameObject): Byte;
    function Sub_007CC6B8(AObject: TXGameObject): Single;
    function Sub_007CC714(AObject: TXGameObject): Byte;
    function Sub_007CC808(AObject: TXGameObject; Fov: Single): Byte;
    function Sub_007CC928(X, Y, Z, Fov: Single): Byte;
    procedure Sub_007CCA4C(Distance: Single);
    procedure Sub_007CCA74(Angle: Single);
    procedure Sub_007CCA84(const Pivot: TVector; Vertical, Horizontal: Single);
    function Sub_007CCC18: Integer;
    function Sub_007CCC28(const ARace, ABase: AnsiString; ARecursive: Boolean): TXGameObject;
    function Sub_007CCD38(const AName: AnsiString; ARecursive: Boolean): TXGameObject;
    function Sub_007CCE00(Index: Integer): TXGameObject;
    function Sub_007CCE28: TObject;
    procedure Sub_007CCE70(Sender: TObject);
    procedure Sub_007CCED4(Sender: TObject);
    procedure Sub_007CCF38(Sender: TObject);
    function Sub_007CCF9C: TObject;
    function Sub_007CCFF8: Boolean;
    function Sub_007CD02C: Boolean;
    function Sub_007CD060: Boolean;
    function Sub_007CD094: AnsiString;
    function Sub_007CD0D0: Boolean;
    function Sub_007CD104: Single;
    procedure Sub_007CD140(Value: Boolean);
    procedure Sub_007CD170(Value: Single);
    function Sub_007CD1C0(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector;
      Triangle: Pointer): Boolean;
    function Sub_007CD1E0(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
    function Sub_007CD1FC(const RayStart, RayVector: TVector; var IntersectPoint, IntersectNormal: TVector): Boolean;
    function Sub_007CD6E8(const A, B: TVector; L: Single; var P, Q, R: TVector): Boolean;
    function Sub_007CDACC: Single;
    procedure Sub_007CDAF8(Value: Single);
    procedure Sub_007CDB2C(Sender: TObject; AObject: TXGameObject);
    procedure Sub_007CDF6C(Sender: TObject; AObject: TXGameObject);
    function Sub_007CE3C0: Integer;
    function Sub_007CE3CC(Index: Integer): TXGameObject;
    function Sub_007CE3FC: Integer;
    function Sub_007CE430: AnsiString;
    procedure Sub_007CE44C(const S: AnsiString);
    function Sub_007CE47C: Integer;
    function Sub_007CE4B0: AnsiString;
    procedure Sub_007CE4CC(const S: AnsiString);
    function Sub_007CE4FC: Boolean;
    procedure Sub_007CE50C(Value: Boolean);
    function Sub_007CE51C: Boolean;
    function Sub_007CE56C: Single;
    function Sub_007CE60C: Boolean;
    procedure Sub_007CE6A4;
    function Sub_007CE6CC: Integer;
    function Sub_007CE744: Integer;
    function Sub_007CE790: Boolean;
    function Sub_007CE7AC: Boolean;
    function Sub_007CE7D0: Boolean;
    procedure Sub_007CE7F4;
    procedure Sub_007CE88C;
    function Sub_007CE90C: TObject;
    procedure Sub_007CE98C;
    function Sub_007CE9C0: TObject;
    procedure Sub_007CEB40;
    function Sub_007CEB60: TObject;
    procedure Sub_007CED14;
    procedure Sub_007CED34;
    procedure Sub_007CED58;
    procedure Sub_007CED7C;
    procedure Sub_007CEDB4;
    procedure Sub_007CEDEC(AActor: TObject);
    procedure Sub_007CEE34(AActor: TObject);
    procedure Sub_007CEE7C(Value: Integer);
    function Sub_007CEEA8: AnsiString;
    procedure Sub_007CEF24(Sender: TObject);
    procedure Sub_007CEF80(AFrame: Integer; AUseFrame: Boolean);
    procedure Sub_007CF4DC;
    procedure Sub_007CF4F4(Sender: TObject);
    procedure Sub_007CF588;
    procedure Sub_007CF808;
    procedure Sub_007CF89C;
    procedure Sub_007CF914;
    procedure Sub_007CFA24(Value: Boolean);
    procedure Sub_007CFA9C(Sender: TObject; OldMaster: TXLODActor);
    function Sub_007CFAFC(const First, Last: TAffineVector; AClear: Boolean; Current, Skip, MaxDepth: Integer): Integer;
    function Sub_007CFD08: TXGameObject;
    procedure Sub_007CFD1C(const V: TAffineVector);
    function Sub_007CFD4C: Boolean;
    procedure Sub_007CFDA0;
    procedure Sub_007CFDE0(var ACount: Integer);
    function Sub_007CFE74: TObject;
    function Sub_007CFEA4: Integer;
    procedure Sub_007CFEBC(Value: Integer);
    procedure Sub_007CFED0(AParent: TXGameObject);
    function Sub_007D00F0(var M: TMatrix): Boolean;
    function Sub_007D0210: TMatrix;
    function Sub_007D0280: TXStateMachineLibrary;
    function Sub_007D0298: Byte;
    procedure Sub_007D02A8(Value: Byte);
    function Sub_007D02B8: Single;
    procedure Sub_007D02D0(Value: Single);
    function Sub_007D02EC: Boolean;
    procedure Sub_007D02FC(Value: Boolean);
    function Sub_007D030C: Byte;
    procedure Sub_007D031C(Value: Byte);
    function Sub_007D032C: Single;
    procedure Sub_007D0344(Value: Single);
    function Sub_007D0360: Boolean;
    procedure Sub_007D0370(Value: Boolean);
    function Sub_007D0380: Byte;
    procedure Sub_007D0390(Value: Byte);
    function Sub_007D03A0: Single;
    procedure Sub_007D03B8(Value: Single);
    function Sub_007D03D4: Boolean;
    procedure Sub_007D03E4(Value: Boolean);
    function Sub_007D03F4: Byte;
    procedure Sub_007D0404(Value: Byte);
    function Sub_007D0414: Single;
    procedure Sub_007D042C(Value: Single);
    function Sub_007D0448: Boolean;
    procedure Sub_007D0458(Value: Boolean);
    function Sub_007D0468: Boolean;
    procedure Sub_007D0478(Value: Boolean);
    function Sub_007D0488: Byte;
    procedure Sub_007D0498(Value: Byte);
    function Sub_007D04A8: Single;
    procedure Sub_007D04C0(Value: Single);
    function Sub_007D04DC: Boolean;
    procedure Sub_007D04EC(Value: Boolean);
    function Sub_007D04FC: Byte;
    procedure Sub_007D050C(Value: Byte);
    function Sub_007D051C: Single;
    procedure Sub_007D0534(Value: Single);
    function Sub_007D0550: Boolean;
    procedure Sub_007D0560(Value: Boolean);
    procedure Sub_007D0570(const S: AnsiString);
    procedure Sub_007D05A4(const S: AnsiString);
    procedure Sub_007D05D8(const S: AnsiString);

    property Active: Boolean read FActive write FActive;
    property Actor: TXLODProxyActor read FActor write FActor;
    property OwnerPlayer: TObject read FOwnerPlayer write FOwnerPlayer;
    property Group: Pointer read FGroup write FGroup;
    property StateTargetObject: TObject read PortStateTargetObject write FStateTargetObject;
    property StateTargetPosition: TAffineVector read FStateTargetPosition write FStateTargetPosition;
    property ObjectData: TXProperties read FObjectData write FObjectData;
    property TrackPoint: TObject read FField0495 write FField0495;
    property Field0495: TObject read FField0495 write FField0495;
    property CollisionData: TXCollisionInterface read FCollisionData write FCollisionData;
    property AnimationController: TXAnimationController read FAnimationController write FAnimationController;
    property Decal: TOSWCustomSceneObject read FDecal write FDecal;
    property Field0408: TXGameObject read FField0408 write FField0408;
    property Field0433: TAffineVector read FField0433 write FField0433;
    property Field0556: String read FField0556 write FField0556;
    property Field0553: String read FField0553 write FField0553;
    property Field0558: String read FField0558 write FField0558;
    property Field0418: Double read FField0418 write FField0418;
    property Picked: Boolean read FPicked write FPicked;
    property Field0379: Boolean read FField0379 write FField0379;
    property CollidedTag: Integer read FCollidedTag write FCollidedTag;
    property UniqueID: Integer read FUniqueID write FUniqueID;
    property Field0743: Single read FField0743 write FField0743;
    property Field0746: Integer read FField0746 write FField0746;
    property Field0808: Integer read FField0808 write FField0808;
    property Field0638: Integer read FField0638 write FField0638;
    property Field0799: Byte read FField0799 write FField0799;
    property DynamicUniformsValue: TObject read DynamicUniforms write DynamicUniforms;
    property CollisionInertia: TObject read FCollisionInertia write FCollisionInertia;
    property Field0169: Boolean read FField0169 write FField0169;
    property Field0843: Integer read FField0843 write FField0843;
  end;

function Sub_007C32EC(A0: TXGameObject): TXStateMachine;
function Sub_007C3328(A0: TXGameObject): Boolean;
function Sub_007C3384(A0: TXGameObject): Integer;
function Sub_007C749C(A0: TXGameObject): Integer;
function Sub_007C76EC(A0: TXGameObject): Integer;
function Sub_007C770C(A0: TXGameObject): Integer;
function Sub_007C772C(A0: TXGameObject): Integer;
function Sub_007C774C(A0: TXGameObject): Integer;
function Sub_007C7784(A0: TXGameObject): Byte;
procedure Sub_007CA2FC(A0: TXGameObject; const A1: AnsiString);
procedure Sub_007CCA74(A0: TXGameObject; A1: Single);
function Sub_007CE3C0(A0: TXGameObject): Integer;
function Sub_007CE430(A0: TXGameObject): AnsiString;
function Sub_007CE4B0(A0: TXGameObject): AnsiString;
function Sub_007CE4FC(A0: TXGameObject): Boolean;
procedure Sub_007CE50C(A0: TXGameObject; A1: Boolean);
procedure Sub_007D02A8(A0: TXGameObject; A1: Byte);
procedure Sub_007D02D0(A0: TXGameObject; A1: Single);
procedure Sub_007D02FC(A0: TXGameObject; A1: Boolean);
procedure Sub_007D031C(A0: TXGameObject; A1: Byte);
procedure Sub_007D0344(A0: TXGameObject; A1: Single);
procedure Sub_007D0370(A0: TXGameObject; A1: Boolean);
procedure Sub_007D0390(A0: TXGameObject; A1: Byte);
procedure Sub_007D03B8(A0: TXGameObject; A1: Single);
procedure Sub_007D03E4(A0: TXGameObject; A1: Boolean);
procedure Sub_007D0404(A0: TXGameObject; A1: Byte);
procedure Sub_007D042C(A0: TXGameObject; A1: Single);
procedure Sub_007D0458(A0: TXGameObject; A1: Boolean);
procedure Sub_007D0498(A0: TXGameObject; A1: Byte);
procedure Sub_007D04C0(A0: TXGameObject; A1: Single);
procedure Sub_007D04EC(A0: TXGameObject; A1: Boolean);
procedure Sub_007D050C(A0: TXGameObject; A1: Byte);
procedure Sub_007D0534(A0: TXGameObject; A1: Single);
procedure Sub_007D0560(A0: TXGameObject; A1: Boolean);
{ PORT: the frame box centre of Sub_007CEF80 (0x7CEFC2..0x7CF0D0), separate so that it can be tested }
function Sub_007CEF80BoxCentre(const AMin, AMax: TAffineVector; const AAbsolute: TMatrix;
  const APosition: TVector): TAffineVector;

var
  G_008FA5D4: TXGameObject = nil;          { the null game object (owner of the null track point) }
  G_008FA5D8: TObject = nil;               { the null track point (TXTrackPoint) }
  G_008FA5DC: TXCollisionInterface = nil;  { the null collision interface }
  G_008FA5E0: TObject = nil;               { material library of the null shader (TOSWMaterialLibrary) }
  G_008FA5E4: TObject = nil;               { its first material }
  G_009051E8: TXActorProperty = nil;       { scratch actor property (auto children) }
  G_009051EC: TXMaterialProperty = nil;    { scratch material property (auto children) }
  G_008FA704: Integer = 0;                 { 0x8FA704: render counter of the child objects }

implementation

uses
  D7Math, D7Compare, Math, OSWGeometry, OSWCadencer, ValueReader, XPlayer, XGroup, XProject, XSpacePartition, XDecal, XRace,
  XTrackPoint,
  XLightShader, XObjectCollection, XDateTimeManager, XLODActorLibrary, XBaseActor, XResource, OSWVectorFileObjects, XTerrain, XMaterialLibraryInterface, OSWSound, XTerrainData, XCliff, XCollisionInertia, XWorld, XRenderPool, OSWState, OSWOpenGL, OSWPersistentClasses, OSWImposter, XShadowMap, XSeason, OSWCollection, OSWSerializer, XParticleFX, Types, XMath, XSoundLibrary, XRenderer, XPath, XDScriptMisc, OC3Handles, XDMScript, OC3SyncGuard;

function Sub_007C32EC(A0: TXGameObject): TXStateMachine; begin Result := A0.Sub_007C32EC; end;
function Sub_007C3328(A0: TXGameObject): Boolean; begin Result := A0.Sub_007C3328; end;
function Sub_007C3384(A0: TXGameObject): Integer; begin Result := A0.Sub_007C3384; end;
function Sub_007C749C(A0: TXGameObject): Integer; begin Result := A0.Sub_007C749C; end;
function Sub_007C76EC(A0: TXGameObject): Integer; begin Result := A0.Sub_007C76EC; end;
function Sub_007C770C(A0: TXGameObject): Integer; begin Result := A0.Sub_007C770C; end;
function Sub_007C772C(A0: TXGameObject): Integer; begin Result := A0.Sub_007C772C; end;
function Sub_007C774C(A0: TXGameObject): Integer; begin Result := A0.Sub_007C774C; end;
function Sub_007C7784(A0: TXGameObject): Byte; begin Result := A0.Sub_007C7784; end;
procedure Sub_007CA2FC(A0: TXGameObject; const A1: AnsiString); begin A0.Sub_007CA2FC(A1); end;
procedure Sub_007CCA74(A0: TXGameObject; A1: Single); begin A0.Sub_007CCA74(A1); end;
function Sub_007CE3C0(A0: TXGameObject): Integer; begin Result := A0.Sub_007CE3C0; end;
function Sub_007CE430(A0: TXGameObject): AnsiString; begin Result := A0.Sub_007CE430; end;
function Sub_007CE4B0(A0: TXGameObject): AnsiString; begin Result := A0.Sub_007CE4B0; end;
function Sub_007CE4FC(A0: TXGameObject): Boolean; begin Result := A0.Sub_007CE4FC; end;
procedure Sub_007CE50C(A0: TXGameObject; A1: Boolean); begin A0.Sub_007CE50C(A1); end;
procedure Sub_007D02A8(A0: TXGameObject; A1: Byte); begin A0.Sub_007D02A8(A1); end;
procedure Sub_007D02D0(A0: TXGameObject; A1: Single); begin A0.Sub_007D02D0(A1); end;
procedure Sub_007D02FC(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D02FC(A1); end;
procedure Sub_007D031C(A0: TXGameObject; A1: Byte); begin A0.Sub_007D031C(A1); end;
procedure Sub_007D0344(A0: TXGameObject; A1: Single); begin A0.Sub_007D0344(A1); end;
procedure Sub_007D0370(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D0370(A1); end;
procedure Sub_007D0390(A0: TXGameObject; A1: Byte); begin A0.Sub_007D0390(A1); end;
procedure Sub_007D03B8(A0: TXGameObject; A1: Single); begin A0.Sub_007D03B8(A1); end;
procedure Sub_007D03E4(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D03E4(A1); end;
procedure Sub_007D0404(A0: TXGameObject; A1: Byte); begin A0.Sub_007D0404(A1); end;
procedure Sub_007D042C(A0: TXGameObject; A1: Single); begin A0.Sub_007D042C(A1); end;
procedure Sub_007D0458(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D0458(A1); end;
procedure Sub_007D0498(A0: TXGameObject; A1: Byte); begin A0.Sub_007D0498(A1); end;
procedure Sub_007D04C0(A0: TXGameObject; A1: Single); begin A0.Sub_007D04C0(A1); end;
procedure Sub_007D04EC(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D04EC(A1); end;
procedure Sub_007D050C(A0: TXGameObject; A1: Byte); begin A0.Sub_007D050C(A1); end;
procedure Sub_007D0534(A0: TXGameObject; A1: Single); begin A0.Sub_007D0534(A1); end;
procedure Sub_007D0560(A0: TXGameObject; A1: Boolean); begin A0.Sub_007D0560(A1); end;

function Player(O: TXGameObject): TXPlayer; inline;
begin
  Result := TXPlayer(O.FOwnerPlayer);
end;

function SpaceChild(O: TXGameObject): TXSpaceChild; inline;
begin
  Result := TXSpaceChild(O.TagObject);
end;

{ the project's current progress times (TXProject +$D8 deltaTime, +$E0 newTime) }
function ProjectTimes: TProgressTimes;
begin
  Result.deltaTime := G_008FA508.FDeltaTime;
  Result.newTime := G_008FA508.FNewTime;
end;

{ PORT: the name of an object for the report of stale handles }
function PortHandleName(O: TXGameObject): AnsiString;
begin
  Result := '';
  if O.FObjectData <> nil then
    Result := O.Sub_007C7DB8;
  if Result = '' then
    Result := O.ClassName;
end;

constructor TXGameObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Sub_007C34C8(nil);
end;

destructor TXGameObject.Destroy;
begin
  if OC3Handles.HandleCheck then                          // PORT: the name for the tombstone
    OC3Handles.HandleNote(Self, PortHandleName(Self), FUniqueID);
  Sub_007C37B4(False);
  inherited Destroy;
end;

{ PORT: the target, counted when it was destroyed (OC3Handles.HandleCheck) }
function TXGameObject.PortStateTargetObject: TObject;
begin
  Result := FStateTargetObject;
  if OC3Handles.HandleCheck and (Result <> nil) then
    OC3Handles.HandleStaleUse(Result, get_caller_addr(get_frame));
end;

{ PORT: with OC3Handles.HandleGuard the memory of a destroyed object is not used again at once }
procedure TXGameObject.FreeInstance;
begin
  if OC3Handles.HandleGuard or OC3Handles.HandleCheck then
  begin
    CleanupInstance;
    if not OC3Handles.HandleBury(Self) then
      FreeMem(Pointer(Self));
  end
  else
    inherited FreeInstance;
end;

function TXGameObject.Sub_007C32B8: Boolean;
begin
  if Visible and not FActive then
    Result := Parent.Sub_004CC3B0
  else
    Result := Visible;
end;

function TXGameObject.Sub_004CC3B0: Boolean;
begin
  Result := Sub_007C32B8;
end;

function TXGameObject.Sub_007C32D4: Boolean;
begin
  if (FOwnerPlayer = nil) or (FObjectData = nil) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007C32EC: TXStateMachine;
begin
  if Sub_007C330C then
    Result := FObjectData.StateMachineProperty.StateMachine
  else
    Result := nil;
end;

function TXGameObject.Sub_007C330C: Boolean;
begin
  Result := (FObjectData.StateMachineProperty <> nil) and FObjectData.StateMachineProperty.Enabled;
end;

function TXGameObject.Sub_007C3328: Boolean;
begin
  Result := FObjectData.StateMachineProperty.Active;
end;

procedure TXGameObject.Sub_007C3338(Value: Boolean);
begin
  if not FObjectData.Sub_00846764(FObjectData.StateMachineProperty) then
  begin
    FObjectData.StateMachineProperty.Active := Value;
    if FActive and (FOwnerPlayer <> nil) then
      Player(Self).Sub_0078EC24(Self);
  end;
end;

function TXGameObject.Sub_007C3384: Integer;
begin
  Result := FObjectData.StateMachineProperty.Interval;
end;

procedure TXGameObject.Sub_007C3394(Value: Integer);
begin
  if not FObjectData.Sub_00846764(FObjectData.StateMachineProperty) then
  begin
    FObjectData.StateMachineProperty.Interval := Value;
    if FActive and (FOwnerPlayer <> nil) then
      Player(Self).Sub_0078EC24(Self);
  end;
end;

procedure TXGameObject.Sub_007C33E0(Value: Integer);
begin
  if not FObjectData.Sub_00846764(FObjectData.StateMachineProperty) then
  begin
    FObjectData.StateMachineProperty.Interval := Value;
    if FActive and (FOwnerPlayer <> nil) then
      Player(Self).Sub_0078E448(True);
  end;
end;

function TXGameObject.Sub_007C342C: AnsiString;
begin
  if Sub_007C330C then
    Result := Sub_007C32EC.Sub_00863B2C
  else
    Result := '';
end;

procedure TXGameObject.Sub_007C34C8(AOwner: TComponent);
begin
  if AOwner <> nil then
    AOwner.InsertComponent(Self);                         // PORT: native calls slot +$74 of AOwner with Self
  ObjectsSorting := osNone;                               // 0x4CC3B4
  VisibilityCulling := vcNone;                            // 0x4CC3C0
  FField0743 := -1;
  FField0746 := 0;
  FField0165 := -1;
  FField0166 := -1;
  FActive := False;
  if FActor = nil then
  begin
    FActor := TXLODProxyActor(Sub_004C9EE4(TXLODProxyActor));
    FActor.FOnFrameChanged := Sub_007CCE70;
    FActor.FOnEndFrameReached := Sub_007CCED4;
    FActor.FOnStartFrameReached := Sub_007CCF38;
    FActor.FField0545 := Sub_007CFA9C;
    if (G_008FA508 <> nil) and (G_008FA508.Cadencer <> nil) then
      FActor.Sub_0056A690(G_008FA508.Cadencer.Sub_0050B6D4);
  end;
  FField0544 := nil;
  OnEvent1081 := nil;
  OnEvent1082 := nil;
  FOwnerPlayer := nil;
  FGroup := nil;
  FStateTargetObject := nil;
  FField0408 := nil;
  FStateTargetPosition := NullVector;
  FField0794 := 0;
  FObjectData := nil;
  FField0495 := G_008FA5D8;
  FCollisionData := G_008FA5DC;
  FAnimationController := TXAnimationController.Create;
  FAnimationController.Sub_0086EDB8(Self);
  FDecal := nil;
  FField0433 := YVector;
  FField0432 := XVector;
  FField0146 := FField0432;
  FField0226 := True;
  FField0556 := '';
  FField0553 := '';
  FField0558 := '';
  FField0557 := -1;
  FField0554 := -1;
  FField0559 := -1;
  FField0801 := 0;
  FField0418 := 0;
  FPicked := False;
  FField0378 := 0;
  FField0370 := 0;
  FField0379 := False;
  FField0163 := -1;
  FField0164 := -1;
  FCollidedTag := 0;
  FUniqueID := 0;
  FField0694 := nil;
  FField0771 := nil;
  DynamicUniforms := nil;
  FCollisionInertia := nil;
  FField0169 := False;
  FField0651 := nil;
  FField0843 := 0;
  FField0337 := nil;
end;

procedure TXGameObject.Sub_007C37B4(ARemoveFromParent: Boolean);
begin
  if FCollisionData.FWorld <> nil then
    TXWorld(FCollisionData.FWorld).Sub_007D7630(FCollisionData);
  Sub_007C39A0;
  if (FObjectData <> nil) and Sub_007C330C and Sub_007C3328 and
    (Length(FObjectData.StateMachineProperty.DestroyStateName) > 0) then
    Sub_007CA310(FObjectData.StateMachineProperty.DestroyStateName);
  if FObjectData <> nil then
  begin
    Sub_007CE44C('');
    Sub_007CE4CC('');
  end;
  if TagObject is TXSpaceChild then
    Sub_007CEF24(TagObject);
  if not FActive then
    Sub_007CED58;
  if FDecal <> nil then
  begin
    if G_008FA508.GetDecalManager <> nil then
      G_008FA508.GetDecalManager.Sub_0080C7D0(FDecal)
    else
      FDecal.Free;
    FDecal := nil;
  end;
  if (FOwnerPlayer <> nil) and FActive then
    Player(Self).Sub_0078ED30(Self);
  FOwnerPlayer := nil;
  if FField0495 <> G_008FA5D8 then
  begin
    FField0495.Free;
    FField0495 := G_008FA5D8;
  end;
  if FCollisionData <> G_008FA5DC then
  begin
    FCollisionData.Free;
    FCollisionData := G_008FA5DC;
  end;
  if FObjectData <> nil then
  begin
    FObjectData.Free;
    FObjectData := nil;
  end;
  if FAnimationController <> nil then
  begin
    FAnimationController.Free;
    FAnimationController := nil;
  end;
  if DynamicUniforms <> nil then
  begin
    DynamicUniforms.Free;
    DynamicUniforms := nil;
  end;
  if FCollisionInertia <> nil then
  begin
    FCollisionInertia.Free;
    FCollisionInertia := nil;
  end;
  FField0169 := False;
  if ARemoveFromParent and (Parent <> nil) then
    Parent.Sub_004CBC20(Self, False);
end;

procedure TXGameObject.Sub_007C39A0;
var
  N, I: Integer;
begin
  N := Count;
  for I := N - 1 downto 0 do
    if FActor <> Children[I] then
      Children[I].Free;
end;

procedure TXGameObject.Assign(Source: TPersistent);
var
  S: TXGameObject;
begin
  if Source is TXGameObject then
  begin
    S := TXGameObject(Source);
    FActive := S.FActive;
    Sub_007C7300(S.FOwnerPlayer);
    Sub_007C6E28(S.FObjectData, S.Position.Sub_00890D28, nil, nil, nil, nil, nil, nil, nil);
    FActor.Assign(S.FActor);
    FActor.FOnFrameChanged := Sub_007CCE70;
    FActor.FOnEndFrameReached := Sub_007CCED4;
    FActor.FOnStartFrameReached := Sub_007CCF38;
    FStateTargetObject := S.FStateTargetObject;
    FField0408 := S.FField0408;
    FStateTargetPosition := S.FStateTargetPosition;
    FField0794 := S.FField0794;
    if S.FField0495 <> G_008FA5D8 then
    begin
      if FField0495 = G_008FA5D8 then
        FField0495 := TXTrackPoint.Create(Self);
      TXTrackPoint(FField0495).Sub_007D2E38(TXTrackPoint(S.FField0495));
    end
    else if FField0495 <> G_008FA5D8 then
    begin
      FField0495.Free;
      FField0495 := G_008FA5D8;
    end;
    if S.FCollisionData <> G_008FA5DC then
    begin
      if FCollisionData = G_008FA5DC then
        FCollisionData := TXCollisionInterface.Create;
      FCollisionData.Sub_0084A480(S.FCollisionData);
    end
    else if FCollisionData <> G_008FA5DC then
    begin
      FCollisionData.Free;
      FCollisionData := G_008FA5DC;
    end;
    FAnimationController.Sub_0086F5F4(S.FAnimationController);
    FAnimationController.Sub_0086EDB8(Self);
    FAnimationController.Member0064 := TXAnimationCyclesList(Sub_007CBE5C);
    FField0433 := S.FField0433;
    FField0432 := S.FField0432;
    FField0146 := S.FField0146;
    FField0226 := S.FField0226;
    FField0544 := nil;
    OnEvent1081 := nil;
    OnEvent1082 := nil;
    FField0556 := S.FField0556;
    FField0553 := S.FField0553;
    FField0558 := S.FField0558;
    FField0557 := S.FField0557;
    FField0554 := S.FField0554;
    FField0559 := S.FField0559;
    FField0801 := S.FField0801;
    FField0418 := S.FField0418;
    FPicked := S.FPicked;
    FField0378 := S.FField0378;
    FField0370 := S.FField0370;
    Up.Assign(S.Up);
    Direction.Assign(S.Direction);
    Scale.Assign(S.Scale);
    FField0163 := S.FField0163;
    FField0164 := S.FField0164;
    FCollidedTag := S.FCollidedTag;
    FField0694 := S.FField0694;
    FField0771 := S.FField0771;
    if DynamicUniforms <> nil then
      TXDynamicUniforms(DynamicUniforms).Sub_00858E88(TXDynamicUniforms(S.DynamicUniforms));
    Sub_007CFA24(S.FField0169);
    if FCollisionInertia <> nil then
      TXCollisionInertia(FCollisionInertia).Sub_0082BB94(TXCollisionInertia(S.FCollisionInertia));
    FField0337 := S.FField0337;
  end;
end;

procedure TXGameObject.Sub_004CBD30(var rci: TRenderContextInfo);
begin
  Sub_007C3DC0(rci);
end;

procedure TXGameObject.Sub_007C3DC0(var rci: TRenderContextInfo);
var
  Dist: Single;
  LM: Integer;
  Old: TXLODActor;
  Flag, Flag2, R: Boolean;
  L10, LP: TXRenderPoolItem;
  L14: TXRenderShaderLODList;
  S18: TXLODProxyActor;
  R20: TProgressTimes;
  V30: TVector;
  X: TOSWBaseSceneObject;
  St: TXLightShader;
  E: TXShaderLOD;
  Cache: TOSWStateCache;
  Owner: TXLODActor;
  I, N: Integer;
begin
  if FActive then
  begin
    X := FParent;
    L10 := TXRenderPoolItem(TXSpaceChild(TagObject).FarPoolItem);
    LP := TXRenderPoolItem(TXSpaceChild(TagObject).NearPoolItem);
    L14 := TXSpaceChild(TagObject).ShaderLODList;
  end
  else
  begin
    X := Sub_007CFD08.FParent;
    L10 := nil;
    LP := TXRenderPoolItem(FField0694);
    L14 := FField0771;
  end;
  St := TXShadowMap(X.FParent).FLightShader;
  Flag := St.F30 and St.GetGLSLSupport;
  Cache := TOSWStateCache(rci.GLStates);
  Dist := Sub_004A396C(rci.cameraPosition, Sub_004CA480^);
  if (L10 <> nil) and not rci.ignoreMaterials and (Dist >= L10.MinDistance) then
  begin
    if Flag then
    begin
      St.Sub_0085B184(-7);
      Cache.Sub_0088F1B8(St, rci, Self);
    end;
    Sub_004A257C(rci.cameraPosition, Sub_004CA480^, V30);
    TImposter(L10.Owner).Sub_0055DC74(rci, Sub_004CA480^, V30, Scale.Sub_00890BF0);
    if Flag then
      Cache.Sub_0088F244(St, rci);
  end
  else if (LP <> nil) and ((not rci.ignoreMaterials and (Dist >= LP.MinDistance)) or
    (rci.ignoreMaterials and (Dist >= LP.SimpleMinDistance))) then
  begin
    if (not rci.ignoreMaterials and (Dist < LP.MaxDistance)) or (rci.ignoreMaterials and (Dist < LP.SimpleMaxDistance)) then
    begin
      if Flag then
      begin
        St.Sub_0085B184(-7);
        Cache.Sub_0088F1B8(St, rci, Self);
      end;
      LP.LibMaterial.Sub_004F00DC(rci);
      Owner := TXLODActor(LP.Owner);
      Owner.FMeshObjectsLibrary.Sub_0055B948;
      Owner.Sub_00566078(rci, 1);
      S18 := FActor;
      if not rci.ignoreMaterials then
      begin
        S18.FMasterObject.FDistance2 := Dist;
        S18.FField0627 := S18.FMasterObject.Sub_005658F4(S18.FLOD).Sub_00562394(Dist);
      end
      else
      begin
        S18.FMasterObject.FDistance2 := S18.FMasterObject.FMeshPoolMinDist2;
        S18.FField0627 := S18.FMasterObject.Sub_005658F4(S18.FLOD).Sub_00562394(S18.FMasterObject.FMeshPoolMinDist2);
      end;
      Old := S18.FMasterObject;
      if not FActive then
        Sub_007CBFE4;
      S18.Sub_00568A78;
      if (S18.FProgressTimes.newTime > S18.FLastProgressTime) and
        (FActive or (Ord(FObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption) = 2)) then
      begin
        S18.FMasterObject.Sub_005524C0(S18.FProgressTimes);
        S18.FLastProgressTime := S18.FProgressTimes.newTime;
      end;
      if S18.FMasterObject = Old then
      begin
        if Sub_004CC458 then
        begin
          GetEffects.Sub_004CCF70(rci);
          S18.FMasterObject.Sub_005661A0(rci, Sub_004CA154^);
          GetEffects.Sub_004CCFBC(rci);
        end
        else
          S18.FMasterObject.Sub_005661A0(rci, Sub_004CA154^);
      end;
      S18.Sub_00568920;
      Owner.FMeshObjectsLibrary.Sub_0055B954(rci);
      Owner.Sub_00566E78(rci);
      Owner.FMeshObjectsLibrary.Sub_0055B988(rci);
      LP.LibMaterial.Sub_004F025C(rci);
      if Flag then
        Cache.Sub_0088F244(St, rci);
    end;
  end
  else if L14 <> nil then
  begin
    if not rci.ignoreMaterials then
      E := L14.Sub_0054762C(Dist)
    else
      E := L14.Sub_00547640(Dist);
    if E = nil then Exit;
    LM := 0;
    if rci.ignoreMaterials then
    begin
      if E.NoRenderInIMMode then
        R := False
      else
      begin
        LM := E.ShaderIDIM;
        R := St.Sub_0085AF74(LM) <> nil;
      end;
    end
    else
    begin
      LM := E.ShaderID;
      R := St.Sub_0085AF74(LM) <> nil;
    end;
    if Flag then
      if R then
      begin
        St.Sub_0085B184(LM);
        Cache.Sub_0088F1B8(St, rci, Self);
      end
      else
      begin
        St.Sub_0085B184(-7);
        Cache.Sub_0088F1B8(St, rci, Self);
      end;
    rci.currentLibMaterial := TOSWLibMaterial(L14.Sub_00547668);
    if rci.currentLibMaterial <> nil then
    begin
      if rci.ignoreMaterials then
      begin
        if (Ord(rci.currentLibMaterial.Material.FBlendingMode) = 3) or
          (Ord(rci.currentLibMaterial.Material.FBlendingMode) = 4) then
        begin
          Flag2 := True;
          rci.currentLibMaterial.Sub_004F00DC(rci);
        end
        else
        begin
          Flag2 := False;
          Cache.Sub_0088F148(TOSWState(0));
        end;
      end
      else
      begin
        Flag2 := True;
        rci.currentLibMaterial.Sub_004F00DC(rci);
        if 2 in Cache.SpecialTags then
          rci.currentLibMaterial.ShaderTexEx.Sub_004EEC6C(rci);
      end;
    end
    else
      Flag2 := False;
    if not FActive then
    begin
      R20 := TOSWCadencer(FScene.Cadencer).Sub_0050B6D4;
      if R20.newTime > FField0418 then
      begin
        Sub_004CBB74(R20);
        FField0418 := R20.newTime;
      end;
      Sub_007CBFE4;
    end;
    glPushMatrix;
    glMultMatrixf(PGLfloat(Sub_004CA154));
    if (DynamicUniforms <> nil) and (3 in Cache.SpecialTags) then
      TXLightShader(Cache.Sub_0088F1A0).F90.Sub_0085A694(TXDynamicUniforms(DynamicUniforms));
    if Sub_004CC458 then
      GetEffects.Sub_004CCD2C(FScene.CurrentBuffer, rci);
    if TOSWObjectStyle(2) in FObjectStyle then
      Cache.Sub_0088F148(TOSWState(5));
    FActor.Sub_00569104(rci, Dist);
    if TOSWObjectStyle(2) in FObjectStyle then
      Cache.Sub_0088F0F0(TOSWState(5));
    if TOSWObjectStyle(1) in FObjectStyle then
      Cache.Sub_0088F9FC;
    if Sub_004CC458 then
      GetEffects.Sub_004CCD80(FScene.CurrentBuffer, rci);
    glPopMatrix;
    if Flag2 then
    begin
      if 2 in Cache.SpecialTags then
        rci.currentLibMaterial.ShaderTexEx.Sub_004EECC8(rci);
      rci.currentLibMaterial.Sub_004F025C(rci);
    end;
    rci.currentLibMaterial := nil;
    if Flag then
      Cache.Sub_0088F244(St, rci);
    if (Count - 1 > 0) and ((L14 = nil) or ((Dist < L14.LODList.Field30) and (L14.LODList.Field29 <> 0))) then
    begin
      N := Count - 1;
      for I := 1 to N do
        Children[I].Sub_004CBD30(rci);
    end;
  end;
end;

procedure TXGameObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  Sub_007C4478(rci, ARenderSelf, ARenderChildren);
end;

procedure TXGameObject.Sub_007C4478(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  R: TXSpaceChild;
begin
  if not ARenderSelf or not FActive then Exit;
  R := TXSpaceChild(TagObject);
  if (DynamicUniforms <> nil) and (3 in TOSWStateCache(rci.GLStates).SpecialTags) then
    TXLightShader(TOSWStateCache(rci.GLStates).Sub_0088F1A0).F90.Sub_0085A694(TXDynamicUniforms(DynamicUniforms));
  FActor.Sub_00569104(rci, R.Distance);
  if Count - 1 <= 0 then Exit;
  if not ARenderChildren then Exit;
  if (R.ShaderLODList = nil) or ((R.Distance < R.ShaderLODList.LODList.Field30) and
    (R.ShaderLODList.LODList.Field29 <> 0)) then
    Sub_007C46B8(rci);
end;

procedure TXGameObject.Sub_007C4520(var rci: TRenderContextInfo; var ARenderSelf, ARenderChildren: Boolean);
var
  Box: TAABB;
begin
  if Ord(rci.visibilityCulling) in [2, 3] then
  begin
    if Ord(rci.visibilityCulling) = 2 then
    begin
      ARenderSelf := (TOSWObjectStyle(3) in FObjectStyle) or
        Sub_004A7E28(PAffineVector(Sub_004CA480)^, rci.rcci, Sub_004CA7DC);
      ARenderChildren := Count > 1;
    end
    else
    begin
      Box := Sub_004CA6AC;   { slot 22 AxisAlignedBoundingBox (with the own matrix), as the original }
      ARenderSelf := (TOSWObjectStyle(3) in FObjectStyle) or Sub_004A8448(Box.Min, Box.Max, rci.rcci);
      ARenderChildren := ARenderSelf and (Count > 1);
    end;
  end
  else
  begin
    ARenderSelf := True;
    ARenderChildren := Count > 1;
  end;
end;

function TXGameObject.Sub_007C45E4(var rci: TRenderContextInfo): Integer;
var
  D: Single;
  F: TXRenderPoolItem;
  L: TXRenderShaderLODList;
begin
  Result := -1;
  F := TXRenderPoolItem(FField0694);
  L := FField0771;
  if (F = nil) and (L = nil) then Exit;
  D := Sub_004A396C(rci.cameraPosition, Sub_004CA480^);
  if rci.ignoreMaterials then
  begin
    if (F <> nil) and (D >= F.SimpleMinDistance) then
    begin
      if D < F.SimpleMaxDistance then F.List.Sub_0089DD90(Self);
    end
    else if L <> nil then
      Result := L.OnRenderSimple(Self, D);
  end
  else
  begin
    if (F <> nil) and (D >= F.MinDistance) then
    begin
      if D < F.MaxDistance then F.List.Sub_0089DD90(Self);
    end
    else if L <> nil then
      Result := L.OnRender(Self, D);
  end;
end;

procedure TXGameObject.Sub_007C46B8(var rci: TRenderContextInfo);
var
  Saved: TOSWVisibilityCulling;
  B1, B2: Boolean;
  I, N: Integer;
  C: TXGameObject;
begin
  Saved := rci.visibilityCulling;
  if Ord(FVisibilityCulling) <> 0 then rci.visibilityCulling := FVisibilityCulling;
  N := Count - 1;
  for I := 1 to N do
  begin
    C := TXGameObject(FChildren.List^[I]);
    if C.FVisible then
    begin
      C.Sub_007C4520(rci, B1, B2);
      if B1 then
        if Sub_004CC458 then
        begin
          if GetEffects.Sub_004CCE00(FScene.CurrentBuffer, rci) then
            if (C.Sub_007C45E4(rci) <> -1) and B2 then
              C.Sub_007C46B8(rci);
        end
        else if (C.Sub_007C45E4(rci) <> -1) and B2 then
          C.Sub_007C46B8(rci);
    end;
  end;
  rci.visibilityCulling := Saved;
end;

procedure TXGameObject.Sub_007C4798(var rci: TRenderContextInfo);
var
  R: TProgressTimes;
begin
  if not FActive then
  begin
    R := TOSWCadencer(FScene.Cadencer).Sub_0050B6D4;
    if R.newTime > FField0418 then
    begin
      Sub_004CBB74(R);
      FField0418 := R.newTime;
    end;
    Sub_007CBFE4;
  end;
  glPushMatrix;
  glMultMatrixf(PGLfloat(Sub_004CA154));
  if (DynamicUniforms <> nil) and (3 in TOSWStateCache(rci.GLStates).SpecialTags) then
    TXLightShader(TOSWStateCache(rci.GLStates).Sub_0088F1A0).F90.Sub_0085A694(TXDynamicUniforms(DynamicUniforms));
  if Sub_004CC458 then
  begin
    GetEffects.Sub_004CCD2C(FScene.CurrentBuffer, rci);
    FActor.Sub_00569104(rci, Sub_004A396C(rci.cameraPosition, Sub_004CA480^));
    GetEffects.Sub_004CCD80(FScene.CurrentBuffer, rci);
  end
  else
    FActor.Sub_00569104(rci, Sub_004A396C(rci.cameraPosition, Sub_004CA480^));
  glPopMatrix;
end;

procedure TXGameObject.Sub_007C48B4(var rci: TRenderContextInfo; Distance2: Single);
var
  M: TXLODActor;
  K: TObject;
  I, N: Integer;
  C: TXGameObject;
  W: TXLODProxyActor;
begin
  W := FActor;
  if not rci.ignoreMaterials then
  begin
    M := W.FMasterObject;
    M.FDistance2 := Distance2;
    W.FField0627 := M.Sub_005658F4(W.FLOD).Sub_00562394(Distance2);
  end
  else
  begin
    M := W.FMasterObject;
    if (M.Tag = 300) and (Distance2 > M.TagFloat) then Exit;
    M.FDistance2 := M.FMeshPoolMinDist2;
    W.FField0627 := M.Sub_005658F4(W.FLOD).Sub_00562394(W.FMasterObject.FMeshPoolMinDist2);
  end;
  M := W.FMasterObject;
  if not FActive then Sub_007CBFE4;
  W.Sub_00568A78;
  if (W.FProgressTimes.newTime > W.FLastProgressTime) and
    (FActive or (Ord(FObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption) = 2)) then
  begin
    W.FMasterObject.Sub_005524C0(W.FProgressTimes);
    W.FLastProgressTime := W.FProgressTimes.newTime;
  end;
  if M = W.FMasterObject then
  begin
    if Sub_004CC458 then
    begin
      GetEffects.Sub_004CCF70(rci);
      W.FMasterObject.Sub_005661A0(rci, Sub_004CA154^);
      GetEffects.Sub_004CCFBC(rci);
    end
    else
      W.FMasterObject.Sub_005661A0(rci, Sub_004CA154^);
  end;
  W.Sub_00568920;
  if FActive and (Distance2 < FActor.FMasterObject.FMeshChildPoolMaxDist2) and
    (Ord(FActor.FMasterObject.FMeshChildPooled) <> 0) then
  begin
    K := Sub_007CCF9C;
    N := Count - 1;
    if not rci.ignoreMaterials then
    begin
      for I := 1 to N do
      begin
        C := TXGameObject(Children[I]);
        if C.FVisible and (C.FField0694 <> nil) and (Distance2 >= TXRenderPoolItem(C.FField0694).MinDistance) and
          (Distance2 < TXRenderPoolItem(C.FField0694).MaxDistance) then
          if TXRenderPoolItem(C.FField0694).LibMaterial = K then C.Sub_007C48B4(rci, Distance2)
          else if Ord(FActor.FMasterObject.FMeshChildPooled) = 2 then
            TXRenderPoolItem(C.FField0694).List.Sub_0089DD90(C);
      end;
    end
    else
    begin
      for I := 1 to N do
      begin
        C := TXGameObject(Children[I]);
        if C.FVisible and (C.FField0694 <> nil) and (Distance2 < TXRenderPoolItem(C.FField0694).SimpleMaxDistance) then
          if TXRenderPoolItem(C.FField0694).LibMaterial = K then C.Sub_007C48B4(rci, Distance2)
          else if Ord(FActor.FMasterObject.FMeshChildPooled) = 2 then
            TXRenderPoolItem(C.FField0694).List.Sub_0089DD90(C);
      end;
    end;
  end;
  Inc(G_008FA704);
end;

procedure TXGameObject.Sub_007C4BA4;
var
  SM: TXStateMachine;
begin
  SM := FObjectData.StateMachineProperty.StateMachine;
  SM.FField0842 := Self;
  SM.Sub_00863984;
end;

procedure TXGameObject.Sub_007C4BBC;
var
  SM: TXStateMachine;
begin
  SM := FObjectData.StateMachineProperty.StateMachine;
  SM.FField0842 := Self;
  SM.Sub_008639CC;
end;

procedure TXGameObject.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  Sub_007C4BD4(ProgressTime);
end;

procedure TXGameObject.Sub_007C4BD4(const ProgressTime: TProgressTimes);
var
  L: Single;
begin
  { written from the disassembly (the recovery has no body) }
  if FActive and (ProgressTime.newTime > FField0418) then
  begin
    if FObjectData.StateMachineProperty.Active and (Ord(FObjectData.StateMachineProperty.ProgressOption) <> 3) then
    begin
      // 0x872CE4/0x872DBC: interval factor (Single) * (deltaTime * 1000), x87 extended, / interval + accumulator
      FField0801 := KeepExt(Sub_00872CE4.GetCurrentIntervalFactor) * (ProgressTime.deltaTime * 1000) / Sub_007C3384 + FField0801;
      if FField0801 > 1 then
      begin
        L := Sub_004A69FC(FField0801);
        Sub_007C4F50(ProgressTime);
        FField0801 := L;
      end;
    end;
    FField0379 := False;
    Sub_007C4EEC(ProgressTime, False);
    Sub_004CBB74(ProgressTime);
    FField0418 := ProgressTime.newTime;
  end;
  FActor.Sub_00890850(ProgressTime);  { 0x7C4CAB: also for an object that is not active or was moved already }
end;

procedure TXGameObject.Sub_007C4CC8(const ProgressTime: TProgressTimes);
var
  L: Single;
begin
  if FActive and (ProgressTime.newTime > FField0418) then
  begin
    if FObjectData.StateMachineProperty.Active then
    begin
      // 0x872CE4/0x872DBC: interval factor (Single) * (deltaTime * 1000), x87 extended, / interval + accumulator
      FField0801 := KeepExt(Sub_00872CE4.GetCurrentIntervalFactor) * (ProgressTime.deltaTime * 1000) / Sub_007C3384 + FField0801;
      if FField0801 > 1 then
      begin
        L := Sub_004A69FC(FField0801);
        Sub_007C4F50(ProgressTime);
        FField0801 := L;
      end;
    end;
    FField0379 := False;
    Sub_007C4EEC(ProgressTime, True);
    Sub_007C4E98(ProgressTime);
    Sub_004CBB74(ProgressTime);
    FField0418 := ProgressTime.newTime;
  end;
end;

procedure TXGameObject.Sub_007C4DB0(const ProgressTime: TProgressTimes);
var
  L: Single;
begin
  if ProgressTime.newTime > FField0418 then
  begin
    if FObjectData.StateMachineProperty.Active and (Ord(FObjectData.StateMachineProperty.ProgressOption) <> 3) then
    begin
      // 0x872CE4/0x872DBC: interval factor (Single) * (deltaTime * 1000), x87 extended, / interval + accumulator
      FField0801 := KeepExt(Sub_00872CE4.GetCurrentIntervalFactor) * (ProgressTime.deltaTime * 1000) / Sub_007C3384 + FField0801;
      if FField0801 > 1 then
      begin
        L := Sub_004A69FC(FField0801);
        Sub_007C4F50(ProgressTime);
        FField0801 := L;
      end;
    end;
    FField0379 := False;
    Sub_007C4EEC(ProgressTime, True);
    Sub_004CBB74(ProgressTime);
    FField0418 := ProgressTime.newTime;
  end;
  FActor.Sub_00890850(ProgressTime);
end;

procedure TXGameObject.Sub_007C4E98(const ProgressTime: TProgressTimes);
begin
  FActor.Sub_00568FF8(ProgressTime);
end;

procedure TXGameObject.Sub_007C4EA4(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  FActor.Sub_00568FF8(ProgressTime);
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).FActor.Sub_00568FF8(ProgressTime);
end;

procedure TXGameObject.Sub_007C4EEC(const ProgressTime: TProgressTimes; AFlag: Boolean);
var
  D: Double;
  L: TXTrackPoint;
  OldTag: Integer;
  OldSpeed: Single;
begin
  L := TXTrackPoint(FField0495);
  if TObject(L) <> G_008FA5D8 then
  begin
    L.FFF := AFlag;
    D := ProgressTime.newTime - FField0418;
    OldTag := FField0808;                        { PORT: KeepBlowSpeed }
    OldSpeed := FActor.FIntervalFactor;
    L.Sub_007D316C(D);
    TXTrackPoint(FField0495).Sub_007D47A8(D);
    TXTrackPoint(FField0495).Sub_007D496C(D);
    if SyncGuardOn[sgKeepBlowSpeed] then         { PORT }
      with XDMScript.Sub_00705944.F4C.FRecordManager do
        if SyncKeepsBlowSpeed(OldTag, FField0808, OldSpeed, FActor.FIntervalFactor, FField0328, FMode) then
          FActor.FIntervalFactor := OldSpeed;
  end;
  if (FAnimationController <> nil) and (FAnimationController.PortHeldUntil > 0) then
    FAnimationController.PortHeldBlow;           { PORT: HoldBlow }
end;

procedure TXGameObject.Sub_007C4F50(const ProgressTime: TProgressTimes);
begin
  if not FObjectData.StateMachineProperty.Active then Exit;
  if Ord(FObjectData.StateMachineProperty.ProgressOption) = 3 then Exit;
  Sub_007C4BA4;
end;

function TXGameObject.Sub_004CA590: TVector;
begin
  Result := inherited Sub_004CA590;
end;

function TXGameObject.Sub_004CA690: TVector;
begin
  Result := FActor.Sub_004CA690;
end;

function TXGameObject.Sub_004CA6AC: TAABB;
{ 0x7C4F98: the actor box merged with the children boxes (each in its parent space), then through the own matrix }
var
  I: Integer;
  B: TAABB;
begin
  FActor.Sub_00569BAC(Result.Min, Result.Max);
  for I := 1 to Sub_004C9D90 - 1 do
  begin
    B := Sub_004C9D70(I).Sub_004CA740;
    Sub_004C4F4C(B, Sub_004C9D70(I).Sub_004CC288^);
    Sub_004C4DD8(Result, B);
  end;
  Sub_004C50E8(Result, Sub_004CC288^);
end;

function TXGameObject.Sub_004CA740: TAABB;
{ 0x7C501C: as Sub_004CA6AC without the final transform }
var
  I: Integer;
  B: TAABB;
begin
  FActor.Sub_00569BAC(Result.Min, Result.Max);
  for I := 1 to Sub_004C9D90 - 1 do
  begin
    B := Sub_004C9D70(I).Sub_004CA740;
    Sub_004C4F4C(B, Sub_004C9D70(I).Sub_004CC288^);
    Sub_004C4DD8(Result, B);
  end;
end;

function TXGameObject.Sub_004C99EC: Boolean;
begin
  Result := FActor.Sub_004C99EC;
end;

function TXGameObject.Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := AChild.Create(Self);
  Sub_004C9E8C(Result);
end;

function TXGameObject.Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := AChild.Create(Self);
  Sub_004CBBA0(0, Result);
end;

procedure TXGameObject.Sub_004C9E8C(AChild: TOSWBaseSceneObject);
var
  C: TXGameObject;
begin
  AChild.Sub_004C9DF0(True);
  inherited Sub_004C9E8C(AChild);
  if AChild is TXGameObject then
  begin
    AChild.Sub_004CC298(IdentityHmgMatrix);
    C := TXGameObject(AChild);
    if C.Sub_007C32D4 then
    begin
      C.Sub_007C804C(C.FActor.Sub_0056A5A0, False, True);
      C.Sub_007C7300(FOwnerPlayer);
      C.FActive := False;
    end;
  end;
end;

procedure TXGameObject.Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject);
var
  C: TXGameObject;
begin
  AChild.Sub_004C9DF0(True);
  inherited Sub_004CBBA0(AIndex, AChild);
  if AChild is TXGameObject then
  begin
    AChild.Sub_004CC298(IdentityHmgMatrix);
    C := TXGameObject(AChild);
    if C.Sub_007C32D4 then
    begin
      C.Sub_007C804C(C.FActor.Sub_0056A5A0, False, True);
      C.Sub_007C7300(FOwnerPlayer);
      C.FActive := False;
    end;
  end;
end;

function TXGameObject.Sub_007C5238(const AName, ARace: AnsiString; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty): TXGameObject;
{ 0x7C5238: new child object from race ARace / object item AName, owned by this object's player }
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  Result := nil;
  if not Sub_007C32D4 then Exit;
  Race := Project.GetRaces.Sub_00572DF0(ARace);
  if Race = nil then Exit;
  Item := Race.Sub_00572B04(AName);
  if Item = nil then Exit;
  Result := TXGameObject(Sub_004C9EE4(TXGameObject));
  Result.Sub_007C76B8(Item.GetLODActor);
  Result.Sub_007C7300(FOwnerPlayer);
  Result.Sub_007C6E28(Item.GetProperties, NullVector, A1, A2, A3, A4, A5, A6, A7);
end;

function TXGameObject.Sub_007C52E4(const AName, ARace: AnsiString): TXGameObject;
{ 0x7C52E4: as Sub_007C5238 without the check and the properties; the player field is copied directly.
  PORT: when race or item is missing the native result is the caller's EDI (uninitialised); nil here }
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  Result := nil;
  Race := Project.GetRaces.Sub_00572DF0(ARace);
  if Race = nil then Exit;
  Item := Race.Sub_00572B04(AName);
  if Item = nil then Exit;
  Result := TXGameObject(Sub_004C9EE4(TXGameObject));
  Result.Sub_007C76B8(Item.GetLODActor);
  Result.FOwnerPlayer := FOwnerPlayer;
  Result.Sub_007C6E28(Item.GetProperties, NullVector, nil, nil, nil, nil, nil, nil, nil);
end;

procedure TXGameObject.Sub_007C5368(P: TXActorProperty);
var
  N, R, K, I: Integer;
begin
  if (P <> nil) and FObjectData.Sub_00846754(FObjectData.ActorProperty) then
  begin
    Sub_007C74E8(P.LODActorName);
    FActor.Sub_00568C48(0);
    FActor.Sub_00568C20(P.DefaultMeshName);
    if P.RandomMeshName then
    begin
      N := 0;
      for I := 0 to P.GetCountUseableMeshes - 1 do
        if P.Sub_0083E290(I) then Inc(N);
      R := Random(N);
      K := 0;
      for I := 0 to P.GetCountUseableMeshes - 1 do
      begin
        if K = R then
        begin
          FActor.Sub_00568C48(I);
          Break;
        end;
        if P.Sub_0083E290(I) then Inc(K);
      end;
    end;
  end;
end;

procedure TXGameObject.Sub_007C5444(P: TXMaterialProperty);
var
  L: TStrings;
  S: TXProperties;
  E: TXMeshMaterialProperty;
begin
  L := nil;
  if P <> nil then
  begin
    S := FObjectData;
    if S.Sub_00846754(S.MaterialProperty) then
    begin
      Sub_007C7CE4(0);
      E := P.Sub_0083F060(FActor.FLOD);
      if E <> nil then
      begin
        FActor.Sub_00568CB4(E.DefaultMaterialName);
        if E.UseSeasonMaterial and (G_008FA508.FMap.FSeasonSet <> nil) then
        begin
          if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 0 then L := E.UseableSummerMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 1 then L := E.UseableAutumnMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 2 then L := E.UseableWinterMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 3 then L := E.UseableSpringMaterials;
        end
        else
          L := E.GetUseableMaterials;
        if E.RandomMaterialName and (L.Count > 0) then
          Sub_007C7CBC(L[Random(L.Count)])
        else if E.UseSeasonMaterial then
          Sub_007CA8D8;
      end;
    end;
  end;
end;

procedure TXGameObject.Sub_007C5594(P: TXScaleProperty);
var
  K: Single;
begin
  if (P <> nil) and FObjectData.Sub_00846754(FObjectData.ScaleProperty) and FActive then
  begin
    Scale.Sub_00890C7C(P.DefaultScale);
    if P.RandomScale and (P.MinScaleFactor <> P.MaxScaleFactor) then
      K := Abs(P.MinScaleFactor - P.MaxScaleFactor) * Random + Min(P.MinScaleFactor, P.MaxScaleFactor)
    else
      K := P.DefaultScaleFactor;
    with Scale do
    begin
      FCoords[0] := FCoords[0] * K;
      FCoords[1] := FCoords[1] * K;
      FCoords[2] := FCoords[2] * K;
    end;
  end;
end;

procedure TXGameObject.Sub_007C5640(P: TXDirectionUpProperty);
var
  V: Integer;
begin
  if P <> nil then
    if FObjectData.Sub_00846754(FObjectData.DirectionUpProperty) and FActive then
    begin
      Direction.FCoords := P.DefaultDirection;
      Up.FCoords := P.DefaultUp;
      if P.RandomPitchAngle then
      begin
        V := Random(360);
        if P.DeltaPitchAngle > 0 then V := V div Sub_004A6A5C(P.DeltaPitchAngle) * Sub_004A6A5C(P.DeltaPitchAngle);
      end
      else
        V := Sub_004A6A5C(P.DefaultPitchAngle);
      if V <> 0 then PitchAngle := V;
      if P.RandomRollAngle then
      begin
        V := Random(360);
        if P.DeltaRollAngle > 0 then V := V div Sub_004A6A5C(P.DeltaRollAngle) * Sub_004A6A5C(P.DeltaRollAngle);
      end
      else
        V := Sub_004A6A5C(P.DefaultRollAngle);
      if V <> 0 then RollAngle := V;
      if P.RandomTurnAngle then
      begin
        V := Random(360);
        if P.DeltaTurnAngle > 0 then V := V div Sub_004A6A5C(P.DeltaTurnAngle) * Sub_004A6A5C(P.DeltaTurnAngle);
      end
      else
        V := Sub_004A6A5C(P.DefaultTurnAngle);
      if V <> 0 then TurnAngle := V;
    end;
end;

procedure TXGameObject.Sub_007C57C4(P: TXDispersitionProperty);
var
  A, S, R: Single;
  V: TAffineVector;
  M: TAffineMatrix;
begin
  if P = nil then Exit;
  if not FObjectData.Sub_00846754(FObjectData.DispersitionProperty) then Exit;
  if not FActive then Exit;
  if P.MaxDispersition <= 0 then Exit;
  if P.RandomDispersition then
    R := Random(Sub_004A6A5C(P.MaxDispersition))
  else
    R := P.DefaultDispersition;
  S := Sin(Sub_004A64E4(R));
  A := Random * (2 * Pi);
  Sub_004A2188(V, Sin(A) * S, Cos(A) * S, -Cos(Sub_004A64E4(R)));
  Sub_004A21B4(M[0], Up.Sub_00890D28);
  Sub_004A21B4(M[1], Direction.Sub_00890D28);
  Sub_004A21B4(M[2], Sub_004A2A60(Up.Sub_00890D28, Direction.Sub_00890D28));
  V := Sub_004A4A50(V, M);
  Up.Sub_00890C7C(V);
end;

procedure TXGameObject.Sub_007C5958(P: TXAutoChildrenProperty);
var
  I, N: Integer;
  Saved: TObjectChanges;
  X: TXGameObject;
  D: TXObjectItem;
  S1, S2: AnsiString;
  R: TXMaterialProperty;
  T: TXLODActorCollection;
  L: TXMeshChildrenProperty;
  C: TXChildProperty;
  Y: TXRace;
begin
  L := nil;
  if (P <> nil) and FObjectData.Sub_00846754(FObjectData.AutoChildrenProperty) then
  begin
    L := P.Sub_00844258(Sub_007C749C);
    FField0741 := P.Custom;
  end;
  if (L <> nil) and (L.Sub_00843E5C > 0) then
  begin
    Sub_007C39A0;
    N := L.Sub_00843E5C - 1;
    for I := 0 to N do
    begin
      C := L.Sub_00843E04(I);
      if (C <> nil) and ((C.Option = 0) or (Random(2) = 1)) and (C.Option <> 2) then
      begin
        Y := G_008FA508.Sub_00710068.Sub_00572DF0(C.RaceName);
        if Y <> nil then
        begin
          D := Y.Sub_00572B04(C.BaseName);
          if D <> nil then
          begin
            Saved := FChanges;
            FChanges := FChanges + [TObjectChange(0)];
            X := TXGameObject(Sub_004C9EE4(TXGameObject));
            FChanges := Saved;
            X.Sub_007C76B8(D.GetLODActor);
            X.Sub_007C7300(FOwnerPlayer);
            if C.RandomMeshName and (C.Mesh.Count > 0) then S1 := C.Mesh[Random(C.Mesh.Count)]
            else S1 := C.DefaultMeshName;
            G_009051E8.Assign(D.GetProperties.ActorProperty);
            G_009051E8.RandomMeshName := False;
            G_009051E8.DefaultMeshName := S1;
            R := nil;
            if (Length(C.DefaultMaterialName) > 0) or (C.RandomMaterialName and (C.Materials.Count > 0)) then
            begin
              T := TXLODActor(X.Sub_007C76A8).Sub_00565904(S1);
              if T <> nil then
              begin
                if C.RandomMaterialName and (C.Materials.Count > 0) then S2 := C.Materials[Random(C.Materials.Count)]
                else S2 := C.DefaultMaterialName;
                if (T.FIndex >= 0) and (T.FIndex < D.GetProperties.MaterialProperty.GetMeshMaterialsCount) then
                begin
                  R := G_009051EC;
                  R.Assign(D.GetProperties.MaterialProperty);
                  R.Sub_0083F060(T.FIndex).RandomMaterialName := False;
                  R.Sub_0083F060(T.FIndex).DefaultMaterialName := S2;
                end;
              end;
            end;
            X.Sub_007C6E28(D.GetProperties, NullVector, G_009051E8, R, nil, nil, nil, nil, nil);
            if Length(C.StartStateName) > 0 then X.Sub_007CA310(C.StartStateName);
          end;
        end;
      end;
    end;
  end;
end;

procedure TXGameObject.Sub_007C5C68(P: TXDecalProperty);
var
  S: AnsiString;
begin
  if P = nil then Exit;
  if not FObjectData.Sub_00846754(FObjectData.DecalProperty) then Exit;
  if not FActive then Exit;
  if FDecal <> nil then
  begin
    G_008FA508.GetDecalManager.Sub_0080C7D0(FDecal);
    FDecal := nil;
  end;
  if P.RandomDecal and (P.DecalLibraryNames.Count > 0) then
    S := P.DecalLibraryNames[Random(P.DecalLibraryNames.Count)]
  else
    S := P.DefaultDecalName;
  FDecal := G_008FA508.GetDecalManager.Sub_0080C728(G_008FA508.GetSpacePartition, S);
  FDecal.Tag := PtrInt(Self);  // 0x7C5D50: owner object of the decal (TComponent +$0C)
  Sub_004CB948(Position);
end;

procedure TXGameObject.Sub_007C5D70(P: TXCollisionMaskProperty);
var
  T: TXCollisionInterface;
begin
  if FActive then
  begin
    T := FCollisionData;
    if T = G_008FA5DC then
      FCollisionData := TXCollisionInterface.Create
    else
      T.Sub_0084D080;
    FCollisionData.SetWorld(G_008FA508.FMap.FWorld);
    T := FCollisionData;
    T.FGameObject := Self;
    T.SetMask(P.Mask);
    T := FCollisionData;
    T.FPriority := P.Priority;
    T.FNullPriority := P.NullPriority;
    T.FRotate := P.Rotate;
    T.FScaleFactor := P.ScaleFactor;
    T.FTransformMaskOptions := P.TransformMaskOptions;
    T.FLayerOptions := P.LayerOptions;
    T.FOptions := P.Options;
    T.FTestTypeOption := P.TestTypeOption;
    T.FTestPriorityOption := P.TestPriorityOption;
    T.FOnFailed := Sub_007CA720;
    Exit;
  end;
  T := FCollisionData;
  if T = G_008FA5DC then Exit;
  T.Free;
  FCollisionData := G_008FA5DC;
end;

procedure TXGameObject.Sub_007C5E44(P: TXMoveProperty);
begin
  if FActive then
  begin
    if FField0495 = G_008FA5D8 then
      FField0495 := TXTrackPoint.Create(Self);
    TXTrackPoint(FField0495).F2C := P.MoveStepInterval;
    TXTrackPoint(FField0495).Sub_007D5CF4(P.MoveStep);
    TXTrackPoint(FField0495).F3C := P.EpsilonDistance;
    Sub_007CC138(P.VirtualDirection);
  end
  else if FField0495 <> G_008FA5D8 then
  begin
    FField0495.Free;
    FField0495 := G_008FA5D8;
  end;
end;

procedure TXGameObject.Sub_007C5EC8(P: TXRotateProperty);
begin
  if FActive then
  begin
    if FField0495 = G_008FA5D8 then
      FField0495 := TXTrackPoint.Create(Self);
    TXTrackPoint(FField0495).F34 := P.TurnStepInterval;
    TXTrackPoint(FField0495).F38 := P.TurnStep;
    TXTrackPoint(FField0495).F40 := P.EpsilonAngle;
    FField0433 := P.VirtualUp;
  end
  else if FField0495 <> G_008FA5D8 then
  begin
    FField0495.Free;
    FField0495 := G_008FA5D8;
  end;
end;

procedure TXGameObject.Sub_007C5F54(P: TXSoundProperty);
{ 0x7C5F54: the sound emitter of the object (id -1) set from the sound property and started }
var
  Lib: TObject;
  E: TOSWBSoundEmitter;
begin
  if (Length(P.SoundLibraryName) > 0) and (Length(P.SoundSourceName) > 0) then
  begin
    Lib := Sub_007CCE28;
    if Lib = nil then Exit;
    E := Sub_005149B0(-1, Self);
    E.FSource.SoundLibrary := TOSWSoundLibrary(Lib);
    E.FSource.SoundName := P.SoundSourceName;
    if E.FSource.Sub_005151E8 <> nil then
      E.FSource.Assign(E.FSource.Sub_005151E8);   // virtual +$08 (TPersistent.Assign)
    E.FSource.VolumeRadius := P.SoundRadius;
    E.FSource.Volume := P.SoundVolume;
    E.Sub_00516B70(True, False, 0);
  end;
end;

procedure TXGameObject.Sub_007C5FE8(P: TXPFXProperty);
var
  I, N: Integer;
  L: TStringList;
  C: TOSWCollectionItemClass;
  O: TOSWBaseBehaviour;
  St: TOSWParserStruct;
begin
  if Length(Trim(P.LibSourceName)) > 0 then
  begin
    L := TStringList.Create;
    L.CommaText := P.LibSourceName;
    N := L.Count - 1;
    for I := 0 to N do
      if Length(L[I]) > 0 then
        Sub_00761BF8(G_008FA508.Resource.F90, Self, L[I], L[I]);
    L.Free;
  end;
  if Length(Trim(P.BehaviourClass)) > 0 then
  begin
    C := Sub_004C4254(P.BehaviourClass);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    begin
      O := TOSWBaseBehaviour(Sub_004C4A80(GetBehaviours, C));
      if O <> nil then
      begin
        O.Sub_004CC720;
        if TOSWParserStruct(P.BehaviourStruct).Sub_008959B0 > 0 then
          O.Sub_004CC5FC(TOSWParserStruct(P.BehaviourStruct));
      end;
    end;
  end;
  if Length(Trim(P.EffectClass)) > 0 then
  begin
    C := Sub_004C4254(P.EffectClass);
    if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
    begin
      O := TOSWBaseBehaviour(Sub_004C4A80(GetEffects, C));
      if O <> nil then
      begin
        O.Sub_004CC720;
        if TOSWParserStruct(P.EffectStruct).Sub_008959B0 > 0 then
          O.Sub_004CC5FC(TOSWParserStruct(P.EffectStruct));
      end;
    end;
  end;
  St := TOSWParserStruct(P.Effects);
  if (St <> nil) and (St.Sub_008959B0 > 0) then
  begin
    N := St.Sub_008959B0 - 1;
    for I := 0 to N do
    begin
      C := Sub_004C4254(St.Sub_00895D5C(I).Sub_00896BAC('ClassName', ''));
      if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      begin
        O := TOSWBaseBehaviour(Sub_004C4A80(GetEffects, C));
        if O <> nil then
        begin
          O.Sub_004CC720;
          if St.Sub_00895D5C(I).Sub_008959B0 > 0 then O.Sub_004CC5FC(St.Sub_00895D5C(I));
        end;
      end;
    end;
  end;
  St := TOSWParserStruct(P.Behaviours);
  if (St <> nil) and (St.Sub_008959B0 > 0) then
  begin
    N := St.Sub_008959B0 - 1;
    for I := 0 to N do
    begin
      C := Sub_004C4254(St.Sub_00895D5C(I).Sub_00896BAC('ClassName', ''));
      if (C <> nil) and C.InheritsFrom(TOSWBaseBehaviour) then
      begin
        O := TOSWBaseBehaviour(Sub_004C4A80(GetBehaviours, C));
        if O <> nil then
        begin
          O.Sub_004CC720;
          if St.Sub_00895D5C(I).Sub_008959B0 > 0 then O.Sub_004CC5FC(St.Sub_00895D5C(I));
        end;
      end;
    end;
  end;
  if Length(Trim(P.RunCode)) > 0 then P.Sub_00841568(Self);
end;

procedure TXGameObject.Sub_007C6368(P: TXFrameAnimationProperty);
begin
  Sub_007C7794(Ord(P.DefaultFrameAnimationMode));
  Sub_007C804C(P.DefaultFrameAnimationName, Ord(P.RandomOffsetFrameAnimation) = 2, True);
  FAnimationController.Member0064 :=
    TXAnimationsLibrary(G_008FA508.Resource.FAnimationsLibrary).Sub_00870094(P.FrameAnimationCyclesLibName);
  if FAnimationController.Member0064 = nil then
    FAnimationController.Member0064 := TXAnimationsLibrary(G_008FA508.Resource.FAnimationsLibrary).FCyclesList;
  if Length(P.DefaultFrameAnimationCycles) > 0 then
    FAnimationController.Sub_0086FB08(P.DefaultFrameAnimationCycles, Ord(P.RandomOffsetFrameAnimationCycles),
      Ord(P.RandomOffsetFrameAnimation));
end;

procedure TXGameObject.Sub_007C63F0(P: TXSelectionProperty);
{ 0x7C63F0: links the selection material to the material library interface named by the property (once) }
var
  Item: TXMaterialLibraryInterfaceItem;
begin
  if (P.Material.MaterialLibrary = nil) and (Length(P.MaterialLibraryName) > 0) and (Length(P.MaterialName) > 0) then
  begin
    // Project.Resource (+50) .FMaterialLibraryInterfaceCollection (+98)
    Item := TXMaterialLibraryInterfaceCollection(Project.Resource.FMaterialLibraryInterfaceCollection).Sub_008714F4(
      P.MaterialLibraryName);
    if Item <> nil then
    begin
      if not Item.MaterialLibraryInterfaceLoaded then
        Item.MaterialLibraryInterfaceLoaded := True;
      P.Material.MaterialLibrary := Item.FMaterialLibraryInterface.MaterialLibrary;
      P.Material.LibMaterialName := P.MaterialName;
    end;
  end;
end;

procedure TXGameObject.Sub_007C6464(P: TXCollisionMeshProperty);
var
  X: TXSpaceChild;
  B: TXSpaceAABB;
begin
  X := TXSpaceChild(TagObject);
  if TObject(X) is TXSpaceChild then
  begin
    X.SetBoundingMode(P.BoundingMode);
    X.SetBoundingData(P.BoundingData);
    X.SetBoundingSpace(P.BoundingSpace);
    B.Min := P.CustomBoundingAABBMin;
    B.Max := P.CustomBoundingAABBMax;
    X.SetBox(B);
    X.SetRadius(P.CustomBoundingSphere);
    X.SetEnabled(P.Detection);
    X.ContactMargin := P.UncollideDelta;
    X.SetCameraCollision(P.UseCameraCollision);
    X.SetBypassCull(P.UseNoSPCull);
    X.SetCustomTransform(P.UseCustTransformed);
    X.SetCustomBox(P.UseCustAABBinSP);
    if P.Detection and P.CIEnabled then
    begin
      Sub_007CFA24(True);
      with TXCollisionInertia(FCollisionInertia) do
      begin
        F8 := P.CIMovable;
        FC := P.CIMass;
        F10 := P.CIIntersectRadius;
        F14 := P.CIMaxDistKoef;
        F18 := P.CIDeltaStep;
        F1C := P.CIRotationSpeed;
        F20 := P.CIStuckAngle;
        F24 := P.CIEpsilonAngle;
        F28 := P.CIEpsilonShift;
        F2C := P.CIEpsilonMove;
        F30 := P.CIDistExtPointEpsilon;
        F34 := P.CIAvoidPointMaxAngle;
        F38 := P.CIMaxCollideCounter;
        F40 := P.CIMaxProcessObject;
      end;
    end
    else
      Sub_007CFA24(False);
  end;
  if P.Detection and P.RayCastIntersect and P.RayCastUsingTLF then
    FField0544 := Sub_007CF4F4
  else
    FField0544 := nil;
end;

procedure TXGameObject.Sub_007C65A4(P: TXBaseProperty);
var
  L4: TXPlayer;
  M: TXMainProperty;
  D: TXProperties;
begin
  if P = nil then Exit;
  D := FObjectData;
  if (P is TXMainProperty) and not D.Sub_00846764(D.MainProperty) then
  begin
    M := TXMainProperty(P);
    if D.MainProperty <> M then
    begin
      D.MainProperty.BaseName := M.BaseName;
      D.MainProperty.Priority := M.Priority;
      D.MainProperty.PlayableObject := M.PlayableObject;
      D.MainProperty.TargetObject := M.TargetObject;
      D.MainProperty.CustomName := M.CustomName;
      L4 := Player(Self).FPlayers.Sub_0078F90C(M.PlayerName);
      if L4 = nil then Exit;
      D.MainProperty.RaceName := M.RaceName;
      D.MainProperty.PlayerID := M.PlayerID;
      D.MainProperty.PlayerName := M.PlayerName;
      Sub_007C7300(L4);
    end
    else if FOwnerPlayer <> nil then
    begin
      D.MainProperty.CustomName := D.MainProperty.BaseName + IntToStr(Player(Self).Sub_0078E2B0) + '.' +
        IntToStr(G_008FA508.GetSpacePartition.FAddedCount);
      D.MainProperty.PlayerID := Player(Self).Sub_0078E2B0;
      D.MainProperty.PlayerName := Player(Self).FName;
    end;
  end
  else if (P is TXDebugProperty) and D.Sub_00846754(D.DebugProperty) then
  begin
    D.DebugProperty.AssignDynamic(P);
    SetShowAxes(TXDebugProperty(P).DebugShowAxes);
  end
  else if (P is TXStringProperty) and D.Sub_00846754(D.StringProperty) then
    D.StringProperty.AssignDynamic(P)
  else if (P is TXCollisionMaskProperty) and D.Sub_00846754(D.CollisionMaskProperty) then
  begin
    D.CollisionMaskProperty.AssignDynamic(P);
    Sub_007C5D70(TXCollisionMaskProperty(P));
  end
  else if (P is TXActorProperty) and D.Sub_00846754(D.ActorProperty) then
  begin
    D.ActorProperty.AssignDynamic(P);
    Sub_007C5368(TXActorProperty(P));
  end
  else if (P is TXMaterialProperty) and D.Sub_00846754(D.MaterialProperty) then
  begin
    D.MaterialProperty.AssignDynamic(P);
    Sub_007C5444(TXMaterialProperty(P));
  end
  else if (P is TXStateMachineProperty) and D.Sub_00846754(D.StateMachineProperty) then
  begin
    D.StateMachineProperty.AssignDynamic(P);
    D.StateMachineProperty.StateMachine.FField0842 := Self;
    if FActive and (FOwnerPlayer <> nil) and (FField0651 <> nil) then
      Player(Self).Sub_0078EC24(Self);
  end
  else if (P is TXMoveProperty) and D.Sub_00846754(D.MoveProperty) then
  begin
    D.MoveProperty.AssignDynamic(P);
    Sub_007C5E44(TXMoveProperty(P));
  end
  else if (P is TXRotateProperty) and D.Sub_00846754(D.RotateProperty) then
  begin
    D.RotateProperty.AssignDynamic(P);
    Sub_007C5EC8(TXRotateProperty(P));
  end
  else if (P is TXSoundProperty) and D.Sub_00846754(D.SoundProperty) then
  begin
    D.SoundProperty.AssignDynamic(P);
    Sub_007C5F54(TXSoundProperty(P));
  end
  else if (P is TXPFXProperty) and D.Sub_00846754(D.PFXProperty) then
  begin
    D.PFXProperty.AssignDynamic(P);
    Sub_007C5FE8(TXPFXProperty(P));
  end
  else if (P is TXFrameAnimationProperty) and D.Sub_00846754(D.FrameAnimationProperty) then
  begin
    D.FrameAnimationProperty.AssignDynamic(P);
    Sub_007C6368(TXFrameAnimationProperty(P));
  end
  else if (P is TXScaleProperty) and D.Sub_00846754(D.ScaleProperty) then
  begin
    D.ScaleProperty.AssignDynamic(P);
    Sub_007C5594(TXScaleProperty(P));
  end
  else if (P is TXDirectionUpProperty) and D.Sub_00846754(D.DirectionUpProperty) then
  begin
    D.DirectionUpProperty.AssignDynamic(P);
    Sub_007C5640(TXDirectionUpProperty(P));
  end
  else if (P is TXDispersitionProperty) and D.Sub_00846754(D.DispersitionProperty) then
  begin
    D.DispersitionProperty.AssignDynamic(P);
    Sub_007C57C4(TXDispersitionProperty(P));
  end
  else if (P is TXOffsetProperty) and D.Sub_00846754(D.OffsetProperty) then
  begin
    D.OffsetProperty.AssignDynamic(P);
    if D.OffsetProperty.AutoOffset then
    begin
      if FActive then
        case D.OffsetProperty.OffsetCollideOption of
          0: FField0337 := G_008FA508.GetTerrain.Sub_00811F38;
          1: FField0337 := G_008FA508.GetTerrain.Sub_00811F68;
          2: FField0337 := G_008FA508.GetTerrain.Sub_008120E8;
          3: FField0337 := nil;
        end
      else
      begin
        FField0337 := nil;
        Position.FCoords[0] := Position.FCoords[0] + D.OffsetProperty.Offset[0];
        Position.FCoords[1] := Position.FCoords[1] + D.OffsetProperty.Offset[1];
        Position.FCoords[2] := Position.FCoords[2] + D.OffsetProperty.Offset[2];
        if not Sub_004A3858(D.OffsetProperty.Offset, NullVector) then
        begin
          Sub_007CFD08.Sub_004C9E38(False);
          Sub_004C9DF0(False);
        end;
      end;
    end
    else
      FField0337 := nil;
  end
  else if (P is TXAutoChildrenProperty) and D.Sub_00846754(D.AutoChildrenProperty) then
  begin
    D.AutoChildrenProperty.AssignDynamic(P);
    Sub_007C5958(TXAutoChildrenProperty(P));
  end
  else if (P is TXSelectionProperty) and D.Sub_00846754(D.SelectionProperty) then
  begin
    D.SelectionProperty.AssignDynamic(P);
    Sub_007C63F0(TXSelectionProperty(P));
  end
  else if (P is TXDecalProperty) and D.Sub_00846754(D.DecalProperty) then
  begin
    D.DecalProperty.AssignDynamic(P);
    Sub_007C5C68(TXDecalProperty(P));
  end
  else if (P is TXCmdsProperty) and D.Sub_00846754(D.CmdsProperty) then
    D.CmdsProperty.AssignDynamic(P)
  else if (P is TXCollisionMeshProperty) and D.Sub_00846754(D.CollisionMeshProperty) then
  begin
    D.CollisionMeshProperty.AssignDynamic(P);
    Sub_007C6464(TXCollisionMeshProperty(P));
  end;
end;

procedure TXGameObject.Sub_007C6E28(AProperties: TXProperties; const APosition: TAffineVector;
  A1, A2, A3, A4, A5, A6, A7: TXBaseProperty);
begin
  if FOwnerPlayer <> nil then
  begin
    FField0418 := G_008FA508.FNewTime;
    if Parent is TXGameObject then
      FActive := False
    else
    begin
      FActive := True;
      if TagObject is TXSpaceChild then
        TXSpaceChild(TagObject).OnDestroy := Sub_007CEF24;
      Sub_004C9E38(True);
    end;
    Position.Sub_00890C7C(APosition);
    if AProperties <> FObjectData then Sub_007C7170(AProperties);
    if A1 = nil then A1 := FObjectData.ActorProperty;
    Sub_007C65A4(A1);
    if A2 = nil then A2 := FObjectData.MaterialProperty;
    Sub_007C65A4(A2);
    if A3 = nil then A3 := FObjectData.ScaleProperty;
    Sub_007C65A4(A3);
    if A4 = nil then A4 := FObjectData.DirectionUpProperty;
    Sub_007C65A4(A4);
    if A5 = nil then A5 := FObjectData.DispersitionProperty;
    Sub_007C65A4(A5);
    if A6 = nil then A6 := FObjectData.AutoChildrenProperty;
    Sub_007C65A4(A6);
    if A7 = nil then A7 := FObjectData.DecalProperty;
    Sub_007C65A4(A7);
    if FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then
    begin
      Sub_007C7794(Ord(FObjectData.FrameAnimationProperty.DefaultFrameAnimationMode));
      Sub_007C804C(FObjectData.FrameAnimationProperty.DefaultFrameAnimationName,
        Ord(FObjectData.FrameAnimationProperty.RandomOffsetFrameAnimation) = 2, True);
      FAnimationController.Member0064 := TXAnimationsLibrary(G_008FA508.Resource.FAnimationsLibrary).Sub_00870094(
        FObjectData.FrameAnimationProperty.FrameAnimationCyclesLibName);
      if FAnimationController.Member0064 = nil then
        FAnimationController.Member0064 := TXAnimationsLibrary(G_008FA508.Resource.FAnimationsLibrary).FCyclesList;
      if Length(FObjectData.FrameAnimationProperty.DefaultFrameAnimationCycles) > 0 then
        FAnimationController.Sub_0086FB08(FObjectData.FrameAnimationProperty.DefaultFrameAnimationCycles,
          Ord(FObjectData.FrameAnimationProperty.RandomOffsetFrameAnimationCycles),
          Ord(FObjectData.FrameAnimationProperty.RandomOffsetFrameAnimation));
    end;
    if FAnimationController.Member0064 = nil then
      FAnimationController.Member0064 := TXAnimationsLibrary(G_008FA508.Resource.FAnimationsLibrary).FCyclesList;
    if Sub_007C3328 then
    begin
      if Sub_007C32EC <> nil then Sub_007C32EC.Sub_00863A64;
      if (Player(Self).Sub_0078E2EC = 1) and (Length(FObjectData.StateMachineProperty.DesignInitStateName) > 0) then
        Sub_007CA310(FObjectData.StateMachineProperty.DesignInitStateName)
      else if Length(FObjectData.StateMachineProperty.InitStateName) > 0 then
        Sub_007CA310(FObjectData.StateMachineProperty.InitStateName);
    end;
    if FActive then TXSpaceChild(TagObject).Invalidate(True);
    FField0226 := True;
    if FActive then Sub_004CB948(Position);
    Sub_007CED34;
    FActor.FField0959 := -1;
    FActor.FStartFrame := -1;
    FActor.FEndFrame := -1;
    FActor.FLastFrame := -1;
  end;
end;

procedure TXGameObject.Sub_007C7170(AProperties: TXProperties);
begin
  if FOwnerPlayer <> nil then Sub_007C7180(AProperties);
end;

procedure TXGameObject.Sub_007C7180(AProperties: TXProperties);
begin
  if AProperties <> nil then
  begin
    if FObjectData = nil then
      FObjectData := TXProperties.Create(AProperties)
    else
      FObjectData.SetOwner(AProperties);
    Sub_007C65A4(FObjectData.MainProperty);
    Sub_007C65A4(FObjectData.DebugProperty);
    Sub_007C65A4(FObjectData.DesignProperty);
    Sub_007C65A4(FObjectData.StringProperty);
    Sub_007C65A4(nil);
    Sub_007C65A4(nil);
    Sub_007C65A4(FObjectData.StateMachineProperty);
    Sub_007C65A4(FObjectData.MoveProperty);
    Sub_007C65A4(FObjectData.RotateProperty);
    Sub_007C65A4(FObjectData.CollisionMaskProperty);
    Sub_007C65A4(FObjectData.SoundProperty);
    Sub_007C65A4(FObjectData.PFXProperty);
    Sub_007C65A4(FObjectData.FrameAnimationProperty);
    Sub_007C65A4(nil);
    Sub_007C65A4(nil);
    Sub_007C65A4(nil);
    Sub_007C65A4(FObjectData.OffsetProperty);
    Sub_007C65A4(nil);
    Sub_007C65A4(FObjectData.SelectionProperty);
    Sub_007C65A4(nil);
    Sub_007C65A4(FObjectData.CmdsProperty);
    Sub_007C65A4(FObjectData.CollisionMeshProperty);
    Exit;
  end;
  FObjectData.Free;
  FObjectData := nil;
end;

procedure TXGameObject.Sub_007C7300(APlayer: TObject);
begin
  if APlayer = FOwnerPlayer then Exit;
  if FOwnerPlayer <> nil then Player(Self).Sub_0078ED30(Self);
  FOwnerPlayer := APlayer;
  FField0165 := -1;
  FField0166 := -1;
  if (APlayer = nil) or (FObjectData = nil) then Exit;
  if not FObjectData.Sub_00846764(FObjectData.MainProperty) then
  begin
    FObjectData.MainProperty.PlayerName := TXPlayer(APlayer).FName;
    FObjectData.MainProperty.PlayerID := TXPlayer(APlayer).Sub_0078E2B0;
  end;
  if FActive then
  begin
    TXPlayer(APlayer).Sub_0078ED30(Self);
    TXPlayer(APlayer).Sub_0078EC30(Self);
  end;
end;

function TXGameObject.Sub_007C73A8: AnsiString;
begin
  if FGroup <> nil then
    Result := TXGroup(FGroup).Name
  else
    Result := '';
end;

function TXGameObject.Sub_007C73D0: TObject;
begin
  if FObjectData.Sub_00846754(FObjectData.CmdsProperty) then
    Result := FObjectData.CmdsProperty.Cmds
  else
    Result := nil;
end;

function TXGameObject.Sub_007C73FC: TObject;
begin
  Result := G_008FA508.GetRaces.Sub_00572DF0(Sub_007C7DF4);
end;

function TXGameObject.Sub_007C7458: AnsiString;
begin
  Result := FActor.Sub_00568BDC;
end;

procedure TXGameObject.Sub_007C7470(const AName: AnsiString);
begin
  FActor.Sub_00568C20(AName);
  Sub_007C5958(FObjectData.AutoChildrenProperty);
  Sub_004CB85C;
end;

function TXGameObject.Sub_007C749C: Integer;
begin
  Result := FActor.FLOD;
end;

procedure TXGameObject.Sub_007C74AC(Index: Integer);
begin
  FActor.Sub_00568C48(Index);
  Sub_004CB85C;
end;

function TXGameObject.Sub_007C74C8: AnsiString;
begin
  Result := FActor.FMasterObject.FLibActorName;
end;

{ 0x7C74E8 / 0x7C75C8 share the tail: switch the master actor to the library item's LOD actor and carry the proxy
  state (material index, current frame, blend frame, frame delta, animation mode) over to it }
procedure TXGameObject.Sub_007C74E8_Apply(AItem: TObject);
var
  Item: TXLODActorLibItem;
begin
  Item := TXLODActorLibItem(AItem);
  if not Item.LODActorLoaded then
    Item.LODActorLoaded := True;
  FActor.Sub_00568820;
  Sub_007C76B8(Item.LODActor);
  TXLODActor(Sub_007C76A8).MaterialIndex := FActor.FMaterialIndex;
  TXLODActor(Sub_007C76A8).CurrentFrame := FActor.FCurrentFrame;
  TXLODActor(Sub_007C76A8).CurrentFrameBlend := FActor.FField0959;
  TXLODActor(Sub_007C76A8).CurrentFrameDelta := FActor.FFrameDelta;
  TXLODActor(Sub_007C76A8).AnimationMode := TActorAnimationMode(FActor.FAnimationMode);
  Sub_007CED34;
end;

procedure TXGameObject.Sub_007C74E8(const AName: AnsiString);
var
  Lib: TXLODActorLibrary;
  Item: TXLODActorLibItem;
begin
  // Project.Resource (+50) .FLODActorLibrary (+A0)
  Lib := TXLODActorLibrary(Project.Resource.FLODActorLibrary);
  if Lib = nil then Exit;
  Item := Lib.Sub_00567E5C(AName);
  if Item = nil then Exit;
  Sub_007C74E8_Apply(Item);
end;

procedure TXGameObject.Sub_007C75C8(Index: Integer);
var
  Lib: TXLODActorLibrary;
  Item: TXLODActorLibItem;
begin
  Lib := TXLODActorLibrary(Project.Resource.FLODActorLibrary);
  if Lib = nil then Exit;
  Item := Lib.Sub_00567E34(Index);
  if Item = nil then Exit;
  Sub_007C74E8_Apply(Item);
end;

function TXGameObject.Sub_007C76A8: TObject;
begin
  Result := FActor.FMasterObject;
end;

procedure TXGameObject.Sub_007C76B8(AActor: TObject);
begin
  FActor.FMasterObject := TXLODActor(AActor);
  // 0x7C76C4: tests bit 2 of the actor's object style (+3C) and includes/excludes it in Self
  if TOSWObjectStyle(2) in TXLODActor(AActor).ObjectStyle then
    Sub_004CC4E4(TOSWObjectStyle(2))
  else
    Sub_004CC4FC(TOSWObjectStyle(2));
end;

procedure TXGameObject.Sub_007C76DC(Value: Integer); begin FActor.FField0627 := Value; end;
function TXGameObject.Sub_007C76EC: Integer; begin Result := FActor.Member0012; end;
procedure TXGameObject.Sub_007C76FC(Value: Integer); begin FActor.Member0012 := Value; end;
function TXGameObject.Sub_007C770C: Integer; begin Result := FActor.Member0011; end;
procedure TXGameObject.Sub_007C771C(Value: Integer); begin FActor.Member0011 := Value; end;
function TXGameObject.Sub_007C772C: Integer; begin Result := FActor.FCurrentFrame; end;
procedure TXGameObject.Sub_007C773C(Value: Integer); begin FActor.FCurrentFrame := Value; end;
function TXGameObject.Sub_007C774C: Integer; begin Result := FActor.FField0959; end;
procedure TXGameObject.Sub_007C775C(Value: Integer); begin FActor.FField0959 := Value; end;
procedure TXGameObject.Sub_007C776C(Value: Single); begin FActor.FFrameDelta := Value; end;
function TXGameObject.Sub_007C7784: Byte; begin Result := FActor.FAnimationMode; end;

procedure TXGameObject.Sub_007C7794(Value: Byte);
var
  I: Integer;
begin
  if Value = 0 then
  begin
    FActor.Sub_00568820;
    with FActor do
      if FAnimationMode = 1 then
      begin
        FCurrentFrame := Member0011;
        Sub_00568904;
      end;
  end;
  FActor.FAnimationMode := Value;
  if not FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then Exit;
  if FActive then
  begin
    if FObjectData.FrameAnimationProperty.FrameAnimationSwitchChildren then
      for I := 1 to Count - 1 do
        TXGameObject(Children[I]).Sub_007C7794(Value);
  end
  else
    with FObjectData.FrameAnimationProperty do
    begin
      if (Ord(FrameAnimationSynchronizeOption) = 0) or (Ord(FrameAnimationSynchronizeOption) = 2) then
        FActor.FAnimationMode := TXGameObject(Parent).Sub_007C7784;
      if FrameAnimationSwitchChildren then
        for I := 1 to Count - 1 do
          TXGameObject(Children[I]).Sub_007C7794(FActor.FAnimationMode);
    end;
end;

function TXGameObject.Sub_007C7898: AnsiString;
begin
  Result := FActor.Sub_0056A5A0;
end;

procedure TXGameObject.Sub_007C78B0(const AName: AnsiString);
var
  P: TXFrameAnimationProperty;
  I: Integer;
  C: Byte;
  D, Src: TXLODProxyActor;
begin
  P := FObjectData.FrameAnimationProperty;
  if FObjectData.Sub_00846754(P) then
  begin
    if FActive then
    begin
      FActor.Sub_0056A5F4(AName);
      if P.FrameAnimationSwitchChildren then
        for I := 1 to Count - 1 do
          TXGameObject(Children[I]).Sub_007C78B0(AName);
    end
    else
    begin
      C := Ord(P.FrameAnimationSynchronizeOption);
      if (C = 0) or (C = 1) then
      begin
        FActor.Sub_0056A0B0(TXGameObject(Parent).FActor);
        if TXGameObject(Parent).FActor.FMasterObject.FLODLevel <> FActor.FMasterObject.FLODLevel then
          FActor.Sub_0056A364(TXGameObject(Parent).FActor.FMasterObject.FLODLevel);
      end
      else if C = 2 then
      begin
        D := FActor;
        Src := TXGameObject(Parent).FActor;
        D.FMinFrameBlend := Src.FMinFrameBlend;
        D.FMaxFrameBlend := Src.FMaxFrameBlend;
        D.FField0211 := Src.FField0211;
        D.FIntervalFactor := Src.FIntervalFactor;
        D.FFrameDelta := Src.FFrameDelta;
        D.FAnimationMode := Src.FAnimationMode;
        if Src.FField0959 <> -1 then D.Sub_00569EB0;
        D.Sub_00569C6C(Src.Sub_0056A5A0, True);
      end
      else if C = 3 then
        FActor.Sub_0056A5F4(AName);
    end;
    if P.FrameAnimationSwitchChildren then
      for I := 1 to Count - 1 do
        TXGameObject(Children[I]).Sub_007C78B0(FActor.Sub_0056A5A0);
  end;
end;

function TXGameObject.Sub_007C7AA0: Integer;
begin
  Result := FActor.Member0060;
end;

procedure TXGameObject.Sub_007C7AB0(Index: Integer; AForce: Boolean);
var
  P: TXFrameAnimationProperty;
  I: Integer;
  S: TXLODProxyActor;
begin
  P := FObjectData.FrameAnimationProperty;
  if not FObjectData.Sub_00846754(P) then Exit;
  if FActive then
  begin
    FActor.Sub_0056A5FC(Index);
    if P.FrameAnimationSwitchChildren then
      for I := 1 to Count - 1 do
        TXGameObject(Children[I]).Sub_007C7AB0(Index, False);
  end
  else if (Ord(P.FrameAnimationSynchronizeOption) = 0) or (Ord(P.FrameAnimationSynchronizeOption) = 1) then
  begin
    FActor.Sub_0056A0B0(TXGameObject(Parent).FActor);
    if TXGameObject(Parent).FActor.FMasterObject.FLODLevel <> FActor.FMasterObject.FLODLevel then
      FActor.Sub_0056A364(TXGameObject(Parent).FActor.FMasterObject.FLODLevel);
  end
  else if Ord(P.FrameAnimationSynchronizeOption) = 2 then
  begin
    S := TXGameObject(Parent).FActor;
    with FActor do
    begin
      FMinFrameBlend := S.FMinFrameBlend;
      FMaxFrameBlend := S.FMaxFrameBlend;
      FField0211 := S.FField0211;
      FIntervalFactor := S.FIntervalFactor;
      FFrameDelta := S.FFrameDelta;
      FAnimationMode := S.FAnimationMode;
      if S.FField0959 <> -1 then Sub_00569EB0;
      Sub_00569C6C(S.Sub_0056A5A0, True);
    end;
  end
  else if AForce or (Ord(P.FrameAnimationSynchronizeOption) = 3) then
    FActor.Sub_0056A5FC(Index);
  if P.FrameAnimationSwitchChildren then
    for I := 1 to Count - 1 do
      TXGameObject(Children[I]).Sub_007C7AB0(FActor.Member0060, False);
end;

function TXGameObject.Sub_007C7CA4: AnsiString;
begin
  Result := FActor.Sub_00568C8C;
end;

procedure TXGameObject.Sub_007C7CBC(const AName: AnsiString);
begin
  FActor.Sub_00568CB4(AName);
  Sub_007C7CF8;
end;

function TXGameObject.Sub_007C7CD4: Integer;
begin
  Result := FActor.FMaterialIndex;
end;

procedure TXGameObject.Sub_007C7CE4(Value: Integer);
begin
  FActor.FMaterialIndex := Value;
  Sub_007C7CF8;
end;

procedure TXGameObject.Sub_007C7CF8;
begin
  if Sub_007CE790 then
  begin
    Sub_007CE98C;
    Sub_007CE90C;
  end;
  if Sub_007CE7AC then
  begin
    Sub_007CEB40;
    Sub_007CE9C0;
  end;
  if not Sub_007CE7D0 then Exit;
  Sub_007CED14;
  Sub_007CEB60;
end;

function TXGameObject.Sub_007C7D48: AnsiString;
begin
  if FObjectData.Sub_00846754(FObjectData.MainProperty) then
    Result := FObjectData.MainProperty.CustomName
  else
    Result := '';
end;

procedure TXGameObject.Sub_007C7D84(const Value: AnsiString);
begin
  if FObjectData.Sub_00846764(FObjectData.MainProperty) then Exit;
  FObjectData.MainProperty.CustomName := Value;
end;

function TXGameObject.Sub_007C7DB8: AnsiString;
begin
  if FObjectData.Sub_00846754(FObjectData.MainProperty) then
    Result := FObjectData.MainProperty.BaseName
  else
    Result := '';
end;

function TXGameObject.Sub_007C7DF4: AnsiString;
begin
  if FObjectData.Sub_00846754(FObjectData.MainProperty) then
    Result := FObjectData.MainProperty.RaceName
  else
    Result := '';
end;

procedure TXGameObject.Sub_007C7E30(const AName: AnsiString);
var
  P: TXPlayer;
begin
  if FOwnerPlayer <> nil then
    P := Player(Self).FPlayers.Sub_0078F90C(AName)
  else
    P := nil;
  if P <> nil then Sub_007C7300(P);
end;

function TXGameObject.Sub_007C7E58: AnsiString;
begin
  if FOwnerPlayer <> nil then
    Result := Player(Self).FName
  else
    Result := '';
end;

function TXGameObject.Sub_007C7E80: Integer;
begin
  if FObjectData.Sub_00846754(FObjectData.MainProperty) then
    Result := FObjectData.MainProperty.Priority
  else
    Result := 0;
end;

function TXGameObject.Sub_007C7EAC: Boolean;
begin
  if FObjectData.Sub_00846754(FObjectData.MainProperty) then
    Result := FObjectData.MainProperty.PlayableObject
  else
    Result := False;
end;

procedure TXGameObject.Sub_007C7ED8(Value: Boolean);
begin
  if FObjectData.Sub_00846764(FObjectData.MainProperty) then Exit;
  if Value = FObjectData.MainProperty.PlayableObject then Exit;
  if FActive then
    TXSpaceChild(TagObject).Invalidate(True);
  FObjectData.MainProperty.PlayableObject := Value;
  if not FActive then Exit;
  TXSpaceChild(TagObject).UpdateSectors;
end;

procedure TXGameObject.Sub_007C7F3C;
var
  V: TAffineVector;
  L4: TXOffsetProperty;
begin
  if not FActive then Exit;
  if FDecal <> nil then
  begin
    V := Position.Sub_00890D28;
    FDecal.Position.Sub_00890D00(V);
  end;
  if Assigned(FField0337) and not TXTrackPoint(FField0495).F9C then Sub_007CBA68(False);
  if not FObjectData.Sub_00846754(FObjectData.OffsetProperty) then Exit;
  L4 := FObjectData.OffsetProperty;
  if not L4.AutoExt then Exit;
  if L4.AutoPlateauTerrain then Sub_007CAA80(False);
  if L4.AutoNormalizeTerrain then Sub_007CEF80(0, False);
  if L4.AutoDirectToCenter then Sub_007CF914;
end;

procedure TXGameObject.Sub_004CB948(Sender: TOSWCoordinates);
begin
  Sub_007C7FE8(Sender);
end;

procedure TXGameObject.Sub_007C7FE8(Sender: TOSWCoordinates);
begin
  if Sender = Position then
  begin
    if FField0169 then
    begin
      TXCollisionInertia(FCollisionInertia).Sub_0082BBF0;
    end;
    Sub_007C7F3C;
  end
  else if (Sender = Direction) or (Sender = Up) then
    FField0226 := True;
  inherited Sub_004CB948(Sender);
end;

procedure TXGameObject.Sub_004CB8DC;
begin
  Sub_007C8030;
end;

procedure TXGameObject.Sub_007C8030;
begin
  if FActive then Sub_007CBD3C;
  inherited Sub_004CB8DC;
end;

procedure TXGameObject.Sub_007C804C(const AName: AnsiString; ARandom, ABlend: Boolean);
begin
  if ABlend then FActor.Sub_00569EB0;
  Sub_007C78B0(AName);
  if ARandom then Sub_007CBEB4(XAnimation.Sub_0086DFD4);
end;

procedure TXGameObject.Sub_007C8090(Index: Integer; ARandom, ABlend: Boolean);
begin
  if ABlend then FActor.Sub_00569EB0;
  Sub_007C7AB0(Index, True);
  if ARandom then Sub_007CBEB4(XAnimation.Sub_0086DFD4);
end;

procedure TXGameObject.Sub_007C80D8(Value: Single);
var
  I: Integer;
begin
  if not FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then Exit;
  FActor.Sub_0056A63C(Value);
  if not FActive and (Ord(FObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption) <> 3) then
    FActor.FIntervalFactor := TXGameObject(Parent).FActor.FIntervalFactor;
  if FObjectData.FrameAnimationProperty.FrameAnimationSwitchChildren then
    for I := Count - 1 downto 1 do
      TXGameObject(Children[I]).Sub_007C80D8(Value);
end;

procedure TXGameObject.Sub_007C8170;
var
  I: Integer;
begin
  FActor.Sub_00568820;
  for I := Count - 1 downto 1 do
    TXGameObject(Children[I]).Sub_007C8170;
end;

function TXGameObject.Sub_007C81A4(Stream: TStream): Boolean;
{ 0x7C81A4: load of a saved game object (save-game format; the writer is Sub_007C965C). Reads in the native order;
  locals start at 0 like the native frame (49 zeroed dword pairs), the six state bytes start at 4. }
var
  SName, SRace, SBase, S14, Kind, R20, R24, R28, R2C, R30, StateName, ActionName, SlotName, Alt, DecalName: AnsiString;
  CRace, CBase, CName, Discard1, Discard2, S1, S2: AnsiString;
  B19, B55, B56, B61, B6D, Loop, SubMode, ShowAx, Vis, BExt: Byte;
  Discard8: Double;
  I90, I94, Anim, Frame, OldFirst, OldLast, OldFrame, I74, I40, I48, Subtype, I7C, I80, I84, TimeIdx: Integer;
  Count, I, Version, N, D: Integer;
  Rate, Time: Single;
  VDir, VPos, VScale, VUp, VDC, VF4: TAffineVector;
  A9, B1, B2, B9, BA, C1, C2, C9, CA, CB, D1, D2, D9: Byte;
  B0, B8, C0, C8, D0, D8: Single;
  LoadedDU: TObject;
  OldMaster: TXLODActor;
  Obj, Child: TXGameObject;
  Race: TXRace;
  Item: TXObjectItem;
  T, E1, E2: Extended;
  Box: TXSpaceAABB;
  CMP: TXCollisionMeshProperty;
begin
  Result := True;
  if Stream = nil then Exit;
  SName := ''; SRace := ''; SBase := ''; S14 := ''; Kind := ''; R20 := ''; R24 := ''; R28 := ''; R2C := ''; R30 := '';
  B19 := 0; B55 := 0; B56 := 0; B61 := 0; B6D := 0; Loop := 0; SubMode := 0; ShowAx := 0; Vis := 0; BExt := 0;
  Discard8 := 0; I90 := 0; I94 := 0; Anim := 0; Frame := 0; OldFirst := 0; OldLast := 0; OldFrame := 0; I74 := 0;
  I40 := 0; I48 := 0; Subtype := 0; I7C := 0; I80 := 0; I84 := 0; TimeIdx := 0; Count := 0; Version := 0; N := 0;
  Rate := 0; Time := 0;
  FillChar(VDir, SizeOf(VDir), 0); VPos := VDir; VScale := VDir; VUp := VDir; VDC := VDir; VF4 := VDir;
  B1 := 0; B9 := 0; C1 := 0; C9 := 0; CA := 0; D1 := 0; D9 := 0;
  B0 := 0; B8 := 0; C0 := 0; C8 := 0; D0 := 0; D8 := 0;
  Result := True;
  A9 := 4; B2 := 4; BA := 4; C2 := 4; CB := 4; D2 := 4;
  FField0165 := -1;
  FField0166 := -1;
  SName := Sub_00846A44(Stream);
  SRace := Sub_00846A44(Stream);
  SBase := Sub_00846A44(Stream);
  S14 := Sub_00846A44(Stream);
  Stream.Read(B19, 1);
  if Sub_007C32EC <> nil then
    Sub_007C32EC.Sub_00863780(Stream);
  if FObjectData.Sub_00846754(FObjectData.CollisionMaskProperty) then
    FCollisionData.SetMask(FObjectData.CollisionMaskProperty.Mask)
  else
    FCollisionData.SetMask(nil);
  Stream.Read(Discard8, 8);                       // saved time delta: read and dropped
  FField0418 := TOSWCadencer(FScene.FCadencer).CurrentTime;
  Kind := Sub_00846A44(Stream);
  FStateTargetObject := nil;
  FField0408 := nil;
  if SameText(Kind, PlayerObjectNames[0]) then
  begin
    R20 := Sub_00846A44(Stream);
    R24 := Sub_00846A44(Stream);
    R28 := Sub_00846A44(Stream);
    R2C := Sub_00846A44(Stream);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 0, 0, 0, R20, R2C);
  end
  else if SameText(Kind, PlayerObjectNames[1]) then
  begin
    R30 := Sub_00846A44(Stream);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 1, 0, 0, R30, '');
  end
  else if SameText(Kind, PlayerObjectNames[2]) then
  begin
    R20 := Sub_00846A44(Stream);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 2, 0, 0, R20, '');
  end
  else if SameText(Kind, PlayerObjectNames[3]) then
  begin
    Stream.Read(I90, 4);
    Stream.Read(I94, 4);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 3, I90, I94, '', '');
  end
  else if SameText(Kind, PlayerObjectNames[4]) then
  begin
    Stream.Read(I90, 4);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 4, I90, 0, '', '');
  end
  else if SameText(Kind, PlayerObjectNames[5]) then
  begin
    Stream.Read(I90, 4);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 5, I90, 0, '', '');
  end
  else if SameText(Kind, PlayerObjectNames[6]) then
  begin
    Stream.Read(I90, 4);
    if FOwnerPlayer <> nil then
      TXPlayer(FOwnerPlayer).FPlayers.Sub_00790CB4(Self, 6, I90, 0, '', '');
  end;

  Stream.Read(FStateTargetPosition, 12);
  Stream.Read(FField0801, 4);
  Stream.Read(FPicked, 1);
  FPicked := False;
  StateName := Sub_00846A44(Stream);
  Stream.Read(Anim, 4);
  Stream.Read(Frame, 4);
  Stream.Read(B55, 1);
  Stream.Read(B56, 1);
  Stream.Read(OldFirst, 4);
  Stream.Read(OldLast, 4);
  Stream.Read(B61, 1);
  Stream.Read(OldFrame, 4);
  Stream.Read(Rate, 4);
  Stream.Read(B6D, 1);
  Stream.Read(I74, 4);
  Stream.Read(Loop, 1);
  ActionName := Sub_00846A44(Stream);
  Stream.Read(I40, 4);
  SlotName := Sub_00846A44(Stream);
  Stream.Read(I48, 4);
  Stream.Read(SubMode, 1);
  Stream.Read(Subtype, 4);
  Stream.Read(I7C, 4);
  Stream.Read(I80, 4);
  Stream.Read(I84, 4);
  Alt := Sub_00846A44(Stream);
  Stream.Read(VDir, 12);
  Stream.Read(I90, 4);
  if (Project.GetSpacePartition <> nil) and (I90 <> FUniqueID) then
    Project.GetSpacePartition.MoveGameObject(Self, I90);
  Stream.Read(VPos, 12);
  Stream.Read(Time, 4);
  Stream.Read(VScale, 12);
  Stream.Read(ShowAx, 1);
  Stream.Read(TimeIdx, 4);
  Stream.Read(VUp, 12);
  Stream.Read(Vis, 1);
  Stream.Read(VDC, 12);
  Stream.Read(VF4, 12);
  FAnimationController.Sub_0086FD34(Stream);
  DecalName := Sub_00846A44(Stream);
  if (DecalName <> '') and (DecalName <> 'null') then
  begin
    if FDecal = nil then
    begin
      FDecal := Project.GetDecalManager.Sub_0080C728(Project.GetSpacePartition, DecalName);
      FDecal.Tag := PtrInt(Self);                  // owner object of the decal (TComponent +$0C)
      DecalName := TXDecal(FDecal).Name;
    end;
    TXDecal(FDecal).Sub_0080B358(Stream);
    TXDecal(FDecal).Name := DecalName;
  end;
  FCollisionData.Sub_0084DC1C(Stream);
  TXTrackPoint(FField0495).Sub_007D4DD4(Stream);
  Stream.Read(A9, 1); Stream.Read(B0, 4); Stream.Read(B1, 1); Stream.Read(B2, 1);
  Stream.Read(B8, 4); Stream.Read(B9, 1); Stream.Read(BA, 1); Stream.Read(C0, 4);
  Stream.Read(C1, 1); Stream.Read(C2, 1); Stream.Read(C8, 4); Stream.Read(CA, 1);
  Stream.Read(C9, 1); Stream.Read(CB, 1); Stream.Read(D0, 4); Stream.Read(D1, 1);
  Stream.Read(D2, 1); Stream.Read(D8, 4); Stream.Read(D9, 1);
  if not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
  begin
    Discard1 := Sub_00846A44(Stream);
    Discard2 := Sub_00846A44(Stream);
  end
  else
  begin
    S1 := Sub_00846A44(Stream);
    Sub_007CE44C(S1);
    S2 := Sub_00846A44(Stream);
    Sub_007CE4CC(S2);
  end;
  if FTagObject is TXSpaceChild then
  begin
    TXSpaceChild(FTagObject).LoadFromStream(Stream);
    CMP := FObjectData.CollisionMeshProperty;
    if FObjectData.Sub_00846754(CMP) and CMP.Detection and CMP.CIEnabled and not CMP.CIMovable and FField0169 then
    begin
      TXSpaceChild(FTagObject).SetBoundingMode(FObjectData.CollisionMeshProperty.BoundingMode);
      TXSpaceChild(FTagObject).SetBoundingData(FObjectData.CollisionMeshProperty.BoundingData);
      TXSpaceChild(FTagObject).SetBoundingSpace(FObjectData.CollisionMeshProperty.BoundingSpace);
      Box.Min := FObjectData.CollisionMeshProperty.CustomBoundingAABBMin;   // native passes the address of +$18
      Box.Max := FObjectData.CollisionMeshProperty.CustomBoundingAABBMax;
      TXSpaceChild(FTagObject).SetBox(Box);
      TXSpaceChild(FTagObject).SetRadius(FObjectData.CollisionMeshProperty.CustomBoundingSphere);
      TXSpaceChild(FTagObject).SetEnabled(FObjectData.CollisionMeshProperty.Detection);
      TXSpaceChild(FTagObject).ContactMargin := FObjectData.CollisionMeshProperty.UncollideDelta;
      TXSpaceChild(FTagObject).SetCustomBoxAndRefresh(FObjectData.CollisionMeshProperty.UseCustAABBinSP);
      TXSpaceChild(FTagObject).SetCameraCollision(FObjectData.CollisionMeshProperty.UseCameraCollision);
      TXSpaceChild(FTagObject).SetBypassCull(FObjectData.CollisionMeshProperty.UseNoSPCull);
      TXSpaceChild(FTagObject).SetCustomTransform(FObjectData.CollisionMeshProperty.UseCustTransformed);
    end;
  end;
  Stream.Read(FField0808, 4);
  Stream.Read(FField0638, 4);
  Stream.Read(FField0799, 1);
  Stream.Read(FCollidedTag, 4);
  LoadedDU := nil;
  Stream.Read(I90, 4);
  if I90 = 1 then
  begin
    LoadedDU := TXDynamicUniforms.Create;
    TXDynamicUniforms(LoadedDU).Sub_00859004(Stream);
  end;
  Stream.Read(Version, 4);
  if Version >= 1 then
  begin
    Stream.Read(FField0741, 1);
    if FField0741 then
      Sub_007C39A0;
  end;
  if Version >= 2 then
  begin
    Stream.Read(BExt, 1);
    Sub_004C9DF0(Boolean(BExt));
    Stream.Read(BExt, 1);
    Sub_004C9E38(Boolean(BExt));
  end;
  if Version >= 4 then
    Stream.Read(FField0794, 4);

  Sub_007C7D84(SName);
  Sub_007C7ED8(Boolean(B19));
  if (Alt <> '') and not SameText(Sub_007C74C8, Alt) then
  begin
    OldMaster := FActor.FMasterObject;
    Sub_007C74E8(Alt);
    if FActor.FMasterObject.FLODLevel <> OldMaster.FLODLevel then
      Sub_007CFA9C(FActor, OldMaster);
  end;
  if FActor.FMasterObject.GetActorCount - 1 < Anim then
    Anim := 0;
  Sub_007C74AC(Anim);
  if FActor.FMasterObject.Sub_005658F4(Anim).Sub_00562434 - 1 < Frame then
    Frame := 0;
  Sub_007C76DC(Frame);
  Sub_007C776C(Rate);
  Sub_007C7794(Loop);
  FActor.FField0959 := -1;
  FActor.FLastFrame := -1;
  if FActive and (Sub_007C32EC <> nil) then
  begin
    I94 := FObjectData.StateMachineProperty.InLoadStateIndex;
    if I94 >= 0 then
    begin
      I90 := Sub_007C32EC.FField0198;
      Sub_007CA374(I94);
      Sub_007C32EC.Sub_00863AF4(I90);
    end;
  end;

  Stream.Read(Count, 4);
  for I := 0 to Count - 1 do
  begin
    CRace := Sub_00846A44(Stream);
    CBase := Sub_00846A44(Stream);
    CName := Sub_00846A44(Stream);
    if not FField0741 then
      Obj := Sub_007CCC28(CRace, CBase, False)
    else
      Obj := nil;
    if Obj <> nil then
      Result := Obj.Sub_007C81A4(Stream)
    else
    begin
      Race := Project.GetRaces.Sub_00572DF0(CRace);
      if Race <> nil then
      begin
        Item := Race.Sub_00572B04(CBase);
        if Item <> nil then
        begin
          Obj := TXGameObject(Sub_004C9EE4(TXGameObject));
          Obj.Sub_007C76B8(Item.GetLODActor);
          Obj.Sub_007C7300(FOwnerPlayer);
          Obj.Sub_007C6E28(Item.GetProperties, NullVector, nil, nil, nil, nil, nil, nil, nil);
          Result := Obj.Sub_007C81A4(Stream);
        end;
      end;
      if Obj = nil then
        Result := False;
      if not Result then
        Break;
    end;
  end;

  if (Version >= 2) and FObjectData.Sub_00846754(FObjectData.PFXProperty) then
  begin
    if FObjectData.PFXProperty.BehavioursStored then
    begin
      Stream.Read(I90, 4);
      if I90 > 0 then Sub_004C9BD8(Stream);
    end;
    if FObjectData.PFXProperty.EffectsStored then
    begin
      Stream.Read(I90, 4);
      if I90 > 0 then Sub_004C9C90(Stream);
    end;
  end;
  if Time > 0 then
    TXPlayer(FOwnerPlayer).Sub_0078F698(Self, TimeIdx - 1, Time);
  Sub_007C804C(ActionName, Sub_007CBE88 = 2, False);
  if FActor.FMasterObject.GetActorCount - 1 < Anim then
  begin
    Anim := 0;
    Sub_007C74AC(Anim);
  end;
  if FActor.FMasterObject.Sub_005658F4(Anim).Sub_00562434 - 1 < Frame then
    Frame := 0;
  Sub_007C76DC(Frame);
  if OldLast > OldFirst then
  begin
    // x87: fild (Last-First); fild (OldFrame-OldFirst); fild (OldLast-OldFirst); fdivp; fmulp -> Extended
    N := Sub_007C770C - Sub_007C76EC;
    D := OldFrame - OldFirst;
    E1 := N;
    E2 := D;
    T := OldLast - OldFirst;
    T := E1 * (E2 / T);
    Sub_007C773C(Sub_004A698C(Sub_007C76EC + T));
  end
  else
    Sub_007C773C(OldFrame);
  if FActive and (Sub_007C770C - Sub_007C76EC > 0) and (FActor.FAnimationMode = 0) then
    for I := 0 to Sub_004C9D90 - 1 do
      if Sub_004C9D70(I) is TXGameObject then
      begin
        Child := TXGameObject(Sub_004C9D70(I));
        if Child.FObjectData.MainProperty.StaticObject and
           Child.FObjectData.Sub_00846754(Child.FObjectData.FrameAnimationProperty) and
           (Ord(Child.FObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption) = 2) and
           (Child.Sub_007C770C - Child.Sub_007C76EC > 0) then
        begin
          E1 := Child.Sub_007C770C - Child.Sub_007C76EC;
          E2 := Sub_007C772C - Sub_007C76EC;
          T := Sub_007C770C - Sub_007C76EC;
          Child.Sub_007C773C(Sub_004A698C(E1 * (E2 / T)) + Child.Sub_007C76EC);
        end;
      end;
  if FActor.Sub_00568C70 <> nil then
  begin
    I90 := FActor.Sub_00568C70.Materials.Sub_004F0DB4(SlotName);
    if (I90 >= 0) and (FActor.Sub_00568C70.Materials.Count > I90) then
      Sub_007C7CE4(I90);
  end;
  SetShowAxes(Boolean(ShowAx));
  SetVisible(Boolean(Vis));
  FDirection.Sub_00890C7C(VDir);
  FUp.Sub_00890C7C(VUp);
  FPosition.Sub_00890C7C(VPos);
  FScaling.Sub_00890C7C(VScale);
  FField0432[0] := VF4[0];
  FField0432[1] := VF4[1];
  FField0432[2] := VF4[2];
  FField0433[0] := VDC[0];
  FField0433[1] := VDC[1];
  FField0433[2] := VDC[2];
  if SubMode > 0 then
  begin
    Sub_007C3394(Subtype);
    Sub_007C3338(SubMode = 1);
  end;
  if FActive then
    Sub_007CA8D8;
  Sub_004CB948(FDirection);                       // virtual slot +$A4 (CoordinateChanged)
  Sub_004CB948(FPosition);
  Sub_007CED34;
  if (DynamicUniforms <> nil) and (LoadedDU <> nil) then
  begin
    TXDynamicUniforms(DynamicUniforms).Sub_00858ECC(TXDynamicUniforms(LoadedDU));
    LoadedDU.Free;
  end
  else if LoadedDU <> nil then
    LoadedDU.Free;
  if FActive then
    Sub_007CE88C;
  if FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) and
     not FObjectData.Sub_00846764(FObjectData.CollisionMeshProperty) then
  begin
    Sub_007D02A8(A9); Sub_007D02D0(B0); Sub_007D02FC(Boolean(B1)); Sub_007D031C(B2);
    Sub_007D0344(B8); Sub_007D0370(Boolean(B9)); Sub_007D0390(BA); Sub_007D03B8(C0);
    Sub_007D03E4(Boolean(C1)); Sub_007D0404(C2); Sub_007D042C(C8); Sub_007D0458(Boolean(CA));
    Sub_007D0478(Boolean(C9)); Sub_007D0498(CB); Sub_007D04C0(D0); Sub_007D04EC(Boolean(D1));
    Sub_007D050C(D2); Sub_007D0534(D8); Sub_007D0560(Boolean(D9));
  end;
end;

procedure TXGameObject.Sub_007C965C(Stream: TStream);
{ 0x7C965C: save of the game object (save-game format; the reader is Sub_007C81A4). All locals start at 0 like the
  native frame (21 zeroed dwords). The two bytes after FLOD/FField0627 repeat the byte written after the four names. }
var
  TimeDelta: Double;
  B, B1, Mode: Byte;
  N, K, Count, Version, I: Integer;
  X, Y, Z: Single;
  Obj: TXGameObject;
  Ref: TObject;
  A31, A39, A3A, A41, A42, A49, A4A, A52, A51, A53, A59, A5A, A61: Byte;
  F38, F40, F48, F50, F58, F60: Single;
begin
  if Stream = nil then Exit;
  TimeDelta := 0; B := 0; Mode := 0; N := 0; K := 0; Count := 0; X := 0; Y := 0; Z := 0;
  A31 := 0; A39 := 0; A3A := 0; A41 := 0; A42 := 0; A49 := 0; A4A := 0; A52 := 0; A51 := 0; A53 := 0; A59 := 0;
  A5A := 0; A61 := 0; F38 := 0; F40 := 0; F48 := 0; F50 := 0; F58 := 0; F60 := 0;

  Sub_00846A88(Stream, Sub_007C7D48);
  Sub_00846A88(Stream, Sub_007C7DB8);
  Sub_00846A88(Stream, Sub_007C7DF4);
  Sub_00846A88(Stream, Sub_007C7E58);
  B := Byte(Sub_007C7EAC);
  Stream.Write(B, 1);
  if Sub_007C32EC <> nil then
    Sub_007C32EC.Sub_00863620(Stream);
  // scene cadencer (+$68) current time (+$50) minus the last progress time
  TimeDelta := TOSWCadencer(FScene.FCadencer).CurrentTime - FField0418;
  Stream.Write(TimeDelta, 8);

  Ref := FStateTargetObject;
  if Ref is TXGameObject then
  begin
    if TXGameObject(Ref).FUniqueID > 0 then
    begin
      Sub_00846A88(Stream, PlayerObjectNames[4]);
      Stream.Write(TXGameObject(Ref).FUniqueID, 4);
    end
    else if TXGameObject(Ref).FOwnerPlayer <> nil then
    begin
      Sub_00846A88(Stream, PlayerObjectNames[3]);
      N := TXPlayer(TXGameObject(FStateTargetObject).FOwnerPlayer).Sub_0078E2B0;
      Stream.Write(N, 4);
      Ref := FStateTargetObject;
      N := TXPlayer(TXGameObject(Ref).FOwnerPlayer).Sub_0078EDF8(TXGameObject(Ref));
      Stream.Write(N, 4);
    end
    else
    begin
      Sub_00846A88(Stream, PlayerObjectNames[0]);
      Sub_00846A88(Stream, TXGameObject(FStateTargetObject).Sub_007C7E58);
      Sub_00846A88(Stream, TXGameObject(FStateTargetObject).Sub_007C7DB8);
      Sub_00846A88(Stream, TXGameObject(FStateTargetObject).Sub_007C7DF4);
      Sub_00846A88(Stream, TXGameObject(FStateTargetObject).Sub_007C7D48);
    end;
  end
  else if Ref is TXGroup then
  begin
    Sub_00846A88(Stream, PlayerObjectNames[5]);
    N := TXGroup(FStateTargetObject).Sub_007B03C0;
    Stream.Write(N, 4);
  end
  else if Ref is TXPlayer then
  begin
    Sub_00846A88(Stream, PlayerObjectNames[6]);
    N := TXPlayer(FStateTargetObject).Sub_0078E2B0;
    Stream.Write(N, 4);
  end
  else
    Sub_00846A88(Stream, '');

  Stream.Write(FStateTargetPosition, 12);
  Stream.Write(FField0801, 4);
  Stream.Write(FPicked, 1);
  Sub_00846A88(Stream, Sub_007C7458);
  Stream.Write(FActor.FLOD, 4);
  Stream.Write(FActor.FField0627, 4);
  Stream.Write(B, 1);
  Stream.Write(B, 1);
  Stream.Write(FActor.Member0012, 4);
  Stream.Write(FActor.Member0011, 4);
  B1 := Ord(FActor.FMasterObject.Reference);
  Stream.Write(B1, 1);
  Stream.Write(FActor.FCurrentFrame, 4);
  Stream.Write(FActor.FFrameDelta, 4);
  B1 := Ord(FActor.FMasterObject.FrameInterpolation);
  Stream.Write(B1, 1);
  K := FActor.FMasterObject.Interval;
  Stream.Write(K, 4);
  Stream.Write(FActor.FAnimationMode, 1);
  Sub_00846A88(Stream, Sub_007C7898);
  N := Sub_007C7AA0;
  Stream.Write(N, 4);
  if (FActor.Sub_00568C70 <> nil) and (FActor.FMaterialIndex >= 0) and
     (FActor.Sub_00568C70.Materials.Count > FActor.FMaterialIndex) then
    Sub_00846A88(Stream, Sub_007C7CA4)
  else
    Sub_00846A88(Stream, '');
  N := Sub_007C7CD4;
  Stream.Write(N, 4);

  X := 0; Y := 0; Z := 0;
  if FObjectData.StateMachineProperty <> nil then
  begin
    K := FObjectData.StateMachineProperty.Interval;
    if FObjectData.StateMachineProperty.Active then Mode := 1 else Mode := 2;
  end
  else
  begin
    K := 0;
    Mode := 0;
  end;
  Stream.Write(Mode, 1);
  Stream.Write(K, 4);
  Stream.Write(X, 4);
  Stream.Write(Y, 4);
  Stream.Write(Z, 4);
  Sub_00846A88(Stream, Sub_007C74C8);

  Stream.Write(FDirection.FCoords[0], 4);
  Stream.Write(FDirection.FCoords[1], 4);
  Stream.Write(FDirection.FCoords[2], 4);
  Stream.Write(FUniqueID, 4);
  Stream.Write(FPosition.FCoords[0], 4);
  Stream.Write(FPosition.FCoords[1], 4);
  Stream.Write(FPosition.FCoords[2], 4);
  Stream.Write(FField0743, 4);
  Stream.Write(FScaling.FCoords[0], 4);
  Stream.Write(FScaling.FCoords[1], 4);
  Stream.Write(FScaling.FCoords[2], 4);
  B := Byte(FShowAxes);
  Stream.Write(B, 1);
  Stream.Write(FField0746, 4);
  Stream.Write(FUp.FCoords[0], 4);
  Stream.Write(FUp.FCoords[1], 4);
  Stream.Write(FUp.FCoords[2], 4);
  B := Byte(FVisible);
  Stream.Write(B, 1);
  Stream.Write(FField0433, 12);
  Stream.Write(FField0432, 12);

  FAnimationController.Sub_0086FE70(Stream);
  if FDecal <> nil then
  begin
    Sub_00846A88(Stream, TXDecal(FDecal).Name);
    TXDecal(FDecal).Sub_0080B5C0(Stream);
  end
  else
    Sub_00846A88(Stream, '');
  FCollisionData.Sub_0084DE08(Stream);
  TXTrackPoint(FField0495).Sub_007D5494(Stream);

  if FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
  begin
    A31 := Sub_007D0298;
    F38 := Sub_007D02B8;
    A39 := Byte(Sub_007D02EC);
    A3A := Byte(Sub_007D030C);
    F40 := Sub_007D032C;
    A41 := Byte(Sub_007D0360);
    A42 := Byte(Sub_007D0380);
    F48 := Sub_007D03A0;
    A49 := Byte(Sub_007D03D4);
    A4A := Byte(Sub_007D03F4);
    F50 := Sub_007D0414;
    A52 := Byte(Sub_007D0448);
    A51 := Byte(Sub_007D0468);
    A53 := Byte(Sub_007D0488);
    F58 := Sub_007D04A8;
    A59 := Byte(Sub_007D04DC);
    A5A := Byte(Sub_007D04FC);
    F60 := Sub_007D051C;
    A61 := Byte(Sub_007D0550);
  end;
  Stream.Write(A31, 1); Stream.Write(F38, 4); Stream.Write(A39, 1); Stream.Write(A3A, 1);
  Stream.Write(F40, 4); Stream.Write(A41, 1); Stream.Write(A42, 1); Stream.Write(F48, 4);
  Stream.Write(A49, 1); Stream.Write(A4A, 1); Stream.Write(F50, 4); Stream.Write(A52, 1);
  Stream.Write(A51, 1); Stream.Write(A53, 1); Stream.Write(F58, 4); Stream.Write(A59, 1);
  Stream.Write(A5A, 1); Stream.Write(F60, 4); Stream.Write(A61, 1);
  if not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
  begin
    Sub_00846A88(Stream, '');
    Sub_00846A88(Stream, '');
  end
  else
  begin
    Sub_00846A88(Stream, Sub_007CE430);
    Sub_00846A88(Stream, Sub_007CE4B0);
  end;

  if FTagObject is TXSpaceChild then
    TXSpaceChild(FTagObject).SaveToStream(Stream);
  Stream.Write(FField0808, 4);
  Stream.Write(FField0638, 4);
  Stream.Write(FField0799, 1);
  Stream.Write(FCollidedTag, 4);
  if DynamicUniforms <> nil then
  begin
    N := 1;
    Stream.Write(N, 4);
    TXDynamicUniforms(DynamicUniforms).Sub_00858FB0(Stream);
  end
  else
  begin
    N := 0;
    Stream.Write(N, 4);
  end;
  Version := 4;
  Stream.Write(Version, 4);
  Stream.Write(FField0741, 1);
  B := Byte(Sub_004C9DE8);
  Stream.Write(B, 1);
  B := Byte(Sub_004C9E30);
  Stream.Write(B, 1);
  Stream.Write(FField0794, 4);

  Count := 0;
  for I := 0 to Sub_004C9D90 - 1 do
    if (Sub_004C9D70(I) is TXGameObject) and
       not TXGameObject(Sub_004C9D70(I)).FObjectData.MainProperty.StaticObject then
      Inc(Count);
  Stream.Write(Count, 4);
  if Count > 0 then
    for I := 0 to Sub_004C9D90 - 1 do
      if (Sub_004C9D70(I) is TXGameObject) and
         not TXGameObject(Sub_004C9D70(I)).FObjectData.MainProperty.StaticObject then
      begin
        Obj := TXGameObject(Sub_004C9D70(I));
        Sub_00846A88(Stream, Obj.Sub_007C7DF4);
        Sub_00846A88(Stream, Obj.Sub_007C7DB8);
        Sub_00846A88(Stream, Obj.Sub_007C7D48);
        Obj.Sub_007C965C(Stream);
      end;

  if FObjectData.Sub_00846754(FObjectData.PFXProperty) then
  begin
    if FObjectData.PFXProperty.BehavioursStored then
    begin
      if Sub_004CC40C then Count := GetBehaviours.Count else Count := 0;
      Stream.Write(Count, 4);
      if Count > 0 then Sub_004C9B7C(Stream);
    end;
    if FObjectData.PFXProperty.EffectsStored then
    begin
      if Sub_004CC458 then Count := GetEffects.Count else Count := 0;
      Stream.Write(Count, 4);
      if Count > 0 then Sub_004C9C34(Stream);
    end;
  end;
end;

procedure TXGameObject.Sub_007CA2D8;
var
  P: TXStateMachineProperty;
begin
  P := FObjectData.StateMachineProperty;
  if P = nil then Exit;
  Sub_007CA374(P.GetTagChangedStateIndex);
end;

procedure TXGameObject.Sub_007CA2FC(const AState: AnsiString);
begin
  FObjectData.StateMachineProperty.StateMachine.Sub_00863A38(AState);
end;

procedure TXGameObject.Sub_007CA310(const AState: AnsiString);
var
  R: TProgressTimes;
begin
  R := ProjectTimes;
  Sub_007CA2FC(AState);
  Sub_007C4F50(R);
end;

procedure TXGameObject.Sub_007CA360(const AState: AnsiString);
begin
  Sub_007CA2FC(AState);
  Sub_007C4BBC;
end;

procedure TXGameObject.Sub_007CA374(Index: Integer);
begin
  Sub_007CA4E4(Index);
  Sub_007C4BBC;
end;

procedure TXGameObject.Sub_007CA388(Index: Integer; Delay: Single);
var
  L0: Integer;
begin
  if FField0743 > 0.0 then
  begin
    L0 := FField0746;
    Player(Self).Sub_0078F6D0(Self);
    FObjectData.StateMachineProperty.StateMachine.Sub_00863A54(L0 - 1);
    FObjectData.StateMachineProperty.StateMachine.FField0842 := Self;
    FObjectData.StateMachineProperty.StateMachine.Sub_00863984;
  end;
  if Index < 0 then Exit;
  if NotTrue(Delay > 0.0) then  { 7CA3EE }
    Sub_007CA4F8(Index)
  else
    Player(Self).Sub_0078F698(Self, Index, Delay);
end;

procedure TXGameObject.Sub_007CA418(const AState: AnsiString; Delay: Single);
var
  Index: Integer;
begin
  if FField0743 > 0 then
  begin
    Index := FField0746;
    Player(Self).Sub_0078F6D0(Self);
    FObjectData.StateMachineProperty.StateMachine.Sub_00863A54(Index - 1);
    FObjectData.StateMachineProperty.StateMachine.FField0842 := Self;
    FObjectData.StateMachineProperty.StateMachine.Sub_00863984;
  end;
  Index := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(AState);
  if Index >= 0 then
    if NotTrue(Delay > 0) then  { 7CA493 }
      Sub_007CA4F8(Index)
    else
      Player(Self).Sub_0078F698(Self, Index, Delay);
end;

procedure TXGameObject.Sub_007CA4C0;
begin
  if NotTrue(FField0743 > 0.0) then Exit;  { 7CA4D1 }
  Player(Self).Sub_0078F6D0(Self);
end;

procedure TXGameObject.Sub_007CA4E4(Index: Integer);
begin
  FObjectData.StateMachineProperty.StateMachine.Sub_00863A54(Index);
end;

procedure TXGameObject.Sub_007CA4F8(Index: Integer);
var
  R: TProgressTimes;
begin
  R := ProjectTimes;
  Sub_007CA4E4(Index);
  Sub_007C4F50(R);
end;

procedure TXGameObject.Sub_007CA548(Value: TObject);
begin
  if Value <> FStateTargetObject then
  begin
    FField0799 := FField0799 or $11;   // + [0, 4]
    FStateTargetObject := Value;
  end;
end;

procedure TXGameObject.Sub_007CA574(const Value: TAffineVector);
begin
  if not Sub_004A3858(FStateTargetPosition, Value) then
  begin
    FField0799 := FField0799 or $12;   // + [1, 4]
    FStateTargetPosition := Value;
  end;
end;

procedure TXGameObject.Sub_007CA5C0(X, Z: Single);
begin
  { 7CA5D2, 7CA5E0 }
  if ((FStateTargetPosition[0] < X) or (FStateTargetPosition[0] > X)) or ((FStateTargetPosition[2] < Z) or
    (FStateTargetPosition[2] > Z)) then
  begin
    FField0799 := FField0799 or $12;   // + [1, 4]
    FStateTargetPosition[0] := X;
    FStateTargetPosition[2] := Z;
  end;
end;

procedure TXGameObject.Sub_007CA610(Value: Single);
begin
  if (FField0794 < Value) or (FField0794 > Value) then  { 7CA622 }
  begin
    FField0799 := FField0799 or $14;   // + [2, 4]
    FField0794 := Value;
  end;
end;

function TXGameObject.Sub_007CA648: Single;
var
  L: LongInt;
  S: Single absolute L;
begin
  L := PLongInt(@FField0794)^;
  L := L and LongInt($FFFFFF00);
  Result := S;
end;

procedure TXGameObject.Sub_007CA66C(Value: Single);
var
  L: LongInt;
begin
  if (FField0794 < Value) or (FField0794 > Value) then  { 7CA67F }
  begin
    FField0799 := FField0799 or $14;   // + [2, 4]
    L := PLongInt(@Value)^ and LongInt($FFFFFF00);
    L := L + (PLongInt(@FField0794)^ and $FF);
    FField0794 := PSingle(@L)^;
  end;
end;

function TXGameObject.Sub_007CA6C4: Byte;
begin
  Result := PLongInt(@FField0794)^ and $FF;
end;

procedure TXGameObject.Sub_007CA6D0(Value: Byte);
var
  L: LongInt;
begin
  L := (PLongInt(@FField0794)^ and LongInt($FFFFFF00)) + Value;
  if not SameOrNaN(FField0794, PSingle(@L)^) then  { 7CA6F9 }
  begin
    FField0799 := FField0799 or $14;   // + [2, 4]
    FField0794 := PSingle(@L)^;
  end;
end;

procedure TXGameObject.Sub_007CA720(Sender: TObject);
begin
end;

procedure TXGameObject.Sub_007CA724(Value: Boolean);
begin
  if FActive and FObjectData.Sub_00846754(FObjectData.OffsetProperty) then
  begin
    if not FObjectData.Sub_00846764(FObjectData.OffsetProperty) then
      FObjectData.OffsetProperty.AutoOffset := Value;
    if Value then
      case FObjectData.OffsetProperty.OffsetCollideOption of
        0: FField0337 := G_008FA508.GetTerrain.Sub_00811F38;
        1: FField0337 := G_008FA508.GetTerrain.Sub_00811F68;
        2: FField0337 := G_008FA508.GetTerrain.Sub_008120E8;
        3: FField0337 := nil;
      end
    else
      FField0337 := nil;
  end
  else
    FField0337 := nil;
end;

function TXGameObject.Sub_007CA824: Boolean;
begin
  if not Assigned(FField0337) or TXTrackPoint(FField0495).F9C then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CA844: Single;
begin
  if Sub_007CA824 then
    Result := FObjectData.OffsetProperty.Offset[1]
  else
    Result := 0;
end;

function TXGameObject.Sub_007CA870: Boolean;
begin
  Result := FActive and FObjectData.Sub_00846754(FObjectData.OffsetProperty) and
    FObjectData.OffsetProperty.AutoPlateauTerrain;
end;

function TXGameObject.Sub_007CA8AC: Single;
begin
  if Sub_007CA870 then
    Result := FObjectData.OffsetProperty.AutoPlateauTerrainRadius
  else
    Result := 0;
end;

procedure TXGameObject.Sub_007CA8D8;
var
  L: TStringList;
  D: TXMeshMaterialProperty;
  Idx, N: Integer;
begin
  L := nil;
  if FObjectData.Sub_00846754(FObjectData.MaterialProperty) then
    if Sub_007C7CD4 >= 0 then
    begin
      D := FObjectData.MaterialProperty.Sub_0083F060(Sub_007C749C);
      if (D <> nil) and D.UseSeasonMaterial then
      begin
        Idx := D.UseableSummerMaterials.IndexOf(Sub_007C7CA4);
        if Idx = -1 then Idx := D.UseableAutumnMaterials.IndexOf(Sub_007C7CA4);
        if Idx = -1 then Idx := D.UseableWinterMaterials.IndexOf(Sub_007C7CA4);
        if Idx = -1 then Idx := D.UseableSpringMaterials.IndexOf(Sub_007C7CA4);
        if Idx >= 0 then
        begin
          if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 0 then L := D.UseableSummerMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 1 then L := D.UseableAutumnMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 2 then L := D.UseableWinterMaterials
          else if G_008FA508.FMap.FSeasonSet.FSeasonIndex = 3 then L := D.UseableSpringMaterials;
          if (L <> nil) and (Idx < L.Count) then
            Sub_007C7CBC(L[Idx]);
        end;
      end;
      N := Count - 1;
      for Idx := 1 to N do
        TXGameObject(Children[Idx]).Sub_007CA8D8;
    end;
end;

procedure TXGameObject.Sub_007CAA80(ANotify: Boolean);
{ 0x7CAA80: plateaus the terrain under the object (two plateau passes, ten smoothing passes); from the disassembly }
var
  S: Single;
  I: Integer;
begin
  S := Sub_007CA8AC;
  Project.GetTerrain.Sub_0080F710(Sub_004A6A5C(FPosition.FCoords[0]), -Sub_004A6A5C(FPosition.FCoords[2]), True,
    Byte(Sub_004A6A5C(S)), False);
  Project.GetTerrain.Sub_0080F710(Sub_004A6A5C(FPosition.FCoords[0]), -Sub_004A6A5C(FPosition.FCoords[2]), True,
    Byte(Sub_004A6A5C(S)), True);
  for I := 1 to 10 do
    Project.GetTerrain.Sub_0080F848(Sub_004A6A5C(FPosition.FCoords[0]), -Sub_004A6A5C(FPosition.FCoords[2]), True,
      Byte(Sub_004A6A5C(S) * 2));
  if Sub_007CA824 then Sub_007CBA68(ANotify);
end;

function TXGameObject.Sub_007CAE88(var Best: Single; const P: TVector; var R1, R2: TVector;
  var R3: TXLODPickInfo): Boolean;
var
  PV, P2C, P3C, P4C, P88, SV: TVector;
  P1C: TAffineVector;
  P74: TXLODPickInfo;
  F: Single;

  { 0x7CAB64: the same test for the children of L, recursively }
  procedure Sub_007CAB64(L: TXGameObject);
  var
    I, N: Integer;
    C: TXGameObject;
    LV: TVector;
    T: Single;
  begin
    N := L.Count - 1;
    for I := 1 to N do
      if TXGameObject(L.Children[I]).Sub_007CCFF8 then
      begin
        C := TXGameObject(L.Children[I]);
        Sub_004A229C(PV, P);
        LV := C.Sub_004CA218;
        Sub_004A21A0(P1C, LV);
        T := Sub_004A6D94(Sub_004A3724(C.FActor.Sub_00569C0C, P1C));
        PV[1] := C.Sub_004CA480^[1] + PV[1] + T;
        if C.Sub_007CD060 and (Ord(C.FActor.FMasterObject.FReference) = 3) then
        begin
          P2C := C.FActor.FMasterObject.Sub_00553104(C.FActor.FCurrentFrame);
          P2C := Sub_004A4814(P2C, C.Sub_004CA154^);
          PV[0] := PV[0] - P2C[0];
          PV[2] := PV[2] - P2C[2];
        end
        else
          Sub_004A227C(P2C, NullVector, 0);
        if C.Sub_007CD1C0(PV, P88, @P3C, @P4C, @P74) then
        begin
          if P3C[1] + P2C[1] > Best then
          begin
            Result := True;
            Best := Sub_007CA844 + P3C[1] + P2C[1];
            R1 := P3C;
            R2 := P4C;
            R3 := P74;
          end;
          if Length(C.Sub_007CD094) > 0 then
          begin
            G00904464 := C;
            G00904468 := PtrInt(Self);
            L.Sub_007CA360(C.Sub_007CD094);
          end;
        end;
        Sub_007CAB64(C);
      end;
  end;

var
  I, N: Integer;
  V: TXGameObject;
  X: TXSpaceChild;
begin
  Result := False;
  Sub_004A229C(PV, P);
  PV[1] := 0.2 + PV[1];
  Sub_004A25C4(P, PV, P88);
  Sub_004A3418(P88);
  X := TXSpaceChild(TagObject);
  N := X.ContactCount - 1;
  for I := 0 to N do
    if TXGameObject(X.Contact(I).SceneObject).Sub_007CCFF8 then
    begin
      V := TXGameObject(X.Contact(I).SceneObject);
      Sub_004A229C(PV, P);
      SV := V.Sub_004CA218;
      Sub_004A21A0(P1C, SV);
      F := Sub_004A6D94(Sub_004A3724(V.FActor.Sub_00569C0C, P1C));
      PV[1] := V.Sub_004CA480^[1] + PV[1] + F;
      if V.Sub_007CD060 and (Ord(V.FActor.FMasterObject.FReference) = 3) then
      begin
        P2C := V.FActor.FMasterObject.Sub_00553104(V.FActor.FCurrentFrame);
        P2C := Sub_004A4814(P2C, V.Sub_004CA154^);
        PV[0] := PV[0] - P2C[0];
        PV[2] := PV[2] - P2C[2];
      end
      else
        Sub_004A227C(P2C, NullVector, 0);
      if V.Sub_007CD1C0(PV, P88, @P3C, @P4C, @P74) then
        if P3C[1] + P2C[1] > Best then
        begin
          Result := True;
          Best := Sub_007CA844 + P3C[1] + P2C[1];
          R1 := P3C;
          R2 := P4C;
          R3 := P74;
          if Length(V.Sub_007CD094) > 0 then
          begin
            G00904464 := V;
            G00904468 := PtrInt(Self);
            V.Sub_007CA360(V.Sub_007CD094);
          end;
        end;
      Sub_007CAB64(TXGameObject(X.Contact(I).SceneObject));
    end;
end;

function TXGameObject.Sub_007CB194(A, B: TVector; var O1, O2: TVector): Boolean;
label
  Done;
var
  L, K: Single;
  I: Integer;
  P, Q, R, S, T: TVector;
begin
  Result := False;
  L := Sub_007CD104;
  O2 := YHmgVector;
  if 1E-6 > L then
  begin
    O1 := B;
    Exit;
  end;
  Sub_004A227C(T, FField0433, 0);
  A := Sub_004A238C(A, Sub_004A36CC(T, L));
  A[3] := 1;
  B := Sub_004A238C(B, Sub_004A36CC(T, L));
  B[3] := 1;
  O1 := B;
  I := 0;
  while True do
  begin
    Inc(I);
    if not Sub_007CD6E8(A, B, L, P, Q, R) then Break;
    Result := True;
    if (1E-12 > Sub_004A396C(O1, P)) or (I >= 4) then
    begin
      O1 := P;
      goto Done;
    end;
    Sub_005104C0(Q, P, R);
    if Abs(Sub_004A2A08(R, YVector)) < Abs(Sub_004A2A08(O2, YVector)) then
      O2 := R;
    S := Sub_004A257C(P, B);
    K := Sub_004A29E8(S, R);
    B := Sub_004A238C(B, Sub_004A36CC(R, K));
    A := P;
    A := Sub_004A238C(A, Sub_004A36CC(R, 1E-6));
    B := Sub_004A238C(B, Sub_004A36CC(R, 1E-6));
  end;
  O1 := B;
Done:
  O1 := Sub_004A238C(O1, Sub_004A36CC(T, -L));
  O1[3] := 1;
  O2 := Sub_004A34A0(O2);
end;

procedure TXGameObject.Sub_007CB778(P: PSingle);
var
  V, D, P50, P60: TVector;
  M, M2: TMatrix;
  X: TXSpaceChild;
  C: TXGameObject;
  I, N: Integer;

  { 0x7CB48C: the same test for the children of L, recursively }
  procedure Sub_007CB48C(L: TXGameObject);
  var
    J, K: Integer;
    E: TXGameObject;
    LM: TMatrix;
  begin
    K := L.Sub_004C9D90 - 1;
    for J := 1 to K do
      if TXGameObject(L.Sub_004C9D70(J)).Sub_007CCFF8 then
      begin
        E := TXGameObject(L.Sub_004C9D70(J));
        if E.Sub_007CD060 and (Ord(E.FActor.FMasterObject.FReference) = 3) then
        begin
          LM := E.FActor.FMasterObject.Sub_005530DC(E.FActor.FCurrentFrame);
          M := LM;
          M2 := M;
          Sub_004A50B8(M2);
          if E.FActor.Sub_005694DC(M, M2, V, D, @P50, @P60) then
          begin
            if P50[1] > P^ then
              P^ := Sub_007CA844 + P50[1];
            if Length(E.Sub_007CD094) > 0 then
            begin
              G00904464 := E;
              G00904468 := PtrInt(Self);
              L.Sub_007CA360(E.Sub_007CD094);
            end;
          end;
        end
        else if E.Sub_007CD1E0(V, D, @P50, @P60) then
        begin
          if P50[1] > P^ then
            P^ := Sub_007CA844 + P50[1];
          if Length(E.Sub_007CD094) > 0 then
          begin
            G00904464 := E;
            G00904468 := PtrInt(Self);
            L.Sub_007CA360(E.Sub_007CD094);
          end;
        end;
        Sub_007CB48C(TXGameObject(L.Sub_004C9D70(J)));
      end;
  end;

begin
  Sub_004A229C(V, Sub_004CA480^);
  V[1] := 0.2 + V[1];
  Sub_004A25C4(Sub_004CA480^, V, D);
  Sub_004A3418(D);
  X := TXSpaceChild(TagObject);
  N := X.ContactCount - 1;
  for I := 0 to N do
    if TXGameObject(X.Contact(I).SceneObject).Sub_007CCFF8 then
    begin
      C := TXGameObject(X.Contact(I).SceneObject);
      if C.Sub_007CD060 and (Ord(C.FActor.FMasterObject.FReference) = 3) then
      begin
        M := C.FActor.FMasterObject.Sub_005530DC(C.FActor.FCurrentFrame);
        M2 := M;
        Sub_004A50B8(M2);
        if C.FActor.Sub_005694DC(M, M2, V, D, @P50, @P60) and (P50[1] > P^) then
        begin
          P^ := Sub_007CA844 + P50[1];
          if Length(C.Sub_007CD094) > 0 then
          begin
            G00904464 := C;
            G00904468 := PtrInt(Self);
            C.Sub_007CA360(C.Sub_007CD094);
          end;
        end;
      end
      else if C.Sub_007CD1E0(V, D, @P50, @P60) and (P50[1] > P^) then
      begin
        P^ := Sub_007CA844 + P50[1];
        if Length(C.Sub_007CD094) > 0 then
        begin
          G00904464 := C;
          G00904468 := PtrInt(Self);
          C.Sub_007CA360(C.Sub_007CD094);
        end;
      end;
      Sub_007CB48C(TXGameObject(X.Contact(I).SceneObject));
    end;
end;

procedure TXGameObject.Sub_007CBA68(ANotify: Boolean);
var
  H, L: Single;
  VA, VB, T, O2, O1, P, Q, R: TVector;
  R1, R2: Boolean;
  C: TVector;
begin
  if FField0379 then Exit;
  if Sub_007CD0D0 and (FField0370 > 0) then
  begin
    VA := FLocalMatrix^[3];
    VB := Position.FCoords;
    VB[1] := VA[1];
    R1 := Sub_007CB194(VA, VB, O1, O2);
    if R1 then
      TXTrackPoint(FField0495).Sub_007D6348(PAffineVector(@VA)^, PAffineVector(@VB)^, PAffineVector(@O1)^,
        PAffineVector(@O2)^);
    Sub_004A227C(T, FField0433, 0);
    L := Sub_007CD104;
    VA := Sub_004A238C(O1, Sub_004A36CC(T, L));
    VA[3] := 1;
    O1[1] := FField0337(O1[0], O1[1], O1[2], FObjectData.OffsetProperty.Offset[1]);
    O1[0] := 0.001 + O1[0];
    O1 := Sub_004A238C(O1, Sub_004A36CC(T, L));
    O1[3] := 1;
    R2 := Sub_007CD6E8(VA, O1, L, P, Q, R);
    if R2 then
      O1 := P
    else
      O1 := VA;
    if not R1 and not R2 then
      Position.FCoords[1] := FField0337(Position.FCoords[0], Position.FCoords[1], Position.FCoords[2],
        FObjectData.OffsetProperty.Offset[1])
    else
    begin
      O1 := Sub_004A238C(O1, Sub_004A36CC(T, -L));
      O1[3] := 1;
      Position.FCoords := O1;
    end;
    if ANotify then Sub_004CB8DC;
  end
  else
  begin
    C := Position.FCoords;
    H := FField0337(C[0], C[1], C[2], FObjectData.OffsetProperty.Offset[1]);
    if FField0378 > 0 then
      Sub_007CB778(@H);
    if (H < Position.FCoords[1]) or (H > Position.FCoords[1]) then  { 7CBD05 }
    begin
      Position.FCoords[1] := H;
      if ANotify then Sub_004CB8DC;
    end;
  end;
  FField0379 := True;
end;

procedure TXGameObject.Sub_007CBD3C;
var
  P: TPoint;
  V1: TAffineVector;
  A: Integer;
begin
  if not FActive then Exit;
  if FCollisionData = G_008FA5DC then Exit;
  if not FCollisionData.Sub_0084DF38 then Exit;
  P := TXWorld(FCollisionData.FWorld).Sub_007D9374(Position.Sub_00890D28);
  if FCollisionData.Sub_0084A958(P.X, P.Y) then
  begin
    if tmoRotate in FCollisionData.FTransformMaskOptions then
    begin
      V1 := Sub_007CC45C;
      A := Sub_004A6A5C(Sub_004A6520(Sub_004A67B8(Sub_004A3528(V1, XVector))));
      if Sub_004A2A60(V1, XVector)[1] < 0 then
        A := 360 - A;
      FCollisionData.FRotate := A;
    end;
    FCollisionData.Sub_0084A548(P.X, P.Y);
  end
  else
    Sub_007CA720(Self);
end;

function TXGameObject.Sub_007CBE5C: TObject;
begin
  if FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then
    Result := FAnimationController.Member0064
  else
    Result := nil;
end;

function TXGameObject.Sub_007CBE88: Byte;
begin
  if FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then
    Result := Ord(FObjectData.FrameAnimationProperty.RandomOffsetFrameAnimation)
  else
    Result := 0;
end;

procedure TXGameObject.Sub_007CBEB4(Value: Single);
var
  P: TXLODProxyActor;
  Q: TXFrameAnimationProperty;
  I: Integer;
  B: Byte;
begin
  if FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then
    if FActive then
    begin
      FActor.Sub_0056A038(Value);
      if FObjectData.FrameAnimationProperty.FrameAnimationSwitchChildren then
        for I := 1 to Count - 1 do
          TXGameObject(Children[I]).Sub_007CBEB4(Value);
    end
    else
    begin
      Q := FObjectData.FrameAnimationProperty;
      B := Ord(Q.FrameAnimationSynchronizeOption);
      if (B = 0) or (B = 1) then
      begin
        P := FActor;
        with TXGameObject(Parent).FActor do
        begin
          P.FCurrentFrame := FCurrentFrame;
          P.FFrameDelta := FFrameDelta;
          P.FLastFrame := FLastFrame;
        end;
      end
      else if B = 2 then
      begin
        FActor.Sub_0056A038(Value);
        FActor.FFrameDelta := TXGameObject(Parent).FActor.FFrameDelta;
      end;
      if Q.FrameAnimationSwitchChildren then
        for I := 1 to Count - 1 do
          TXGameObject(Children[I]).Sub_007CBEB4(Value);
    end;
end;

procedure TXGameObject.Sub_007CBFE4;
var
  K: Byte;
  A, B: TXLODProxyActor;
begin
  if FObjectData.Sub_00846754(FObjectData.FrameAnimationProperty) then
  begin
    K := Ord(FObjectData.FrameAnimationProperty.FrameAnimationSynchronizeOption);
    if (K = 0) or (K = 1) then
      FActor.Sub_0056A0B0(TXGameObject(Parent).FActor)
    else if K = 2 then
    begin
      A := FActor;
      B := TXGameObject(Parent).FActor;
      A.Sub_00890850(B.FProgressTimes);
      if not SameText(B.Sub_0056A5A0, A.Sub_0056A5A0) then
      begin
        A.FMinFrameBlend := B.FMinFrameBlend;
        A.FMaxFrameBlend := B.FMaxFrameBlend;
        A.FField0211 := B.FField0211;
        if B.FField0959 <> -1 then A.Sub_00569EB0;
        A.Sub_00569C6C(B.Sub_0056A5A0, True);
      end;
      A.FIntervalFactor := B.FIntervalFactor;
    end
    else
    begin
      if FActor.FAnimationMode <> 0 then
        FActor.Sub_00890850(TOSWCadencer(FScene.Cadencer).Sub_0050B6D4);
    end;
  end;
end;

procedure TXGameObject.Sub_007CC138(const Value: TAffineVector);
begin
  FField0432 := Value;
  FField0226 := True;
end;

function TXGameObject.Sub_007CC15C: TAffineVector;
var
  Delta: TAffineVector;
begin
  Result := Sub_007CC45C;
  if FGroup <> nil then
  begin
    Delta := Sub_004A2504(Position.Sub_00890D28, TXGroup(FGroup).FTargetPosition);
    if not Sub_0050FD4C(Delta, NullVector) then
      Result := Sub_004A3308(Delta);
  end;
end;

function TXGameObject.Sub_007CC1B8: TAffineVector;
var
  C: TXTrackPoint;
  K: Integer;
begin
  C := TXTrackPoint(FField0495);
  if C.Sub_007D1E20 > 1 then
  begin
    if C.Sub_007D1824 then
      Result := Sub_007CC45C
    else
    begin
      K := C.FE8;
      { PORT: a unit that has a new way and has not begun it (both numbers 0) has no point before its first one. The
        original reads the point -1 (0x7CC216): the memory before its list always holds a pointer that can be read, so it
        gets a direction without a meaning and goes on. Here the header of a heap block lies there: an access violation
        in the middle of an order, and the order of the whole squad is lost without a word. Such a unit now has the
        direction in which it looks, like one without a way }
      if (K >= C.F44) and (K < 1) then
        Exit(Sub_007CC45C);
      if K >= C.F44 then
        Result := Sub_004A2504(C.Sub_007D5A2C(K).FPosition, C.Sub_007D5A2C(C.FE8 - 1).FPosition)
      else if K < C.F44 then
        Result := Sub_004A2504(C.Sub_007D5A2C(C.F44).FPosition, C.Sub_007D5A2C(C.F44 - 1).FPosition)
      else
        Result := Sub_004A2504(C.Sub_007D5A2C(C.Sub_007D1E20 - 1).FPosition, Position.Sub_00890C98);
      Result[1] := 0;
      if 0.1 > Sub_004A31FC(Result) then
        Result := Sub_007CC45C
      else
        Sub_004A328C(Result);
    end;
  end
  else
    Result := Sub_007CC45C;
end;

function TXGameObject.Sub_007CC340: TAffineVector;
var
  M: TMatrix;
begin
  if FField0226 then
  begin
    Sub_004A229C(M[0], Sub_004A2A94(Up.FCoords, Direction.FCoords));
    Sub_004A229C(M[1], Up.FCoords);
    Sub_004A229C(M[2], Direction.FCoords);
    Sub_004A225C(M[3], 0, 0, 0, 0);
    M[0][3] := 0;
    M[1][3] := 0;
    M[2][3] := 0;
    M[3][3] := 0;
    Sub_004A3418(M[0]);
    Sub_004A3418(M[1]);
    Sub_004A3418(M[2]);
    FField0146 := Sub_004A4910(FField0432, M);
    FField0148 := Sub_004A4910(FField0433, M);
    FField0226 := False;
  end;
  Result := FField0148;
end;

function TXGameObject.Sub_007CC45C: TAffineVector;
var
  M: TMatrix;
begin
  if FField0226 then
  begin
    Sub_004A229C(M[0], Sub_004A2A94(Up.FCoords, Direction.FCoords));
    Sub_004A229C(M[1], Up.FCoords);
    Sub_004A229C(M[2], Direction.FCoords);
    Sub_004A225C(M[3], 0, 0, 0, 0);
    M[0][3] := 0;
    M[1][3] := 0;
    M[2][3] := 0;
    M[3][3] := 0;
    Sub_004A3418(M[0]);
    Sub_004A3418(M[1]);
    Sub_004A3418(M[2]);
    FField0146 := Sub_004A4910(FField0432, M);
    FField0148 := Sub_004A4910(FField0433, M);
    FField0226 := False;
  end;
  Result := FField0146;
end;

procedure TXGameObject.Sub_007CC578(var V: TAffineVector);
var
  M: TMatrix;
  W: TVector;
begin
  W := Sub_004A2A94(Sub_004CA3B8, Sub_004CA360);
  Sub_004A229C(M[0], W);
  W := Sub_004CA3B8;
  Sub_004A229C(M[1], W);
  W := Sub_004CA360;
  Sub_004A229C(M[2], W);
  Sub_004A225C(M[3], 0, 0, 0, 0);
  M[0][3] := 0;
  M[1][3] := 0;
  M[2][3] := 0;
  M[3][3] := 0;
  Sub_004A3418(M[0]);
  Sub_004A3418(M[1]);
  Sub_004A3418(M[2]);
  V := Sub_004A4910(V, M);
end;

function TXGameObject.Sub_007CC638(AObject: TXGameObject): Byte;
var
  D, A, E: TAffineVector;
begin
  Result := 0;
  if AObject <> nil then
  begin
    A := Sub_007CC45C;
    D := Sub_004A2504(AObject.Position.Sub_00890D28, Position.Sub_00890D28);
    A[1] := 0;
    D[1] := 0;
    E := Sub_004A2A60(A, D);
    if E[1] > 0 then Result := 2 else Result := 1;
  end;
end;

function TXGameObject.Sub_007CC6B8(AObject: TXGameObject): Single;
var
  A, B: TAffineVector;
begin
  Result := 0;
  if AObject <> nil then
  begin
    A := Sub_007CC45C;
    B := AObject.Sub_007CC45C;
    Result := Sub_004A6520(Sub_004A67B8(Sub_004A3528(A, B)));
  end;
end;

function TXGameObject.Sub_007CC714(AObject: TXGameObject): Byte;
var
  Dot, Side: Single;
  P, T, Delta, Dir: TAffineVector;
begin
  P := Position.Sub_00890D28;
  T := AObject.Position.Sub_00890D28;
  P[1] := 0;
  T[1] := 0;
  if Sub_0050FD4C(P, T) then   { equal within 1e-5 }
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A29D0(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if NotTrue(Cos(Sub_004A64E4(45)) >= Dot) then Result := 0  { 7CC7C6 }
    else if Cos(Sub_004A64E4(135)) > Dot then Result := 2
    else if Side < 0 then Result := 1
    else Result := 3;
  end;
end;

function TXGameObject.Sub_007CC808(AObject: TXGameObject; Fov: Single): Byte;
var
  Dot, Side: Single;
  P, T, Delta, Dir: TAffineVector;
begin
  if Fov > 90 then Fov := 90;
  P := Position.Sub_00890D28;
  T := AObject.Position.Sub_00890D28;
  P[1] := 0;
  T[1] := 0;
  if Sub_0050FD4C(P, T) then   { equal within 1e-5 }
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A29D0(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if NotTrue(Cos(Sub_004A64B8(Fov * 0.5)) >= Dot) then Result := 0  { 7CC8CA, 7CC9EE }
    else if Cos(Sub_004A64B8(180 - Fov * 0.5)) > Dot then Result := 2
    else if Side < 0 then Result := 1
    else Result := 3;
  end;
end;

function TXGameObject.Sub_007CC928(X, Y, Z, Fov: Single): Byte;
var
  Dot, Side: Single;
  P, T, Delta, Dir: TAffineVector;
begin
  if Fov > 90 then Fov := 90;
  P := Position.Sub_00890D28;
  T[0] := X;
  T[1] := Y;
  T[2] := Z;
  P[1] := 0;
  T[1] := 0;
  if Sub_0050FD4C(P, T) then   { equal within 1e-5 }
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A29D0(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if NotTrue(Cos(Sub_004A64B8(Fov * 0.5)) >= Dot) then Result := 0  { 7CC8CA, 7CC9EE }
    else if Cos(Sub_004A64B8(180 - Fov * 0.5)) > Dot then Result := 2
    else if Side < 0 then Result := 1
    else Result := 3;
  end;
end;

procedure TXGameObject.Sub_007CCA4C(Distance: Single);
begin
  Position.Sub_00890B44(Sub_007CC45C, Distance);
end;

procedure TXGameObject.Sub_007CCA74(Angle: Single);
begin
  Sub_004CB27C(Angle);
end;

procedure TXGameObject.Sub_007CCA84(const Pivot: TVector; Vertical, Horizontal: Single);
{ 0x7CCA84: orbit of the object around Pivot (pitch Vertical, turn Horizontal, degrees); from the disassembly }
const
  { the native constants: Extended 0.001 at 0x7CCC0C, Single bits 0x3CCCCCCD (0.025) and 0x40477641 (Pi - 0.025) }
  KMinAxis: Extended = 0.001;
  KMinBits: Cardinal = $3CCCCCCD;
  KMaxBits: Cardinal = $40477641;
var
  P: TVector;
  Delta, Dir, Axis, T, R, U: TVector;
  Radius, Angle, A: Single;
begin
  P := Pivot;
  Delta := Sub_004A257C(Sub_004CA480^, P);
  Sub_004A229C(Dir, Delta);
  Radius := Sub_004A3224(Dir);
  Sub_004A3418(Dir);
  Axis := Sub_004A2A94(Sub_004CA3B8, Dir);
  if Sub_004A3224(Axis) < KMinAxis then
    Sub_004A227C(Axis, XVector, 0)
  else
    Sub_004A3418(Axis);
  Angle := Sub_004A67B8(Sub_004A29E8(Sub_004CA3B8, Dir));
  A := Sub_004A64E4(Vertical) + Angle;
  Angle := Sub_004A6E64(A, PSingle(@KMinBits)^, PSingle(@KMaxBits)^);
  Sub_004A229C(Dir, Sub_004CA3B8);
  Sub_004A3AC4(Dir, PAffineVector(@Axis)^, -Angle);
  A := -Sub_004A64E4(Horizontal);
  U := Sub_004CA3B8;
  Sub_004A3AC4(Dir, PAffineVector(@U)^, A);
  Sub_004A35F4(Dir, Radius);
  R := Sub_004A257C(Dir, Delta);
  T := Sub_004A238C(Sub_004CA480^, R);
  if Parent <> nil then
    T := Parent.Sub_004CA4D8(T);
  FPosition.Sub_00890CD0(T);
end;

function TXGameObject.Sub_007CCC18: Integer;
begin
  Result := Count - 1;
end;

function TXGameObject.Sub_007CCC28(const ARace, ABase: AnsiString; ARecursive: Boolean): TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 1 to Count - 1 do
  begin
    if ((ARace = '') or SameText(TXGameObject(Children[I]).Sub_007C7DF4, ARace))
      and SameText(TXGameObject(Children[I]).Sub_007C7DB8, ABase) then
    begin
      Result := TXGameObject(Children[I]);
      Break;
    end;
    if ARecursive then
    begin
      Result := TXGameObject(Children[I]).Sub_007CCC28(ARace, ABase, ARecursive);
      if Result <> nil then Break;
    end;
  end;
end;

function TXGameObject.Sub_007CCD38(const AName: AnsiString; ARecursive: Boolean): TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 1 to Count - 1 do
  begin
    if SameText(TXGameObject(Children[I]).Sub_007C7D48, AName) then
    begin
      Result := TXGameObject(Children[I]);
      Break;
    end
    else if ARecursive then
    begin
      Result := TXGameObject(Children[I]).Sub_007CCD38(AName, ARecursive);
      if Result <> nil then Break;
    end;
  end;
end;

function TXGameObject.Sub_007CCE00(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < Sub_007CCC18) then
    Result := TXGameObject(Children[Index + 1])
  else
    Result := nil;
end;

function TXGameObject.Sub_007CCE28: TObject;
var
  T: TXSoundLibraryItem;
begin
  Result := nil;
  if FObjectData.Sub_00846754(FObjectData.SoundProperty) then
  begin
    T := G_008FA508.Resource.FSoundLibraryCollection.Sub_00862030(FObjectData.SoundProperty.SoundLibraryName);
    if T <> nil then Result := T.FSoundLibrary;
  end;
end;

procedure TXGameObject.Sub_007CCE70(Sender: TObject);
begin
  if Length(FField0556) > 0 then
  begin
    if FField0557 < 0 then
      FField0557 := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(FField0556);
    Sub_007CA4F8(FField0557);
  end;
  if not Assigned(FField0544) then Exit;
  FField0544(Sender);
end;

procedure TXGameObject.Sub_007CCED4(Sender: TObject);
begin
  if Length(FField0553) > 0 then
  begin
    if FField0554 < 0 then
      FField0554 := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(FField0553);
    Sub_007CA4F8(FField0554);
  end;
  if not Assigned(OnEvent1081) then Exit;
  OnEvent1081(Sender);
end;

procedure TXGameObject.Sub_007CCF38(Sender: TObject);
begin
  if Length(FField0558) > 0 then
  begin
    if FField0559 < 0 then
      FField0559 := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(FField0558);
    Sub_007CA4F8(FField0559);
  end;
  if not Assigned(OnEvent1082) then Exit;
  OnEvent1082(Sender);
end;

function TXGameObject.Sub_007CCF9C: TObject;
begin
  if (FActor <> nil) and (Sub_007C7CD4 >= 0) then
    if Sub_007C7CD4 < FActor.Sub_00568C70.Materials.Count then
    begin
      Result := FActor.Sub_00568C70.Materials.Sub_004F0BE4(Sub_007C7CD4);
      Exit;
    end;
  Result := nil;
end;

function TXGameObject.Sub_007CCFF8: Boolean;
begin
  if (not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty)) or
    not FObjectData.CollisionMeshProperty.RayCastIntersect then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CD02C: Boolean;
begin
  if (not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty)) or
    not FObjectData.CollisionMeshProperty.BVRayCastIntersect then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CD060: Boolean;
begin
  if (not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty)) or
    not FObjectData.CollisionMeshProperty.RayCastUsingTLF then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CD094: AnsiString;
begin
  if FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
    Result := FObjectData.CollisionMeshProperty.RayCastNotifyState
  else
    Result := '';
end;

function TXGameObject.Sub_007CD0D0: Boolean;
begin
  if (not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty)) or
    not FObjectData.CollisionMeshProperty.BVTestEnabled then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CD104: Single;
begin
  if FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
    Result := FObjectData.CollisionMeshProperty.BVTestShpereRadius
  else
    Result := 0;
end;

procedure TXGameObject.Sub_007CD140(Value: Boolean);
begin
  if not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then Exit;
  FObjectData.CollisionMeshProperty.BVTestEnabled := Value;
end;

procedure TXGameObject.Sub_007CD170(Value: Single);
begin
  if not FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then Exit;
  FObjectData.CollisionMeshProperty.BVTestShpereRadius := Value;
end;

function TXGameObject.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  Result := FActor.Sub_004CA8F4(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;

function TXGameObject.Sub_007CD1C0(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector;
  Triangle: Pointer): Boolean;
begin
  Result := FActor.Sub_00569340(RayStart, RayVector, IntersectPoint, IntersectNormal, Triangle);
end;

function TXGameObject.Sub_007CD1E0(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean;
begin
  Result := FActor.Sub_00569A74(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;

function TXGameObject.Sub_007CD1FC(const RayStart, RayVector: TVector; var IntersectPoint, IntersectNormal: TVector): Boolean;
var
  I: Integer;
  D, D2: Single;
  V1, V2: TVector;
begin
  D := 0;
  Result := Sub_007CD1E0(RayStart, RayVector, @IntersectPoint, @IntersectNormal);
  if Result then
    D := Sub_004A3930(RayStart, IntersectPoint);
  for I := 1 to Count - 1 do
    if Children[I].Visible and TXGameObject(Children[I]).Sub_007CD1E0(RayStart, RayVector, @V1, @V2) then
    begin
      D2 := Sub_004A3930(RayStart, V1);
      if not Result or (D2 < D) then
      begin
        Result := True;
        D := D2;
        IntersectPoint := V1;
        IntersectNormal := V2;
      end;
    end;
  if Result then
    Sub_004A3418(IntersectNormal);
end;

function TXGameObject.Sub_007CD6E8(const A, B: TVector; L: Single; var P, Q, R: TVector): Boolean;
var
  Found: Boolean;
  Dist, D1: Single;
  Dir, P50, BestP, BestQ, BestR: TVector;
  M, M2: TMatrix;
  X: TXSpaceChild;
  O: TXGameObject;
  I, N: Integer;

  { 0x7CD2E8: the same test for the children of C, recursively }
  procedure Sub_007CD2E8(C: TXGameObject);
  var
    J, K: Integer;
    E: TXGameObject;
    LM: TMatrix;
    LD: Single;
    Hit: Boolean;
  begin
    K := C.Sub_004C9D90 - 1;
    for J := 1 to K do
      if TXGameObject(C.Sub_004C9D70(J)).Sub_007CCFF8 and TXGameObject(C.Sub_004C9D70(J)).Sub_007CD02C then
      begin
        E := TXGameObject(C.Sub_004C9D70(J));
        if E.Sub_007CD060 and (Ord(E.FActor.FMasterObject.FReference) = 3) then
        begin
          LM := E.FActor.FMasterObject.Sub_005530DC(E.FActor.FCurrentFrame);
          M := LM;
          M2 := M;
          Sub_004A50B8(M2);
          Hit := E.FActor.Sub_00569740(M, M2, A, Dir, Dist, L, @Q, @R);
        end
        else
          Hit := E.FActor.Sub_00569710(A, Dir, Dist, L, @Q, @R);
        if Hit and Sub_004A77F8(A, Dir, Q, L, P, P50) then
        begin
          LD := Sub_004A396C(A, P);
          if Sub_004A396C(A, P50) < LD then
            P := P50;
          LD := 0;
          if Found then
            LD := Sub_004A396C(A, BestP);
          if not Found or (Sub_004A396C(A, P) < LD) then
          begin
            BestP := P;
            BestQ := Q;
            BestR := R;
            Found := True;
          end;
        end;
        Sub_007CD2E8(TXGameObject(C.Sub_004C9D70(J)));
      end;
  end;

var
  Hit: Boolean;
begin
  Found := False;
  BestP := B;
  BestQ := B;
  BestR := R;  { the game leaves this local uninitialised (R is then stack garbage when nothing is hit) }
  Dist := Sub_004A3930(A, B);
  if 1E-6 > Dist then
  begin
    Result := Found;
    Exit;
  end;
  Sub_005104C0(A, B, Dir);
  X := TXSpaceChild(TagObject);
  N := X.ContactCount - 1;
  for I := 0 to N do
    if TXGameObject(X.Contact(I).SceneObject).Sub_007CCFF8 and
       TXGameObject(X.Contact(I).SceneObject).Sub_007CD02C then
    begin
      O := TXGameObject(X.Contact(I).SceneObject);
      if O.Sub_007CD060 and (Ord(O.FActor.FMasterObject.FReference) = 3) then
      begin
        M := O.FActor.FMasterObject.Sub_005530DC(O.FActor.FCurrentFrame);
        M2 := M;
        Sub_004A50B8(M2);
        Hit := O.FActor.Sub_00569740(M, M2, A, Dir, Dist, L, @Q, @R);
      end
      else
        Hit := O.FActor.Sub_00569710(A, Dir, Dist, L, @Q, @R);
      if Hit and Sub_004A77F8(A, Dir, Q, L, P, P50) then
      begin
        D1 := Sub_004A396C(A, P);
        if Sub_004A396C(A, P50) < D1 then
          P := P50;
        D1 := 0;
        if Found then
          D1 := Sub_004A396C(A, BestP);
        if not Found or (Sub_004A396C(A, P) < D1) then
        begin
          BestP := P;
          BestQ := Q;
          BestR := R;
          Found := True;
        end;
      end;
      Sub_007CD2E8(TXGameObject(X.Contact(I).SceneObject));
    end;
  P := BestP;
  Q := BestQ;
  R := BestR;
  if Found then
    Sub_004A3418(R);
  Result := Found;
end;

function TXGameObject.Sub_007CDACC: Single;
begin
  if FActive then
    Result := TXSpaceChild(TagObject).OriginalRadius
  else
    Result := Sub_004CA7DC;
end;

procedure TXGameObject.Sub_007CDAF8(Value: Single);
begin
  FField0165 := -1;
  FField0166 := -1;
  if FActive then
    TXSpaceChild(TagObject).SetRadius(Value);
end;

procedure TXGameObject.Sub_007CDB2C(Sender: TObject; AObject: TXGameObject);
{ 0x7CDB2C: collided notification, from the disassembly: standing/bounding counters, group ray-cast counter,
  collision inertia, then the collided state by relation (friend / enemy / neutral) and relative quarter }
var
  W: TXCollisionMeshProperty;

  procedure Exec(Mode: Byte; Fov: Single);
  begin
    case Mode of
      5: W.Sub_0083DEEC(Self);
      0: if Sub_007CC808(AObject, Fov) = 0 then W.Sub_0083DEEC(Self);
      1: if Sub_007CC808(AObject, Fov) = 1 then W.Sub_0083DEEC(Self);
      2: if Sub_007CC808(AObject, Fov) = 2 then W.Sub_0083DEEC(Self);
      3: if Sub_007CC808(AObject, Fov) = 3 then W.Sub_0083DEEC(Self);
    end;
  end;

begin
  FField0165 := -1;
  FField0166 := -1;
  AObject.FField0165 := -1;
  AObject.FField0166 := -1;
  if Sub_007CCFF8 then
  begin
    if not AObject.Sub_007CCFF8 then Inc(AObject.FField0378);
  end
  else if AObject.Sub_007CCFF8 then
    Inc(FField0378);
  if Sub_007CD02C then
  begin
    if not AObject.Sub_007CD02C then
    begin
      Inc(AObject.FField0370);
      if (AObject.FGroup <> nil) and FObjectData.CollisionMeshProperty.BVUseTrackNode then
        TXGroup(AObject.FGroup).BVRayCastIntersected := TXGroup(AObject.FGroup).BVRayCastIntersected + 1;
    end;
  end
  else if AObject.Sub_007CD02C then
  begin
    Inc(FField0370);
    if (FGroup <> nil) and AObject.FObjectData.CollisionMeshProperty.BVUseTrackNode then
      TXGroup(FGroup).BVRayCastIntersected := TXGroup(FGroup).BVRayCastIntersected + 1;
  end;
  if FField0169 and TXTrackPoint(FField0495).FField48 and AObject.FField0169 then
    TXCollisionInertia(FCollisionInertia).Sub_0082BC98(AObject);
  W := FObjectData.CollisionMeshProperty;
  if W.CollidedStateName = EmptyStr then Exit;     // 0x8FC930 -> SysUtils.EmptyStr
  FField0408 := AObject;
  if (W.CollidedExecRQFr <> 4) and ((AObject.FOwnerPlayer = FOwnerPlayer) or
     TXPlayer(FOwnerPlayer).Sub_0078EB78(TXPlayer(AObject.FOwnerPlayer))) then
  begin
    if W.CollidedExecMMNoneFr and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    Exec(W.CollidedExecRQFr, W.CollidedExecRQFOVFr);
  end
  else if (W.CollidedExecRQEn <> 4) and (AObject.FOwnerPlayer <> FOwnerPlayer) and
     TXPlayer(FOwnerPlayer).Sub_0078EBD8(TXPlayer(AObject.FOwnerPlayer)) then
  begin
    if W.CollidedExecMMNoneEn and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    Exec(W.CollidedExecRQEn, W.CollidedExecRQFOVEn);
  end
  else if W.CollidedExecRQNl <> 4 then
  begin
    if W.CollidedExecMMNoneNl and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    Exec(W.CollidedExecRQNl, W.CollidedExecRQFOVNl);
  end;
end;

procedure TXGameObject.Sub_007CDF6C(Sender: TObject; AObject: TXGameObject);
{ 0x7CDF6C: uncollided notification, from the disassembly (mirror of Sub_007CDB2C with decrements guarded by > 0;
  the friend branch has the TestAllFront shortcut) }
var
  W: TXCollisionMeshProperty;

  procedure Exec(Mode: Byte; Fov: Single);
  begin
    case Mode of
      5: W.Sub_0083DF44(Self);
      0: if Sub_007CC808(AObject, Fov) = 0 then W.Sub_0083DF44(Self);
      1: if Sub_007CC808(AObject, Fov) = 1 then W.Sub_0083DF44(Self);
      2: if Sub_007CC808(AObject, Fov) = 2 then W.Sub_0083DF44(Self);
      3: if Sub_007CC808(AObject, Fov) = 3 then W.Sub_0083DF44(Self);
    end;
  end;

begin
  FField0165 := -1;
  FField0166 := -1;
  AObject.FField0165 := -1;
  AObject.FField0166 := -1;
  if Sub_007CCFF8 then
  begin
    if not AObject.Sub_007CCFF8 and (AObject.FField0378 > 0) then Dec(AObject.FField0378);
  end
  else if AObject.Sub_007CCFF8 and (FField0378 > 0) then
    Dec(FField0378);
  if Sub_007CD02C then
  begin
    if not AObject.Sub_007CD02C and (AObject.FField0370 > 0) then
    begin
      Dec(AObject.FField0370);
      if (AObject.FGroup <> nil) and FObjectData.CollisionMeshProperty.BVUseTrackNode then
        TXGroup(AObject.FGroup).BVRayCastIntersected := TXGroup(AObject.FGroup).BVRayCastIntersected - 1;
    end;
  end
  else if AObject.Sub_007CD02C and (FField0370 > 0) then
  begin
    Dec(FField0370);
    if (FGroup <> nil) and AObject.FObjectData.CollisionMeshProperty.BVUseTrackNode then
      TXGroup(FGroup).BVRayCastIntersected := TXGroup(FGroup).BVRayCastIntersected - 1;
  end;
  W := FObjectData.CollisionMeshProperty;
  if W.UncollidedStateName = EmptyStr then Exit;   // 0x8FC930 -> SysUtils.EmptyStr
  FField0408 := AObject;
  if (W.UnCollidedExecRQFr <> 4) and ((AObject.FOwnerPlayer = FOwnerPlayer) or
     TXPlayer(FOwnerPlayer).Sub_0078EB78(TXPlayer(AObject.FOwnerPlayer))) then
  begin
    if W.UnCollidedExecMMNoneFr and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    if W.UnCollidedExecRQTestAllFrontFr then
      W.Sub_0083DF44(Self)
    else
      Exec(W.UnCollidedExecRQFr, W.UnCollidedExecRQFOVFr);
  end
  else if (W.UnCollidedExecRQEn <> 4) and (AObject.FOwnerPlayer <> FOwnerPlayer) and
     TXPlayer(FOwnerPlayer).Sub_0078EBD8(TXPlayer(AObject.FOwnerPlayer)) then
  begin
    if W.UnCollidedExecMMNoneEn and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    Exec(W.UnCollidedExecRQEn, W.UnCollidedExecRQFOVEn);
  end
  else if W.UnCollidedExecRQNl <> 4 then
  begin
    if W.UnCollidedExecMMNoneNl and TXTrackPoint(AObject.FField0495).FField48 then Exit;
    Exec(W.UnCollidedExecRQNl, W.UnCollidedExecRQFOVNl);
  end;
end;

function TXGameObject.Sub_007CE3C0: Integer;
begin
  Result := TXSpaceChild(TagObject).ContactCount;
end;

function TXGameObject.Sub_007CE3CC(Index: Integer): TXGameObject;
begin
  if Index >= 0 then
    if Index < Sub_007CE3C0 then
    begin
      Result := TXGameObject(TXSpaceChild(TagObject).Contact(Index).SceneObject);
      Exit;
    end;
  Result := nil;
end;

function TXGameObject.Sub_007CE3FC: Integer;
begin
  if FField0163 < 0 then
    FField0163 := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(
      FObjectData.CollisionMeshProperty.CollidedStateName);
  Result := FField0163;
end;

function TXGameObject.Sub_007CE430: AnsiString;
begin
  Result := FObjectData.CollisionMeshProperty.CollidedStateName;
end;

procedure TXGameObject.Sub_007CE44C(const S: AnsiString);
begin
  if Length(S) > 0 then
    FField0163 := -1;
  FObjectData.CollisionMeshProperty.CollidedStateName := S;   // 0x83B90C
end;

function TXGameObject.Sub_007CE47C: Integer;
begin
  if FField0164 < 0 then
    FField0164 := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(
      FObjectData.CollisionMeshProperty.UncollidedStateName);
  Result := FField0164;
end;

function TXGameObject.Sub_007CE4B0: AnsiString;
begin
  Result := FObjectData.CollisionMeshProperty.UncollidedStateName;
end;

procedure TXGameObject.Sub_007CE4CC(const S: AnsiString);
begin
  if Length(S) > 0 then
    FField0164 := -1;
  FObjectData.CollisionMeshProperty.UncollidedStateName := S; // 0x83B970
end;

function TXGameObject.Sub_007CE4FC: Boolean;
begin
  Result := FObjectData.CollisionMeshProperty.ExecStateAsFunc;
end;

procedure TXGameObject.Sub_007CE50C(Value: Boolean);
begin
  FObjectData.CollisionMeshProperty.ExecStateAsFunc := Value;
end;

function TXGameObject.Sub_007CE51C: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to TXSpaceChild(TagObject).ContactCount - 1 do
  begin
    Result := Player(Self).Sub_0078EBD8(
      TXPlayer(TXGameObject(TXSpaceChild(TagObject).Contact(I).SceneObject).FOwnerPlayer));
    if Result then Break;
  end;
end;

function TXGameObject.Sub_007CE56C: Single;
{ 0x7CE56C: depth of the water cell above the object (-1 without water); cell indices = Trunc + half size (div 2) }
var
  Z, X: Integer;
  W: TXWaterProxy;
begin
  Z := Sub_004A6AA0(FPosition.FCoords[2]) + Project.GetTerrain.Height div 2;
  X := Sub_004A6AA0(FPosition.FCoords[0]) + Project.GetTerrain.Width div 2;
  W := TXWaterProxy(Project.GetTerrain.TerrainData.Sub_0082F214(X, Z));
  if W <> nil then
    Result := W.GetWaterOffset + W.FPosition.FCoords[1] - FPosition.FCoords[1]
  else
    Result := -1;
end;

function TXGameObject.Sub_007CE60C: Boolean;
{ 0x7CE60C: the water surface of the cell is above the object }
var
  Z, X: Integer;
  W: TXWaterProxy;
begin
  Z := Sub_004A6AA0(FPosition.FCoords[2]) + Project.GetTerrain.Height div 2;
  X := Sub_004A6AA0(FPosition.FCoords[0]) + Project.GetTerrain.Width div 2;
  W := TXWaterProxy(Project.GetTerrain.TerrainData.Sub_0082F214(X, Z));
  Result := (W <> nil) and (W.GetWaterOffset + W.FPosition.FCoords[1] > FPosition.FCoords[1]);
end;

procedure TXGameObject.Sub_007CE6A4;
begin
  // 0x7CE6A4: the height field block under the position (result unused)
  Project.GetTerrain.HeightField.Sub_00815868(FPosition.FCoords[0], FPosition.FCoords[2]);
end;

function TXGameObject.Sub_007CE6CC: Integer;
var
  I: Integer;
  O: TXGameObject;
begin
  if FField0166 < 0 then
  begin
    FField0166 := 0;
    for I := 0 to Sub_007CE3C0 - 1 do
    begin
      O := Sub_007CE3CC(I);
      if ((FOwnerPlayer = O.FOwnerPlayer) or Player(Self).Sub_0078EB78(TXPlayer(O.FOwnerPlayer))) and
        (Sub_007CC714(O) = 2) then
        Inc(FField0166);
    end;
  end;
  Result := FField0166;
end;

function TXGameObject.Sub_007CE744: Integer;
var
  L0, I1: Integer;
begin
  if FField0165 < 0 then
  begin
    FField0165 := 0;
    L0 := Sub_007CE3C0;
    for I1 := 0 to L0 - 1 do
      if Sub_007CE3CC(I1).FStateTargetObject = Self then
        FField0165 := FField0165 + 1;
  end;
  Result := FField0165;
end;

function TXGameObject.Sub_007CE790: Boolean;
begin
  if not FActive or (TXSpaceChild(TagObject).FarPoolItem = nil) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

function TXGameObject.Sub_007CE7AC: Boolean;
begin
  if FActive then
    Result := TXSpaceChild(TagObject).NearPoolItem <> nil
  else
    Result := FField0694 <> nil;
end;

function TXGameObject.Sub_007CE7D0: Boolean;
begin
  if FActive then
    Result := TXSpaceChild(TagObject).ShaderLODList <> nil
  else
    Result := FField0771 <> nil;
end;

procedure TXGameObject.Sub_007CE7F4;
{ 0x7CE7F4: takes over the master actor's dynamic uniforms (+1B4) into DynamicUniforms (+194), owner +08 := Self }
var
  DU: TXDynamicUniforms;
begin
  if TXDynamicUniforms(TXLODActor(Sub_007C76A8).FDynamicUniforms).Sub_00859110 <= 0 then Exit;
  if DynamicUniforms = nil then
  begin
    DU := TXDynamicUniforms.Create;
    DynamicUniforms := DU;
    DU.Sub_00858E88(TXDynamicUniforms(TXLODActor(Sub_007C76A8).FDynamicUniforms));
    TXDynamicUniforms(DynamicUniforms).FOwner := Self;
  end
  else if not TXDynamicUniforms(TXLODActor(Sub_007C76A8).FDynamicUniforms).Sub_00858F40(
    TXDynamicUniforms(DynamicUniforms)) then
  begin
    TXDynamicUniforms(DynamicUniforms).Sub_00858E88(TXDynamicUniforms(TXLODActor(Sub_007C76A8).FDynamicUniforms));
    TXDynamicUniforms(DynamicUniforms).FOwner := Self;
  end;
end;

procedure TXGameObject.Sub_007CE88C;
{ 0x7CE88C: copies the dynamic uniforms into the children whose uniform count matches (recursively); the native
  code reads +$194 of every child without a class test }
var
  I: Integer;
  C: TXGameObject;
begin
  if (DynamicUniforms = nil) or (TXDynamicUniforms(DynamicUniforms).Sub_00859110 <= 0) then Exit;
  for I := 1 to Sub_004C9D90 - 1 do
  begin
    C := TXGameObject(Sub_004C9D70(I));
    if (C.DynamicUniforms <> nil) and
       (TXDynamicUniforms(C.DynamicUniforms).Sub_00859110 = TXDynamicUniforms(DynamicUniforms).Sub_00859110) then
    begin
      TXDynamicUniforms(C.DynamicUniforms).Sub_00858E88(TXDynamicUniforms(DynamicUniforms));
      C.Sub_007CE88C;
    end;
  end;
end;

function TXGameObject.Sub_007CE90C: TObject;
var
  O: TImposter;
  SP: TXSpacePartition;
begin
  Sub_007CE98C;
  O := TXLODActor(Sub_007C76A8).Sub_00565DBC(Sub_007C749C, Sub_007CCF9C);
  if O <> nil then
  begin
    SP := G_008FA508.GetSpacePartition;
    TXSpaceChild(TagObject).FarPoolItem := TXRenderPoolCollection(SP.FinalPool).Sub_00545E0C(O, nil,
      O.Builder.MinDistance, O.Builder.MinDistance, G_008FA508.GetSpacePartition.PoolRenderImposters);
  end;
  Result := TXSpaceChild(TagObject).FarPoolItem;
end;

procedure TXGameObject.Sub_007CE98C;
begin
  if TXSpaceChild(TagObject).FarPoolItem = nil then Exit;
  FActor.FMasterObject.Sub_00565E18(TImposter(TXRenderPoolItem(TXSpaceChild(TagObject).FarPoolItem).Owner));
  TXSpaceChild(TagObject).FarPoolItem := nil;
end;

function TXGameObject.Sub_007CE9C0: TObject;
var
  A: TXLODActor;
begin
  A := TXLODActor(Sub_007C76A8);
  if FActive then
  begin
    if A.FMeshPooled then
    begin
      TXSpaceChild(TagObject).NearPoolItem := TXRenderPoolCollection(G_008FA508.GetSpacePartition.SortedPool).Sub_00545E7C(
        A, TOSWLibMaterial(Sub_007CCF9C), A.FMeshPoolMinDist, A.FMeshPoolMaxDist, A.FMeshPoolMinDistIM2,
        A.FMeshPoolMaxDistIM2, G_008FA508.GetSpacePartition.PoolRenderLODActors);
      TXRenderPoolItem(TXSpaceChild(TagObject).NearPoolItem).Order := A.FSortID;
    end
    else
      TXSpaceChild(TagObject).NearPoolItem := nil;
    Result := TXSpaceChild(TagObject).NearPoolItem;
  end
  else
  begin
    if A.FMeshPooled then
    begin
      FField0694 := TXRenderPoolCollection(G_008FA508.GetSpacePartition.UnsortedPool).Sub_00545E7C(
        A, TOSWLibMaterial(Sub_007CCF9C), A.FMeshPoolMinDist, A.FMeshPoolMaxDist, A.FMeshPoolMinDistIM2,
        A.FMeshPoolMaxDistIM2, G_008FA508.GetSpacePartition.PoolRenderLODActorsByDistance);
      TXRenderPoolItem(FField0694).Order := A.FSortID;
    end
    else
      FField0694 := nil;
    Result := FField0694;
  end;
end;

procedure TXGameObject.Sub_007CEB40;
begin
  if FActive then
    TXSpaceChild(TagObject).NearPoolItem := nil
  else
    FField0694 := nil;
end;

function TXGameObject.Sub_007CEB60: TObject;
var
  S: TObject;
  A: TXLODActor;
begin
  A := TXLODActor(Sub_007C76A8);
  if FActive then
  begin
    if A.FShaderLODList.Enabled then
    begin
      A.Sub_00567298(G_008FA508.GetRender.FRenderTree.FShadowMap.FLightShader);
      Sub_007CE7F4;
      S := Sub_007CCF9C;
      if S = nil then
        S := G_008FA5E4;
      TXSpaceChild(TagObject).ShaderLODList := TXRenderShaderLODPoolCollection(
        G_008FA508.GetSpacePartition.SortedShaderPool).Sub_00546174(A.FShaderLODList, TOSWLibMaterial(S),
        G_008FA508.GetSpacePartition.PoolRenderMaterialObjects, G_008FA508.GetSpacePartition.PoolRenderMaterialObjects,
        A.FSortID);
    end
    else
      TXSpaceChild(TagObject).ShaderLODList := nil;
    Result := TXSpaceChild(TagObject).ShaderLODList;
  end
  else
  begin
    if A.FShaderLODList.Enabled then
    begin
      A.Sub_00567298(G_008FA508.GetRender.FRenderTree.FShadowMap.FLightShader);
      Sub_007CE7F4;
      S := Sub_007CCF9C;
      if S = nil then
        S := G_008FA5E4;
      FField0771 := TXRenderShaderLODPoolCollection(G_008FA508.GetSpacePartition.ActorLODPool).Sub_00546174(
        A.FShaderLODList, TOSWLibMaterial(S), G_008FA508.GetSpacePartition.PoolRenderBatches,
        G_008FA508.GetSpacePartition.PoolRenderBatches, A.FSortID);
    end
    else
      FField0771 := nil;
    Result := FField0771;
  end;
end;

procedure TXGameObject.Sub_007CED14;
begin
  if FActive then
    TXSpaceChild(TagObject).ShaderLODList := nil
  else
    FField0771 := nil;
end;

procedure TXGameObject.Sub_007CED34;
begin
  if FActive then
    Sub_007CE90C;
  Sub_007CE9C0;
  Sub_007CEB60;
end;

procedure TXGameObject.Sub_007CED58;
begin
  if FActive then
    Sub_007CE98C;
  Sub_007CEB40;
  Sub_007CED14;
end;

procedure TXGameObject.Sub_007CED7C;
var
  I: Integer;
begin
  Sub_007CED34;
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).Sub_007CED7C;
end;

procedure TXGameObject.Sub_007CEDB4;
var
  I: Integer;
begin
  Sub_007CED58;
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).Sub_007CEDB4;
end;

procedure TXGameObject.Sub_007CEDEC(AActor: TObject);
var
  I: Integer;
begin
  if Sub_007C76A8 = AActor then Sub_007CED34;
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).Sub_007CEDEC(AActor);
end;

procedure TXGameObject.Sub_007CEE34(AActor: TObject);
var
  I: Integer;
begin
  if Sub_007C76A8 = AActor then Sub_007CED58;
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).Sub_007CEE34(AActor);
end;

procedure TXGameObject.Sub_007CEE7C(Value: Integer);
begin
  if FField0808 <> Value then
  begin
    FField0799 := FField0799 or $18;   // + [3, 4]
    FField0808 := Value;
  end;
end;

function TXGameObject.Sub_004CAB0C: AnsiString;
begin
  Result := Sub_007CEEA8;
end;

function TXGameObject.Sub_007CEEA8: AnsiString;
begin
  Result := Sub_007C7DB8 + ':' + Sub_007C7D48;
end;

procedure TXGameObject.Sub_007CEF24(Sender: TObject);
begin
  if TagObject <> Sender then Exit;
  TXSpaceChild(TagObject).OnDestroy := nil;
  Sub_007CE44C('');
  if TXSpaceChild(TagObject).Enabled then
    TXSpaceChild(TagObject).SetEnabled(False);
  TXSpaceChild(TagObject).ClearContacts;
  Sub_007CED58;
  TXSpaceChild(TagObject).Invalidate(True);
  TagObject := nil;
end;

function Sub_007CEF80BoxCentre(const AMin, AMax: TAffineVector; const AAbsolute: TMatrix;
  const APosition: TVector): TAffineVector;
var
  M44: TMatrix;
  BMin, BMax: TAffineVector;
begin
  Result := NullVector;
  M44 := AAbsolute;
  M44[3] := OSWGeometry.NullHmgPoint;  { 0x7CEFF8: the translation row is replaced before the corners are transformed }
  BMin := Sub_004A4910(AMin, M44);
  BMax := Sub_004A4910(AMax, M44);
  Sub_004A23F8(Result, BMin);
  Sub_004A23F8(Result, BMax);
  Sub_004A35D4(Result, 0.5);
  Sub_004A2414(Result, APosition);
end;

procedure TXGameObject.Sub_007CEF80(AFrame: Integer; AUseFrame: Boolean);
var
  Best, H: Single;
  Mat, M84, M118: TMatrix;
  AMin, AMax, C, T0, T1, T2, E1, E2, N: TAffineVector;
  V, R1, R2, Wc4, Wd4, W158, W168: TVector;
  R3: TXLODPickInfo;
begin
  if AUseFrame then
  begin
    FActor.FMasterObject.Sub_005658F4(FActor.FLOD).Sub_005624F4(AFrame, AMin, AMax);
    C := Sub_007CEF80BoxCentre(AMin, AMax, Sub_004CA154^, Sub_004CA480^);
  end
  else
    Sub_004A21A0(C, Sub_004CA480^);
  Sub_004A227C(V, C, 1);
  H := Project.GetTerrain.Sub_00810498(V[0], -V[2]);
  Best := Sub_007CA844 + H;
  if FField0378 > 0 then
  begin
    if Sub_007CAE88(Best, V, R1, R2, R3) then
    begin
      Sub_004A21B4(T0, R3.Vertex[0]);
      Sub_004A21B4(T1, R3.Vertex[1]);
      Sub_004A21B4(T2, R3.Vertex[2]);
    end
    else
      Project.GetTerrain.Sub_0081197C(C, T0, T1, T2);
  end
  else
    Project.GetTerrain.Sub_0081197C(C, T0, T1, T2);
  if not FActive then
  begin
    M84 := FParent.Sub_004CC288^;
    M118 := M84;
    Sub_004A50B8(M118);
  end
  else
  begin
    M84 := IdentityHmgMatrix;
    M118 := IdentityHmgMatrix;
  end;
  Sub_004A2504(T1, T0, E1);
  Sub_004A2504(T2, T0, E2);
  Sub_004A2A60(E1, E2, N);
  Sub_004A328C(N);
  W158 := Sub_004A4814(FUp.FCoords, M84);
  W168 := Sub_004A4814(FDirection.FCoords, M84);
  W168 := Sub_004A21C8(N, 0);
  Sub_004A3418(W168);
  Wd4 := Sub_004A2A94(W158, W168);
  W158 := Sub_004A2A94(W168, Wd4);
  Sub_004A3418(W158);
  Wc4 := Sub_004A2A94(W158, W168);
  Wc4 := Sub_004A4814(Wc4, M118);
  W158 := Sub_004A4814(W158, M118);
  W168 := Sub_004A4814(W168, M118);
  Sub_004A3418(Wc4);
  Sub_004A3418(W158);
  Sub_004A3418(W168);
  Mat[0] := Sub_004A36CC(Wc4, FScaling.FCoords[0]);
  Mat[1] := Sub_004A36CC(W158, FScaling.FCoords[1]);
  Mat[2] := Sub_004A36CC(W168, FScaling.FCoords[2]);
  Mat[3] := FPosition.FCoords;
  FField0379 := True;
  Sub_004CC298(Mat);
end;

procedure TXGameObject.Sub_007CF4DC;
begin
  Sub_007CEF80(Sub_007C772C, True);
end;

procedure TXGameObject.Sub_007CF4F4(Sender: TObject);
var
  L: TXSpaceChild;
  I: Integer;
begin
  if not (Sub_007CD060 and (Ord(FActor.FMasterObject.FReference) = 3) and (FActor.FAnimationMode <> 0)) then Exit;
  if FActive then L := TXSpaceChild(TagObject) else L := TXSpaceChild(FParent.TagObject);
  if L = nil then Exit;
  for I := L.ContactCount - 1 downto 0 do
    if not TXGameObject(L.Contact(I).SceneObject).Sub_007CCFF8 then
      TXGameObject(L.Contact(I).SceneObject).FField0379 := False;
end;

procedure TXGameObject.Sub_007CF588;
var
  S0, S4: Single;
  I8, I0, I1, K: Integer;
  VC, V1C, V6C: TVector;
  M2C, M7C, MBC, MFC: TMatrix;
  A: TXLODActor;
begin
  A := FActor.FMasterObject;
  if A.TransformationFrameList.Sub_004F8010 <= 0 then Exit;
  if Sub_007C774C <> -1 then
  begin
    I0 := FActor.FCurrentFrame;
    S4 := FActor.FFrameDelta;
    I8 := FActor.FStartFrame;
    K := FActor.FEndFrame;
    I1 := FActor.FField0959;
    S0 := Sub_004A6E64((K - (I1 + S4)) / (K - I8), 0, 1);
    MBC := A.Sub_00553138(I0);
    MFC := A.Sub_00553138(I1);
    M2C := Sub_004A2C34(MBC, MFC, S0);
    VC := A.Sub_00553104(I0);
    V1C := A.Sub_00553104(I1);
    V6C := Sub_004A2DB0(VC, V1C, S0);
    M7C := M2C;
    V6C := Sub_004A4814(V6C, Sub_004CC288^);
    Position.Sub_00890CD0(Sub_004A238C(Position.FCoords, V6C));
    Sub_004CC298(Sub_004A405C(M7C, Sub_004CC288^));
  end
  else
  begin
    V6C := A.Sub_00553104(FActor.FCurrentFrame);
    M7C := A.Sub_00553138(FActor.FCurrentFrame);
    V6C := Sub_004A4814(V6C, Sub_004CC288^);
    Position.Sub_00890CD0(Sub_004A238C(Position.FCoords, V6C));
    Sub_004CC298(Sub_004A405C(M7C, Sub_004CC288^));
  end;
end;

procedure TXGameObject.Sub_007CF808;
{ 0x7CF808: with transformation frames, stops the animation and sets start, end and current frame to the identity
  TLF frame of the master actor; clears the pending and blend frames }
begin
  if FActor.FMasterObject.TransformationFrameList.Sub_004F8010 > 0 then
  begin
    Sub_007C7794(0);
    Sub_007C76FC(FActor.FMasterObject.IdentityTLFFrame);
    Sub_007C771C(FActor.FMasterObject.IdentityTLFFrame);
    Sub_007C773C(FActor.FMasterObject.IdentityTLFFrame);
    FActor.FLastFrame := -1;
    FActor.FField0959 := -1;
  end;
end;

procedure TXGameObject.Sub_007CF89C;
begin
  if not FActive then
    if TXGameObject(Parent).FField0495 <> G_008FA5D8 then
    begin
      if FField0495 = G_008FA5D8 then
        FField0495 := TXTrackPoint.Create(Self);
      TXTrackPoint(FField0495).Sub_007D2E38(TXTrackPoint(TXGameObject(Parent).FField0495));
    end
    else if FField0495 <> G_008FA5D8 then
    begin
      FField0495.Free;
      FField0495 := G_008FA5D8;
    end;
end;

procedure TXGameObject.Sub_007CF914;
var
  S: Single;
  A, B: TAffineVector;
begin
  Sub_004A2520(NullVector, Position.Sub_00890D28, A);
  A[1] := 0;
  B := Sub_007CC45C;
  B[1] := 0;
  Sub_004A328C(B);
  if Sub_0050FD4C(A, NullVector) then
    A := B;
  S := Sub_004A6E64(Sub_004A3528(A, B), -1, 1);
  if Sub_004A2A60(A, B)[1] > 0 then
    Sub_007CCA74(Sub_004A6520(Sub_004A67B8(S)))
  else
    Sub_007CCA74(-Sub_004A6520(Sub_004A67B8(S)));
  FField0226 := True;
end;

procedure TXGameObject.Sub_007CFA24(Value: Boolean);
begin
  if FActive and (Value <> FField0169) then
  begin
    if FField0169 then
    begin
      FCollisionInertia.Free;
      FCollisionInertia := nil;
      TXSpaceChild(TagObject).CollisionObject := nil;
    end
    else
    begin
      if FCollisionInertia = nil then
        FCollisionInertia := TXCollisionInertia.Create(Self);
      TXSpaceChild(TagObject).CollisionObject := FCollisionInertia;
    end;
    FField0169 := Value;
  end;
end;

procedure TXGameObject.Sub_007CFA9C(Sender: TObject; OldMaster: TXLODActor);
var
  L, N, I: Integer;
begin
  Sub_007CED34;
  L := FActor.FMasterObject.FLODLevel;
  N := Count - 1;
  for I := 1 to N do
    if TXGameObject(Children[I]).FActor.FMasterObject.FLODLevel >= 0 then
      TXGameObject(Children[I]).FActor.Sub_0056A364(L);
end;

function TXGameObject.Sub_007CFAFC(const First, Last: TAffineVector; AClear: Boolean; Current, Skip, MaxDepth: Integer): Integer;
var
  OA, OB: Integer;
  Hit: TAffineVector;
  Cell: TXPathCell;
  Path: TXPath;
  T: TXTrackPoint;
begin
  T := TXTrackPoint(FField0495);
  if FCollisionData.Sub_0084BC8C(First, Last, Hit) <> 0 then
  begin
    TXWorld(FCollisionData.FWorld).Sub_007D9374(First, Cell);
    FCollisionData.FPath.FStart := Cell;
    TXWorld(FCollisionData.FWorld).Sub_007D9374(Last, Cell);
    Path := FCollisionData.FPath;
    Path.FGoal := Cell;
    if MaxDepth > 0 then
    begin
      Path.Sub_0085D154(Path.FGoal.Y, Path.FGoal.X, MaxDepth, OA, OB);
      FCollisionData.FPath.FGoal.X := OB;
      FCollisionData.FPath.FGoal.Y := OA;
    end;
    Path := FCollisionData.FPath;
    if FCollisionData.Sub_0084A7D8(Path.FGoal.X, Path.FGoal.Y) then
    begin
      if MaxDepth > 0 then
      begin
        FCollisionData.FPath.Sub_0085D154(FCollisionData.FPath.FStart.Y, FCollisionData.FPath.FStart.X, MaxDepth, OA, OB);
        FCollisionData.FPath.FStart.X := OB;
        FCollisionData.FPath.FStart.Y := OA;
      end;
      Path := FCollisionData.FPath;
      if FCollisionData.Sub_0084A7D8(Path.FStart.X, Path.FStart.Y) then
      begin
        if FCollisionData.FPath.Sub_0085DDF0 then
        begin
          if AClear then TXTrackPoint(FField0495).Sub_007D5AC0;
          FCollisionData.FPath.Sub_0085F618;
          if AClear then
          begin
            TXTrackPoint(FField0495).Sub_007D1D34(Current);
            TXTrackPoint(FField0495).FE8 := Skip;
          end;
          TXTrackPoint(FField0495).Sub_007D223C;
          Result := 1;
        end
        else
          Result := 0;
      end
      else
        Result := -2;
    end
    else
      Result := -1;
  end
  else
  begin
    if AClear then T.Sub_007D5AC0;
    TXTrackPoint(FField0495).Sub_007D5A40(First);
    TXTrackPoint(FField0495).Sub_007D5A40(Last);
    if AClear then
    begin
      TXTrackPoint(FField0495).Sub_007D1D34(Current);
      TXTrackPoint(FField0495).FE8 := Skip;
    end;
    TXTrackPoint(FField0495).Sub_007D223C;
    Result := 1;
  end;
end;

function TXGameObject.Sub_007CFD08: TXGameObject;
begin
  if not FActive then
    Result := TXGameObject(Parent).Sub_007CFD08
  else
    Result := Self;
end;

procedure TXGameObject.Sub_007CFD1C(const V: TAffineVector);
begin
  FField0379 := True;
  Position.Sub_00890D00(V);
  FField0379 := False;
end;

function TXGameObject.Sub_007CFD4C: Boolean;
var
  I: Integer;
begin
  for I := 1 to Count - 1 do
    if not Sub_004A3768(Children[I].LocalMatrix^, IdentityHmgMatrix) or
      not TXGameObject(Children[I]).Sub_007CFD4C then
    begin
      Result := False;
      Exit;
    end;
  Result := True;
end;

procedure TXGameObject.Sub_007CFDA0;
var
  O: TXGameObject;
begin
  if FActive then O := Self else O := Sub_007CFD08;
  if O.Sub_007CFD4C then O.Sub_004C9E38(True) else O.Sub_004C9E38(False);
  O.Sub_004C9E30;
end;

procedure TXGameObject.Sub_007CFDE0(var ACount: Integer);
var
  C, I: Integer;
begin
  if FActive then
    ACount := 0
  else if not Sub_004A3768(LocalMatrix^, IdentityHmgMatrix) or not Sub_004C9DE8 then
  begin
    Sub_004C9DF0(False);
    Inc(ACount);
  end
  else
    Sub_004C9DF0(True);
  C := 0;
  for I := 1 to Count - 1 do
    TXGameObject(Children[I]).Sub_007CFDE0(C);
  Sub_004C9E38(C = 0);
  ACount := ACount + C;
end;

function TXGameObject.Sub_007CFE74: TObject;
begin
  if FField0495 = G_008FA5D8 then
    FField0495 := TXTrackPoint.Create(Self);
  Result := FField0495;
end;

function TXGameObject.Sub_007CFEA4: Integer;
begin
  if FActive then
  begin
    Result := TXSpaceChild(TagObject).Priority;
    Exit;
  end;
  Result := 0;
end;

procedure TXGameObject.Sub_007CFEBC(Value: Integer);
begin
  if FActive then
    TXSpaceChild(TagObject).Priority := Value;
end;

procedure TXGameObject.Sub_007CFED0(AParent: TXGameObject);
var
  F: Single;
  M: TMatrix;
  VScale, VUp, VDir, VPos, VRight: TVector;
begin
  if AParent.FActive then
  begin
    Sub_007CED58;
    VScale := Sub_004CA218;
    VRight := Sub_004CA410;
    VUp := Sub_004CA3B8;
    VDir := Sub_004CA360;
    VPos := Sub_004CA480^;
    Sub_004CB90C(AParent);
    FActive := False;
    FField0226 := True;
    if FOwnerPlayer <> nil then
      Player(Self).Sub_0078ED30(Self);
    FTagObject := nil;
    Sub_007CED34;
    VScale := AParent.Sub_004CA4D8(VScale);
    F := (Abs(VScale[0]) + Abs(VScale[1]) + Abs(VScale[2])) / 3;
    Sub_004A225C(VScale, F, F, F, 0);
    VPos := AParent.Sub_004CA4D8(VPos);
    VDir := AParent.Sub_004CA4D8(VDir);
    VUp := AParent.Sub_004CA4D8(VUp);
    VRight := AParent.Sub_004CA4D8(VRight);
    Sub_004A36F8(VRight, VScale[0], M[0]);
    Sub_004A36F8(VUp, VScale[1], M[1]);
    Sub_004A36F8(VDir, VScale[2], M[2]);
    Sub_004A229C(M[3], VPos);
    Sub_004CC298(M);
    Scale.Sub_00890CD0(VScale);
    Sub_004C9DF0(False);
    AParent.Sub_007CFDA0;
  end;
end;

function TXGameObject.Sub_007D00F0(var M: TMatrix): Boolean;
var
  T: Single;
  M1, M2: TMatrix;
  B: TXLODProxyActor;
begin
  B := FActor;
  if (Ord(B.FMasterObject.FReference) = 3) and (B.FMasterObject.TransformationFrameList.Sub_004F8010 > 0) then
  begin
    if B.FField0959 > -1 then
    begin
      T := Sub_004A6E64((B.FEndFrame - (B.FField0959 + B.FFrameDelta)) / (B.FEndFrame - B.FStartFrame), 0, 1);
      M1 := B.FMasterObject.Sub_005530DC(B.FCurrentFrame);
      M2 := B.FMasterObject.Sub_005530DC(B.FField0959);
      M := Sub_004A2C34(M1, M2, T);
    end
    else
      M := B.FMasterObject.Sub_005530DC(B.FCurrentFrame);
    Result := True;
  end
  else
  begin
    M := IdentityHmgMatrix;
    Result := False;
  end;
end;

function TXGameObject.Sub_007D0210: TMatrix;
var
  A: TMatrix;
begin
  if Sub_007D00F0(A) then
    Result := Sub_004A405C(Sub_004A405C(Sub_004CC268, A), Parent.Sub_004CA154^)
  else
    Result := Sub_004CA154^;
end;

function TXGameObject.Sub_007D0280: TXStateMachineLibrary;
begin
  if FObjectData <> nil then
    Result := FObjectData.GetStateMachineLibrary
  else
    Result := nil;
end;

function TXGameObject.Sub_007D0298: Byte; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQFr; end;
procedure TXGameObject.Sub_007D02A8(Value: Byte); begin FObjectData.CollisionMeshProperty.CollidedExecRQFr := Value; end;
function TXGameObject.Sub_007D02B8: Single; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQFOVFr; end;
procedure TXGameObject.Sub_007D02D0(Value: Single); begin FObjectData.CollisionMeshProperty.CollidedExecRQFOVFr := Value; end;
function TXGameObject.Sub_007D02EC: Boolean; begin Result := FObjectData.CollisionMeshProperty.CollidedExecMMNoneFr; end;
procedure TXGameObject.Sub_007D02FC(Value: Boolean); begin FObjectData.CollisionMeshProperty.CollidedExecMMNoneFr := Value; end;
function TXGameObject.Sub_007D030C: Byte; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQEn; end;
procedure TXGameObject.Sub_007D031C(Value: Byte); begin FObjectData.CollisionMeshProperty.CollidedExecRQEn := Value; end;
function TXGameObject.Sub_007D032C: Single; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQFOVEn; end;
procedure TXGameObject.Sub_007D0344(Value: Single); begin FObjectData.CollisionMeshProperty.CollidedExecRQFOVEn := Value; end;
function TXGameObject.Sub_007D0360: Boolean; begin Result := FObjectData.CollisionMeshProperty.CollidedExecMMNoneEn; end;
procedure TXGameObject.Sub_007D0370(Value: Boolean); begin FObjectData.CollisionMeshProperty.CollidedExecMMNoneEn := Value; end;
function TXGameObject.Sub_007D0380: Byte; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQNl; end;
procedure TXGameObject.Sub_007D0390(Value: Byte); begin FObjectData.CollisionMeshProperty.CollidedExecRQNl := Value; end;
function TXGameObject.Sub_007D03A0: Single; begin Result := FObjectData.CollisionMeshProperty.CollidedExecRQFOVNl; end;
procedure TXGameObject.Sub_007D03B8(Value: Single); begin FObjectData.CollisionMeshProperty.CollidedExecRQFOVNl := Value; end;
function TXGameObject.Sub_007D03D4: Boolean; begin Result := FObjectData.CollisionMeshProperty.CollidedExecMMNoneNl; end;
procedure TXGameObject.Sub_007D03E4(Value: Boolean); begin FObjectData.CollisionMeshProperty.CollidedExecMMNoneNl := Value; end;
function TXGameObject.Sub_007D03F4: Byte; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQFr; end;
procedure TXGameObject.Sub_007D0404(Value: Byte); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQFr := Value; end;
function TXGameObject.Sub_007D0414: Single; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVFr; end;
procedure TXGameObject.Sub_007D042C(Value: Single); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVFr := Value; end;
function TXGameObject.Sub_007D0448: Boolean; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneFr; end;
procedure TXGameObject.Sub_007D0458(Value: Boolean); begin FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneFr := Value; end;
function TXGameObject.Sub_007D0468: Boolean; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQTestAllFrontFr; end;
procedure TXGameObject.Sub_007D0478(Value: Boolean); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQTestAllFrontFr := Value; end;
function TXGameObject.Sub_007D0488: Byte; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQEn; end;
procedure TXGameObject.Sub_007D0498(Value: Byte); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQEn := Value; end;
function TXGameObject.Sub_007D04A8: Single; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVEn; end;
procedure TXGameObject.Sub_007D04C0(Value: Single); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVEn := Value; end;
function TXGameObject.Sub_007D04DC: Boolean; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneEn; end;
procedure TXGameObject.Sub_007D04EC(Value: Boolean); begin FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneEn := Value; end;
function TXGameObject.Sub_007D04FC: Byte; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQNl; end;
procedure TXGameObject.Sub_007D050C(Value: Byte); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQNl := Value; end;
function TXGameObject.Sub_007D051C: Single; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVNl; end;
procedure TXGameObject.Sub_007D0534(Value: Single); begin FObjectData.CollisionMeshProperty.UnCollidedExecRQFOVNl := Value; end;
function TXGameObject.Sub_007D0550: Boolean; begin Result := FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneNl; end;
procedure TXGameObject.Sub_007D0560(Value: Boolean); begin FObjectData.CollisionMeshProperty.UnCollidedExecMMNoneNl := Value; end;

procedure TXGameObject.Sub_007D0570(const S: AnsiString);
begin
  if not SameText(S, FField0556) then
  begin
    FField0556 := S;
    FField0557 := -1;
  end;
end;

procedure TXGameObject.Sub_007D05A4(const S: AnsiString);
begin
  if not SameText(S, FField0553) then
  begin
    FField0553 := S;
    FField0554 := -1;
  end;
end;

procedure TXGameObject.Sub_007D05D8(const S: AnsiString);
begin
  if not SameText(S, FField0558) then
  begin
    FField0558 := S;
    FField0559 := -1;
  end;
end;

initialization
  { 0x7D06A4 }
  if G_008FA5DC = nil then
    G_008FA5DC := TXCollisionInterface.Create;
  if G_008FA5D8 = nil then
    G_008FA5D8 := TXTrackPoint.Create(nil);
  if G_009051E8 = nil then
    G_009051E8 := TXActorProperty.Create(nil);
  if G_009051EC = nil then
    G_009051EC := TXMaterialProperty.Create(nil);
  if G_008FA5D4 = nil then
    G_008FA5D4 := TXGameObject.Create(nil);
  TXTrackPoint(G_008FA5D8).F8 := G_008FA5D4;
  G_008FA5D4.Sub_007C7180(_NullProperties);
  if G_008FA5E0 = nil then
  begin
    G_008FA5E0 := TOSWMaterialLibrary.Create(nil);
    G_008FA5E4 := TOSWMaterialLibrary(G_008FA5E0).Materials.Sub_004F0C24;
  end;

finalization
  { 0x7D060C }
  FreeAndNil(G_008FA5D4);
  FreeAndNil(G_009051EC);
  FreeAndNil(G_009051E8);
  FreeAndNil(G_008FA5D8);
  FreeAndNil(G_008FA5DC);
  FreeAndNil(G_008FA5E0);

end.

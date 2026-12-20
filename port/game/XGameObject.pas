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
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWMisc, OSWScene, XCollisionMask, XLODProxyActor, XProperty,
  XShaderLOD, XAnimation, XStateMachine, XStateMachineLibrary;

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
    function Sub_007CAE88(var Best: Single; const P: TVector; var R1, R2: TVector; var R3: TObject): Boolean;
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
    function Sub_007CD2E8(const A, B: TVector; L: Single; var P, Q, R: TVector): Boolean;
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
    function Sub_007CF4F4: TXGameObjectFrameEvent;
    procedure Sub_007CF588;
    procedure Sub_007CF808;
    procedure Sub_007CF89C;
    procedure Sub_007CF914;
    procedure Sub_007CFA24(Value: Boolean);
    procedure Sub_007CFA9C(Sender: TObject);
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
    property StateTargetObject: TObject read FStateTargetObject write FStateTargetObject;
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
  Math, OSWGeometry, XPlayer, XGroup, XProject, XSpacePartition, XDecal, XRace;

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

constructor TXGameObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Sub_007C34C8(nil);
end;

destructor TXGameObject.Destroy;
begin
  Sub_007C37B4(False);
  inherited Destroy;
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
    // PORT: 0x7C3540: FActor.FField0545 := Sub_007CFA9C (master-changed event, signature differs in XLODProxyActor)
    // PORT: 0x7C3548: if Project.Cadencer <> nil then FActor.Sub_0056A690(Cadencer progress times)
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
  FAnimationController := nil;  // PORT: TXAnimationController.Create (0x86F530) + Sub_0086EDB8(Self); XAnimation not ported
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
  // PORT: 0x7C37B4 first removes Self from its world sector (XWorld.Sub_007D7630) — XWorld not ported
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
    // PORT: 0x7C3A90: track point copy (XTrackPoint.Create/Sub_007D2E38) not ported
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
    // PORT: animation controller copy (XAnimation Sub_0086F5F4/Sub_0086EDB8) not ported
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
    // PORT: DynamicUniforms copy (XLightShader.Sub_00858E88) not ported
    Sub_007CFA24(S.FField0169);
    // PORT: collision inertia copy (XCollisionInertia.Sub_0082BB94) not ported
    FField0337 := S.FField0337;
  end;
end;

procedure TXGameObject.Sub_004CBD30(var rci: TRenderContextInfo);
begin
  Sub_007C3DC0(rci);
end;

procedure TXGameObject.Sub_007C3DC0(var rci: TRenderContextInfo);
begin
  // PORT: body pending — 0x7C3DC0 (1718 bytes): LOD / imposter / shader-LOD render (XLightShader, OSWImposter,
  // XMeshObjectsLibrary, XLODActor, OSWState)
end;

procedure TXGameObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  Sub_007C4478(rci, ARenderSelf, ARenderChildren);
end;

procedure TXGameObject.Sub_007C4478(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  // PORT: body pending — 0x7C4478: renders FActor at the sector distance, then the children (0x7C46B8)
end;

procedure TXGameObject.Sub_007C4520(var rci: TRenderContextInfo; var ARenderSelf, ARenderChildren: Boolean);
begin
  // PORT: body pending — 0x7C4520: frustum test of a child object
  ARenderSelf := True;
  ARenderChildren := Count > 1;
end;

function TXGameObject.Sub_007C45E4(var rci: TRenderContextInfo): Integer;
begin
  // PORT: body pending — 0x7C45E4: render pool / shader LOD selection of a child object
  Result := -1;
end;

procedure TXGameObject.Sub_007C46B8(var rci: TRenderContextInfo);
begin
  // PORT: body pending — 0x7C46B8: renders the child objects
end;

procedure TXGameObject.Sub_007C4798(var rci: TRenderContextInfo);
begin
  // PORT: body pending — 0x7C4798
end;

procedure TXGameObject.Sub_007C48B4(var rci: TRenderContextInfo; Distance2: Single);
begin
  // PORT: body pending — 0x7C48B4 (751 bytes): LOD selection and render of the actor and the children
  Inc(G_008FA704);
end;

procedure TXGameObject.Sub_007C4BA4;
var
  SM: TXStateMachine;
begin
  SM := FObjectData.StateMachineProperty.StateMachine;
  SM.FOwner := Self;
  SM.Sub_00863984;
end;

procedure TXGameObject.Sub_007C4BBC;
var
  SM: TXStateMachine;
begin
  SM := FObjectData.StateMachineProperty.StateMachine;
  SM.FOwner := Self;
  SM.Sub_008639CC;
end;

procedure TXGameObject.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  Sub_007C4BD4(ProgressTime);
end;

procedure TXGameObject.Sub_007C4BD4(const ProgressTime: TProgressTimes);
begin
  // PORT: body missing — 0x7C4BD4 (234 bytes, DoProgress) is absent from the recovery; disassemble
end;

procedure TXGameObject.Sub_007C4CC8(const ProgressTime: TProgressTimes);
var
  L: Single;
begin
  if FActive and (ProgressTime.newTime > FField0418) then
  begin
    if FObjectData.StateMachineProperty.Active then
    begin
      // PORT: factor 1 stands for XDateTimeManager.Sub_00872CE4.GetCurrentIntervalFactor (0x872DBC)
      FField0801 := 1 * (ProgressTime.deltaTime * 1000) / Sub_007C3384 + FField0801;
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
      // PORT: factor 1 stands for XDateTimeManager.Sub_00872CE4.GetCurrentIntervalFactor (0x872DBC)
      FField0801 := 1 * (ProgressTime.deltaTime * 1000) / Sub_007C3384 + FField0801;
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
begin
  if FField0495 <> G_008FA5D8 then
  begin
    // PORT: body pending — 0x7C4EEC: track point progress (XTrackPoint Sub_007D316C/007D47A8/007D496C) with
    // D := ProgressTime.newTime - FField0418 (Double)
  end;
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
begin
  // PORT: body pending — 0x7C4F98: actor box (Sub_00569BAC) merged with the children boxes
  Result := inherited Sub_004CA6AC;
end;

function TXGameObject.Sub_004CA740: TAABB;
begin
  // PORT: body pending — 0x7C501C
  Result := inherited Sub_004CA740;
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
begin
  // PORT: body pending — 0x7C5238: child object from race ARace / object AName (needs XObjectCollection)
  Result := nil;
end;

function TXGameObject.Sub_007C52E4(const AName, ARace: AnsiString): TXGameObject;
begin
  // PORT: body pending — 0x7C52E4 (needs XObjectCollection TXObjectItem.GetLODActor/GetProperties)
  Result := nil;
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
begin
  // PORT: body pending — 0x7C5444 (335 bytes): mesh material by season (TXMeshMaterialProperty lists,
  // season index at Project.FMap(+5C).F18.F18)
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
begin
  // PORT: body pending — 0x7C5958 (779 bytes): creates the auto children (needs XObjectCollection, XLODActor)
  if (P <> nil) and FObjectData.Sub_00846754(FObjectData.AutoChildrenProperty) then
    FField0741 := P.Custom;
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
  // PORT: 0x7C5D50: FDecal +$0C := Self (owner object of the decal)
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
    // PORT: 0x7C5DA4: FCollisionData.SetWorld(Project.FMap(+5C).F4)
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
    // PORT: 0x7C5E44: track point move step / interval / epsilon (XTrackPoint) not ported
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
    // PORT: 0x7C5EC8: track point turn step / interval / epsilon (XTrackPoint) not ported
    FField0433 := P.VirtualUp;
  end
  else if FField0495 <> G_008FA5D8 then
  begin
    FField0495.Free;
    FField0495 := G_008FA5D8;
  end;
end;

procedure TXGameObject.Sub_007C5F54(P: TXSoundProperty);
begin
  // PORT: body pending — 0x7C5F54: sound source (OSWSound Sub_005149B0, XSoundLibrary)
end;

procedure TXGameObject.Sub_007C5FE8(P: TXPFXProperty);
begin
  // PORT: body pending — 0x7C5FE8 (874 bytes): PFX sources, behaviours and effects (XParticleFX, OSWSerializer)
end;

procedure TXGameObject.Sub_007C6368(P: TXFrameAnimationProperty);
begin
  Sub_007C7794(Ord(P.DefaultFrameAnimationMode));
  Sub_007C804C(P.DefaultFrameAnimationName, Ord(P.RandomOffsetFrameAnimation) = 2, True);
  // PORT: 0x7C6390: animation controller cycles (XAnimation Sub_00870094/Sub_0086FB08) not ported
end;

procedure TXGameObject.Sub_007C63F0(P: TXSelectionProperty);
begin
  // PORT: body pending — 0x7C63F0: selection material (XMaterialLibraryInterface)
end;

procedure TXGameObject.Sub_007C6464(P: TXCollisionMeshProperty);
var
  X: TXSpaceChild;
begin
  X := TXSpaceChild(TagObject);
  if TObject(X) is TXSpaceChild then
  begin
    X.SetBoundingMode(P.BoundingMode);
    X.SetBoundingData(P.BoundingData);
    X.SetBoundingSpace(P.BoundingSpace);
    // PORT: 0x81FEE4 SetBox(CustomBoundingAABBMin/Max) not ported (TXSpaceAABB conversion)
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
      // PORT: 0x7C64F0: collision inertia parameters (XCollisionInertia) not ported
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
begin
  // PORT: body partly pending — 0x7C65A4 (2165 bytes): the main, debug, string, collision mask, material, state
  // machine, move, rotate, sound, PFX, frame animation, offset, auto children, selection, decal and cmds branches
  if P = nil then Exit;
  if (P is TXActorProperty) and FObjectData.Sub_00846754(FObjectData.ActorProperty) then
  begin
    FObjectData.ActorProperty.Assign(P);
    Sub_007C5368(TXActorProperty(P));
  end
  else if (P is TXScaleProperty) and FObjectData.Sub_00846754(FObjectData.ScaleProperty) then
  begin
    FObjectData.ScaleProperty.Assign(P);
    Sub_007C5594(TXScaleProperty(P));
  end
  else if (P is TXDirectionUpProperty) and FObjectData.Sub_00846754(FObjectData.DirectionUpProperty) then
  begin
    FObjectData.DirectionUpProperty.Assign(P);
    Sub_007C5640(TXDirectionUpProperty(P));
  end
  else if (P is TXDispersitionProperty) and FObjectData.Sub_00846754(FObjectData.DispersitionProperty) then
  begin
    FObjectData.DispersitionProperty.Assign(P);
    Sub_007C57C4(TXDispersitionProperty(P));
  end
  else if (P is TXCollisionMeshProperty) and FObjectData.Sub_00846754(FObjectData.CollisionMeshProperty) then
  begin
    FObjectData.CollisionMeshProperty.Assign(P);
    Sub_007C6464(TXCollisionMeshProperty(P));
  end;
end;

procedure TXGameObject.Sub_007C6E28(AProperties: TXProperties; const APosition: TAffineVector;
  A1, A2, A3, A4, A5, A6, A7: TXBaseProperty);
begin
  // PORT: animation controller part (0x7C6F80..0x7C6FF0, XAnimation) not ported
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
    end;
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
  // PORT: 0x7C74C8 reads the AnsiString at +$174 of the master LOD actor (XLODActor)
  Result := '';
end;

procedure TXGameObject.Sub_007C74E8(const AName: AnsiString);
begin
  // PORT: body pending — 0x7C74E8: LOD actor by name from the project's library (XLODActorLibrary Sub_00567E5C,
  // XBaseActor SetMaterialIndex/SetCurrentFrame)
end;

procedure TXGameObject.Sub_007C75C8(Index: Integer);
begin
  // PORT: body pending — 0x7C75C8: as Sub_007C74E8 by index (XLODActorLibrary Sub_00567E34)
end;

function TXGameObject.Sub_007C76A8: TObject;
begin
  Result := FActor.FMasterObject;
end;

procedure TXGameObject.Sub_007C76B8(AActor: TObject);
begin
  FActor.FMasterObject := TXLODActor(AActor);
  // PORT: 0x7C76C4 tests bit 2 of the actor's object style (+3C) and includes/excludes it in Self
  if 2 in TXLODActor(AActor).ObjectStyle then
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
        // PORT: 0x7C7948 compares the LOD level (+1B8) of the two master actors, then Sub_0056A364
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
    // PORT: 0x7C7B48 LOD level compare of the master actors, then Sub_0056A364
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
  // PORT: 0x7C7F7A also requires the track point's +9C flag to be 0 (XTrackPoint) — taken as 0
  if Assigned(FField0337) then Sub_007CBA68(False);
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
      // PORT: 0x7C7FF8 collision inertia position changed (XCollisionInertia.Sub_0082BBF0) not ported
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
  if ARandom then Sub_007CBEB4(Random);  // PORT: 0x86DFD4 (XAnimation random offset) taken as OC3Random.Random
end;

procedure TXGameObject.Sub_007C8090(Index: Integer; ARandom, ABlend: Boolean);
begin
  if ABlend then FActor.Sub_00569EB0;
  Sub_007C7AB0(Index, True);
  if ARandom then Sub_007CBEB4(Random);  // PORT: 0x86DFD4 (XAnimation random offset) taken as OC3Random.Random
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
begin
  // PORT: body pending — 0x7C81A4 (5284 bytes): load of a saved game object (save-file format); port field by
  // field from the disassembly (the writer order is 0x7C965C)
  Result := False;
end;

procedure TXGameObject.Sub_007C965C(Stream: TStream);
begin
  // PORT: body pending — 0x7C965C (3195 bytes): save of the game object (save-file format, version 4)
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
    FObjectData.StateMachineProperty.StateMachine.FOwner := Self;
    FObjectData.StateMachineProperty.StateMachine.Sub_00863984;
  end;
  if Index < 0 then Exit;
  if Delay <= 0.0 then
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
    FObjectData.StateMachineProperty.StateMachine.FOwner := Self;
    FObjectData.StateMachineProperty.StateMachine.Sub_00863984;
  end;
  Index := FObjectData.StateMachineProperty.StateMachine.Sub_00863C3C(AState);
  if Index >= 0 then
    if Delay <= 0 then
      Sub_007CA4F8(Index)
    else
      Player(Self).Sub_0078F698(Self, Index, Delay);
end;

procedure TXGameObject.Sub_007CA4C0;
begin
  if FField0743 <= 0.0 then Exit;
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
  if (FStateTargetPosition[0] <> X) or (FStateTargetPosition[2] <> Z) then
  begin
    FField0799 := FField0799 or $12;   // + [1, 4]
    FStateTargetPosition[0] := X;
    FStateTargetPosition[2] := Z;
  end;
end;

procedure TXGameObject.Sub_007CA610(Value: Single);
begin
  if FField0794 <> Value then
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
  if FField0794 <> Value then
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
  if FField0794 <> PSingle(@L)^ then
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
    // PORT: 0x7CA770: probe from TXTerrain (Sub_00811F38/Sub_00811F68/Sub_008120E8 by OffsetCollideOption 0/1/2,
    // nil for 3) when Value; XTerrain not ported, so the probe stays nil
    FField0337 := nil;
  end
  else
    FField0337 := nil;
end;

function TXGameObject.Sub_007CA824: Boolean;
begin
  // PORT: 0x7CA824 also requires the track point's +9C flag to be 0 (XTrackPoint) — taken as 0
  if not Assigned(FField0337) then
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
begin
  // PORT: body pending — 0x7CA8D8 (422 bytes): seasonal material switch (TXMeshMaterialProperty lists)
end;

procedure TXGameObject.Sub_007CAA80(ANotify: Boolean);
begin
  // PORT: body pending — 0x7CAA80: plateaus the terrain under the object (XTerrain Sub_0080F710/Sub_0080F848)
  if Sub_007CA824 then Sub_007CBA68(ANotify);
end;

function TXGameObject.Sub_007CAE88(var Best: Single; const P: TVector; var R1, R2: TVector; var R3: TObject): Boolean;
begin
  // PORT: body pending — 0x7CAE88 (766 bytes) with nested 0x7CAB64 (body missing)
  Result := False;
end;

function TXGameObject.Sub_007CB194(A, B: TVector; var O1, O2: TVector): Boolean;
begin
  // PORT: body pending — 0x7CB194 (736 bytes): sliding against the bounding volumes (uses 0x7CD6E8)
  Result := False;
  O2 := YHmgVector;
  O1 := B;
end;

procedure TXGameObject.Sub_007CB778(P: PSingle);
begin
  // PORT: body pending — 0x7CB778 (738 bytes) with nested 0x7CB48C (body missing)
end;

procedure TXGameObject.Sub_007CBA68(ANotify: Boolean);
var
  H: Single;
  C: TVector;
begin
  if FField0379 then Exit;
  if Sub_007CD0D0 and (FField0370 > 0) then
  begin
    // PORT: body pending — 0x7CBA90..0x7CBC80 bounding-volume path (Sub_007CB194/Sub_007CD6E8, XTrackPoint)
  end
  else
  begin
    C := Position.FCoords;
    H := FField0337(C[0], C[1], C[2], FObjectData.OffsetProperty.Offset[1]);
    if FField0378 > 0 then
      Sub_007CB778(@H);
    if H <> Position.FCoords[1] then
    begin
      Position.FCoords[1] := H;
      if ANotify then Sub_004CB948(Position);
    end;
  end;
  FField0379 := True;
end;

procedure TXGameObject.Sub_007CBD3C;
begin
  if not FActive then Exit;
  if FCollisionData = G_008FA5DC then Exit;
  if not FCollisionData.Sub_0084DF38 then Exit;
  // PORT: body pending — 0x7CBD5C: world cell of the position (XWorld.Sub_007D9374), mask rotation from the
  // transformed direction, Sub_0084A958/Sub_0084A548, else Sub_007CA720
end;

function TXGameObject.Sub_007CBE5C: TObject;
begin
  // PORT: 0x7CBE5C returns the animation controller's +0C object when the frame animation property is enabled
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
      // PORT: 0x7CC0F0: if FActor.FAnimationMode <> 0 then FActor.DoProgress(Scene cadencer progress times)
    end;
  end;
end;

procedure TXGameObject.Sub_007CC138(const Value: TAffineVector);
begin
  FField0432 := Value;
  FField0226 := True;
end;

function TXGameObject.Sub_007CC15C: TAffineVector;
begin
  Result := Sub_007CC45C;
  // PORT: 0x7CC17C: with a group, the normalized (position - group circle centre) replaces the result (XGroup field)
end;

function TXGameObject.Sub_007CC1B8: TAffineVector;
begin
  // PORT: body pending — 0x7CC1B8 (379 bytes): direction to the next track node (XTrackPoint)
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
  if Sub_004A3858(P, T) then
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A3528(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if Cos(Sub_004A64E4(45)) < Dot then Result := 0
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
  if Sub_004A3858(P, T) then
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A3528(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if Cos(Sub_004A64E4(Fov * 0.5)) < Dot then Result := 0
    else if Cos(Sub_004A64E4(180 - Fov * 0.5)) > Dot then Result := 2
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
  if Sub_004A3858(P, T) then
    Result := 2
  else
  begin
    Dir := Sub_007CC45C;
    Delta := Sub_004A2504(P, T);
    Sub_004A328C(Dir);
    Sub_004A328C(Delta);
    Dot := Sub_004A3528(Dir, Delta);
    Side := Sub_004A2A60(Dir, Delta)[1];
    if Cos(Sub_004A64E4(Fov * 0.5)) < Dot then Result := 0
    else if Cos(Sub_004A64E4(180 - Fov * 0.5)) > Dot then Result := 2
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
begin
  // PORT: body pending — 0x7CCA84 (391 bytes): orbit around Pivot (MoveAround)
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
begin
  // PORT: 0x7CCE28: sound library by name from the resource (XSoundLibrary.Sub_00862030), its +0C object
  Result := nil;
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
  // PORT: 0x7CCF9C: material FActor.Sub_00568C70.Materials[Sub_007C7CD4] (OSWTexture Sub_004F0BE4) when in range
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

function TXGameObject.Sub_007CD2E8(const A, B: TVector; L: Single; var P, Q, R: TVector): Boolean;
begin
  // PORT: body missing — 0x7CD2E8 (1021 bytes) is absent from the recovery
  Result := False;
end;

function TXGameObject.Sub_007CD6E8(const A, B: TVector; L: Single; var P, Q, R: TVector): Boolean;
begin
  // PORT: body pending — 0x7CD6E8 (982 bytes): the recovered carrier belongs to another routine; disassemble
  Result := False;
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
begin
  // PORT: body pending — 0x7CDB2C (1088 bytes): collided notification (counters, collision inertia, collided state by
  // relative quarter via TXCollisionMeshProperty.Sub_0083DEEC)
  FField0165 := -1;
  FField0166 := -1;
  AObject.FField0165 := -1;
  AObject.FField0166 := -1;
end;

procedure TXGameObject.Sub_007CDF6C(Sender: TObject; AObject: TXGameObject);
begin
  // PORT: body pending — 0x7CDF6C (1108 bytes): uncollided notification (TXCollisionMeshProperty.Sub_0083DF44)
  FField0165 := -1;
  FField0166 := -1;
  AObject.FField0165 := -1;
  AObject.FField0166 := -1;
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
begin
  // PORT: body pending — 0x7CE56C: water level above the object (XTerrain, XTerrainData Sub_0082F214, XCliff)
  Result := -1;
end;

function TXGameObject.Sub_007CE60C: Boolean;
begin
  // PORT: body pending — 0x7CE60C: object under water (XTerrain, XTerrainData, XCliff)
  Result := False;
end;

procedure TXGameObject.Sub_007CE6A4;
begin
  // PORT: body pending — 0x7CE6A4: height field update at the position (XTerrain, XHeightField.Sub_00815868)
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
begin
  // PORT: body pending — 0x7CE7F4: dynamic uniforms of the actor's shader (XLightShader TXDynamicUniforms)
end;

procedure TXGameObject.Sub_007CE88C;
begin
  // PORT: body pending — 0x7CE88C: copies the dynamic uniforms into the children (XLightShader)
end;

function TXGameObject.Sub_007CE90C: TObject;
begin
  Sub_007CE98C;
  // PORT: 0x7CE918: far render pool item (XLODActor.Sub_00565DBC, XRenderPool.Sub_00545E0C)
  Result := TXSpaceChild(TagObject).FarPoolItem;
end;

procedure TXGameObject.Sub_007CE98C;
begin
  if TXSpaceChild(TagObject).FarPoolItem = nil then Exit;
  // PORT: 0x7CE99C: FActor.FMasterObject.Sub_00565E18(FarPoolItem +8) (XLODActor) not ported
  TXSpaceChild(TagObject).FarPoolItem := nil;
end;

function TXGameObject.Sub_007CE9C0: TObject;
begin
  // PORT: body pending — 0x7CE9C0 (382 bytes): near render pool item (XRenderPool.Sub_00545E7C, XLODActor fields)
  if FActive then
    Result := TXSpaceChild(TagObject).NearPoolItem
  else
    Result := FField0694;
end;

procedure TXGameObject.Sub_007CEB40;
begin
  if FActive then
    TXSpaceChild(TagObject).NearPoolItem := nil
  else
    FField0694 := nil;
end;

function TXGameObject.Sub_007CEB60: TObject;
begin
  // PORT: body pending — 0x7CEB60 (436 bytes): shader LOD list (XRenderPool.Sub_00546174, XLODActor fields)
  if FActive then
    Result := TXSpaceChild(TagObject).ShaderLODList
  else
    Result := FField0771;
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
  // PORT: 0x7CEEA8 (110 bytes): text from +$174 and +$160 per the recovery; verify against the disassembly
  Result := IntToStr(FUniqueID) + '(' + IntToStr(FField0163) + ')';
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

procedure TXGameObject.Sub_007CEF80(AFrame: Integer; AUseFrame: Boolean);
begin
  // PORT: body pending — 0x7CEF80 (1371 bytes): aligns the object to the terrain normal (XTerrain Sub_00810498,
  // Sub_0081197C; XLODActor Sub_005624F4)
end;

procedure TXGameObject.Sub_007CF4DC;
begin
  Sub_007CEF80(Sub_007C772C, True);
end;

function TXGameObject.Sub_007CF4F4: TXGameObjectFrameEvent;
begin
  // PORT: 0x7CF4F4 (145 bytes): verify the result type against the disassembly (feeds FField0544 in 0x7C6464)
  Result := nil;
end;

procedure TXGameObject.Sub_007CF588;
begin
  // PORT: body pending — 0x7CF588 (637 bytes): applies the actor's TLF frame matrix (XBaseActor Sub_00553104/553138)
end;

procedure TXGameObject.Sub_007CF808;
begin
  // PORT: body pending — 0x7CF808: identity TLF frame (XBaseActor.GetIdentityTLFFrame)
end;

procedure TXGameObject.Sub_007CF89C;
begin
  // PORT: copy of the parent's track point (XTrackPoint.Create/Sub_007D2E38) not ported
  if not FActive then
    if TXGameObject(Parent).FField0495 = G_008FA5D8 then
      if FField0495 <> G_008FA5D8 then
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
  if Sub_004A3858(A, NullVector) then   // PORT: native uses XMath 0x50FD4C for the equality test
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
      // PORT: 0x7CFA5C: FCollisionInertia := TXCollisionInertia.Create(Self) (XCollisionInertia not ported)
      TXSpaceChild(TagObject).CollisionObject := FCollisionInertia;
    end;
    FField0169 := Value;
  end;
end;

procedure TXGameObject.Sub_007CFA9C(Sender: TObject);
begin
  Sub_007CED34;
  // PORT: 0x7CFAA8: switches the children's actors to the LOD level (+1B8) of this master (XLODActor)
end;

function TXGameObject.Sub_007CFAFC(const First, Last: TAffineVector; AClear: Boolean; Current, Skip, MaxDepth: Integer): Integer;
begin
  // PORT: body pending — 0x7CFAFC (522 bytes): path through the collision world (XPath, XTrackPoint)
  Result := 0;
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
  // PORT: 0x7CFE74 creates TXTrackPoint.Create(Self) when FField0495 = G_008FA5D8 (XTrackPoint not ported)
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
begin
  // PORT: body pending — 0x7CFED0 (538 bytes): re-parent keeping the absolute transform
end;

function TXGameObject.Sub_007D00F0(var M: TMatrix): Boolean;
begin
  // PORT: body pending — 0x7D00F0: interpolated TLF frame matrix of the actor (XBaseActor.Sub_005530DC)
  M := IdentityHmgMatrix;
  Result := False;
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
  // PORT: 0x7D06CB: G_008FA5D8 := TXTrackPoint.Create(nil) (XTrackPoint not ported)
  if G_009051E8 = nil then
    G_009051E8 := TXActorProperty.Create(nil);
  if G_009051EC = nil then
    G_009051EC := TXMaterialProperty.Create(nil);
  if G_008FA5D4 = nil then
    G_008FA5D4 := TXGameObject.Create(nil);
  // PORT: 0x7D0727: track point G_008FA5D8 +8 := G_008FA5D4
  G_008FA5D4.Sub_007C7180(_NullProperties);
  // PORT: 0x7D074F: G_008FA5E0 := TOSWMaterialLibrary.Create(nil); G_008FA5E4 := its Materials.Add (0x4F0C24)

finalization
  { 0x7D060C }
  FreeAndNil(G_008FA5D4);
  FreeAndNil(G_009051EC);
  FreeAndNil(G_009051E8);
  FreeAndNil(G_008FA5D8);
  FreeAndNil(G_008FA5DC);
  FreeAndNil(G_008FA5E0);

end.

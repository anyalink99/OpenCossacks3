unit XStretchBrush;
{$I oc3.inc}

{ Stretch brush of the game (the group-placement preview drawn while the player drags a formation) and the
  stretch/formation logics that place the groups. Ported from this repository's decomp/ recovery of the native
  unit XStretchBrush. The 32-bit field offsets of the native layout are kept in the field comments. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWVectorTypes, OSWVectorLists, OSWGeometry, OSWOpenGL, OSWXOpenGL, OSWState,
  OSWContext, OSWMisc, OSWScene, OSWTexture, OSWObjects, OSWSerializer, XMath, XMaterialLibraryInterface,
  XArrowBrush, XGroup, XGameObject, XGameObjectsGrid, XCollisionMask, XPath, XWorld, XCastleCollection;

type
  TXStretchGroupCollection = class;
  TXFormationLogicBase = class;

  { four corners of a group rectangle (native local array of 4 vectors) }
  TXStretchQuad = array[0..3] of TAffineVector;

  { native VMT 0x791220, InstanceSize $70 }
  TXStretchGroupInfo = class(TObject)
  public
    FGroup: TXGroup;                       { 04 }
    Columns: Integer;                      { 08 }
    Angle: Single;                         { 0C }
    GroupIndex: Integer;                   { 10 }
    Target: TAffineVector;                 { 14 }
    Direction: TAffineVector;              { 20 }
    TrackMode: Boolean;                    { 2C }
    Member1263: Boolean;                   { 2D }
    Width: Single;                         { 30 }
    Depth: Single;                         { 34 }
    Rows: Integer;                         { 38 }
    Across: TAffineVector;                 { 3C }
    Position: TAffineVector;               { 48 }
    Member1264: TXGameObject;              { 54 }
    Member1262: TAffineVector;             { 58 }
    Member1033: Boolean;                   { 64 }
    Member1261: Single;                    { 68 }
    Occupied: array of array of Boolean;   { 6C }
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00791F50;
    procedure Sub_0079211C;
    procedure Sub_00792294(S: TXStretchGroupInfo);
  end;

  { Seventh route (class-metadata-witness-7): persistent object list of the native unit; no own fields. }
  TXStretchGroupInfoList = class(TPersistentObjectList)
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure Sub_0079AC5C(V: TXGroup);
    function Sub_0079AC88(I: Integer): TXStretchGroupInfo;
    procedure Sub_0079ACA8(A: TXStretchGroupInfoList);
    function Sub_0079ACF0: TXStretchGroupInfo;
  end;

  { Ninth route (class-metadata-witness-9, META6): the stretch-brush logics. }
  TXStretchLogicBase = class(TObject)
  public
    FMinDistance: Single;                  { 04 }
    FMaxDistance: Single;                  { 08 }
    FFarDistance: Single;                  { 0C }
    FDirection: TAffineVector;             { 10 }
    FUseDirection: Boolean;                { 1C }
    FUseFarDistance: Boolean;              { 1D }
    constructor Create; virtual;                                         { slot 0, 0x7923C4 }
    procedure Process(G: TXStretchGroupCollection); virtual; abstract;   { slot 1 }
    function Sub_00792420: Boolean; virtual;                             { slot 2 }
    procedure Sub_00792424(A: TXStretchLogicBase);
  end;

  { native VMT 0x791678, InstanceSize $68 (wave 4 declaration of this repository) }
  TXStretchLogicLine = class(TXStretchLogicBase)
  public
    Member0061: TXStretchGroupCollection;  { 20 }
    StartPoint: TAffineVector;             { 24 }
    EndPoint: TAffineVector;               { 30 }
    Member1064: Single;                    { 3C }
    LineDirection: TAffineVector;          { 40 }
    Across: TAffineVector;                 { 4C }
    LineLength: Single;                    { 58 }
    Member1103: Single;                    { 5C }
    Angle: Single;                         { 60 }
    FField0305: TObject;                   { 64 }
    constructor Create; override;
    procedure Process(G: TXStretchGroupCollection); override;
    procedure Sub_00795F9C(Flag: Boolean);
    function Sub_007960AC(N: Integer; var Moved: Boolean): Boolean;
    procedure Sub_007967F4(A, B: Integer);
    function Sub_00796BD8(A, B, I: Integer): Byte;
    function Sub_00796FE4(P: TXGroup; const V, A, B: TAffineVector; var O: TAffineVector): Boolean;
    function Sub_007970D8(P: TXGroup; V1, V2: TAffineVector; A: Single; var R: TAffineVector): Byte;
  end;

  TXFormationLogicBase = class(TXStretchLogicBase)
  public
    FRowDistance: Single;                  { 20 }
    FDirectionInverted: Boolean;           { 24 }
    FPosition: TAffineVector;              { 28 }
    FGroups: TXStretchGroupCollection;     { 34 }
    FCollisionInterface: TXCollisionInterface; { 38 }
    FMaxWidth: Single;                     { 3C }
    FKindOneWidth: Single;                 { 40 }
    FOtherKindsWidth: Single;              { 44 }
    constructor Create; override;                                     { 0x79B2B8 }
    destructor Destroy; override;                                     { 0x79B368 }
    procedure Process(G: TXStretchGroupCollection); override;         { 0x79E0BC }
    procedure Sub_0079D4D8; virtual;                                  { slot 3 }
    function Sub_0079B3A4(O: TXCollisionInterface; const V1, V3, V2: TAffineVector; var Res: TAffineVector): Boolean;
    function Sub_0079B5B0(O: TXGroup; P: TAffineVector; B: TAffineVector; F: Single; var R: TAffineVector): Byte;
    procedure Sub_0079B69C;
    procedure Sub_0079B6F0(const P: TAffineVector);
    procedure Sub_0079B7A8(A, B: Integer; const P: TAffineVector);
    function Sub_0079BDC0(V: Integer): Integer;
    function Sub_0079BE00(A: Integer): Integer;
    function Sub_0079BE44(const P, D: TAffineVector; Key: Integer): TAffineVector;
    procedure Sub_0079BFA4(const P, D: TAffineVector; Tag: Integer; var R1, R2: TAffineVector);
    function Sub_0079C1A8(E: TXGroup; P: TAffineVector; Q: TAffineVector; U: Single): Boolean;
    procedure Sub_0079C340(const P1, P2: TAffineVector; A1: Integer; A2: Single);
    procedure Sub_0079C6B8(const P1, P2: TAffineVector; const A1: TAffineVector; A2: Integer);
    procedure Sub_0079C7BC(const A: TAffineVector; const V: TAffineVector; B: Integer);
    procedure Sub_0079C83C(const P: TAffineVector; const R: TAffineVector; A: Integer);
    procedure Sub_0079C8A4(A, B: Integer);
    procedure Sub_0079CAD8(const P1: TAffineVector; const P2: TAffineVector; From, ToI: Integer; Lim: Single);
    procedure Sub_0079D220;
    function Sub_0079D224(var V: TAffineVector): Boolean;
    procedure Sub_0079DCC4;
    function Sub_0079DD60: Boolean;
    function Sub_0079DEB0(P: TXCollisionInterface; const V: TAffineVector; const S1, S2: TAffineVector;
      var O: TAffineVector): Boolean;
    function Sub_0079DF90(const P: TAffineVector; const U: TAffineVector; B: TXStretchGroupCollection): Single;
    procedure Sub_0079E360;
    procedure Sub_0079F564(const X: TAffineVector);
    procedure Sub_0079F668(const P1: TAffineVector; const P2: TAffineVector; A1: Single);
    procedure Sub_ClassicTail(E: TXStretchGroupCollection);
  end;

  TXFormationLogicPointDot = class(TXFormationLogicBase)
  public
    constructor Create; override;
    procedure Process(L: TXStretchGroupCollection); override;
    procedure Sub_0079D4D8; override;
  end;

  TXFormationLogicClassicDefence = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicClassicAttack = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicDeepDefence = class(TXFormationLogicBase)
  public
    procedure Process(A: TXStretchGroupCollection); override;
  end;

  TXFormationLogicDeepAttack = class(TXFormationLogicBase)
  public
    procedure Process(P: TXStretchGroupCollection); override;
  end;

  TXFormationLogicRightFlankDefence = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicRightFlankAttack = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicLeftFlankDefence = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicLeftFlankAttack = class(TXFormationLogicBase)
  public
    procedure Process(E: TXStretchGroupCollection); override;
  end;

  TXFormationLogicLine = class(TXFormationLogicBase)
  public
    procedure Process(G: TXStretchGroupCollection); override;
  end;

  { Seventeenth route: the point formation; own fields at 48..50 repeat inherited names, as in the native unit. }
  TXFormationLogicPoint = class(TXFormationLogicBase)
  public
    FMaxDistance: Single;                        { 48 }
    FMinDistance: Single;                        { 4C }
    FMaxAngle: Single;                           { 50 }
    constructor Create; override;
    procedure Process(L: TXStretchGroupCollection); override;
    procedure Sub_0079D4D8; override;
    function Sub_00797B6C: Boolean;
  end;

  { native VMT 0x791DBC, InstanceSize $60; field names are descriptive (no declaration in the image) }
  TXFormationLogicAntiCover = class(TXFormationLogicBase)
  public
    FCovers: TXStretchGroupCollection;           { 48 }
    FBound4C: Integer;                           { 4C }
    FBound50: Integer;                           { 50 }
    FBound54: Integer;                           { 54 }
    FBound58: Integer;                           { 58 }
    FField5C: Integer;                           { 5C }
    constructor Create; override;
    destructor Destroy; override;
    procedure Process(G: TXStretchGroupCollection); override;
    function Sub_0079F8A0(I: Integer): TXGroup;
    procedure Sub_0079F948;
    function Sub_0079F9FC(A, B: TAffineVector; U: TXGroup; var Out: TXGroup): Boolean;
    procedure Sub_0079FD94(P: TXGroup);
    function Sub_0079FF4C(P1, P2: TXGroup; V: TAffineVector; Depth: Integer): Boolean;
  end;

  { Wave 1 (class-metadata witness): IDR method prefix. }
  TXStretchGroupCollection = class(TObject)
  public
    Infos: TXStretchGroupInfoList; { 04 }
    Completed: Boolean; { 08 }
    Member1141: array of Integer; { 0C }
    Owner: TObject; { 10 }
    Member0004: Boolean; { 14 }
    FField0824: Boolean; { 15 }
    Member1139: TAffineVector; { 18 }
    Member1138: TAffineVector; { 24 }
    Member1241: Boolean; { 30 }
    Center: TAffineVector; { 34 }
    FField0985: Boolean; { 40 }
    constructor Create(AOwner: TObject); virtual;                       { slot 0 }
    destructor Destroy; override;
    procedure Sub_0079AE44(Source: TXStretchGroupCollection); virtual;  { slot 1 }
    procedure Sub_0079ADDC(A: TXGroup); virtual;                        { slot 2 }
    procedure Sub_0079AE00(A: TXStretchGroupCollection); virtual;       { slot 3 }
    procedure Sub_0079AEBC(A: Integer); virtual;                        { slot 4 }
    procedure Sub_0079AEA8; virtual;                                    { slot 5 }
    procedure Sub_0079AEE8(A: TXGroup);
    procedure Sub_0079AF04(A, B: Integer);
    function Sub_0079AF38(A: Integer): TXGroup;
    function Sub_0079AF6C: Integer;
    function Sub_0079AF74(P: TXGroup): Integer;
    function Sub_0079AFAC: Integer;
    procedure Sub_0079AFBC(Count: Integer);
    procedure Sub_0079AFF4(A: Integer; B: Integer);
    function Sub_0079B014(X: TXGroup): Integer;
    procedure Sub_0079B048;
    procedure Sub_0079B074;
    procedure Sub_0079B0A0(V: TAffineVector);
    function Sub_0079B1A0(B: Byte): Boolean;
    function Sub_0079B1E0(V: Single): Single;
    function Sub_0079B24C(V: Single): Single;
  end;

  { Wave 1 (class-metadata witness): IDR method prefix. }
  TXStretchLogicLinesCollection = class(TXStretchLogicBase)
  public
    FStartPoint: TAffineVector; { 20 }
    FEndPoint: TAffineVector; { 2C }
    FLine: TXStretchLogicLine; { 38 }
    FFormation: TXFormationLogicBase; { 3C }
    FRowCount: Integer; { 40 }
    FRows: TPersistentObjectList; { 44 }
    FField1014: Boolean; { 48 }
    FField1015: TObject; { 4C }
    constructor Create; override;
    destructor Destroy; override;
    procedure Process(P: TXStretchGroupCollection); override;
    procedure Sub_00799C1C(L: TXStretchGroupCollection);
    procedure Sub_0079A2A4(P1: TXStretchGroupCollection);
    function Sub_0079AB64(I: Integer): TXStretchGroupCollection;
    procedure Sub_0079AB84(P: Integer);
    procedure Sub_0079ABC8(Value: TXFormationLogicBase);
    function Sub_0079ABD4: Single;
    procedure Sub_0079ABE4(V: Single);
  end;

  { Wave 1 (class-metadata witness): IDR method prefix. }
  TXFormationLogicRotate = class(TXFormationLogicBase)
  public
    FReactionRadius: Single; { 48 }
    FStretchRadius: Single; { 4C }
    FUseStretchRadius: Boolean; { 50 }
    FStretchResult: Integer; { 54 }
    FAlignPosition: Boolean; { 58 }
    FAlignDefDirection: Boolean; { 59 }
    FBlockRadius: Single; { 5C }
    FDefaultDirection: TAffineVector; { 60 }
    FSamplingDirRadius: Single; { 6C }
    FDeltaAngle: Single; { 70 }
    FFindFreePosition: Boolean; { 74 }
    FUsePointFormation: Boolean; { 75 }
    FUseLinesFormation: Boolean; { 76 }
    FShift: Single; { 78 }
    FRowShift: Single; { 7C }
    FField0475: Single; { 80 }
    FMaxGroupsDist: Single; { 84 }
    FMaxGroupsAngle: Single; { 88 }
    FUseReflect: Boolean; { 8C }
    FStaticDir: Boolean; { 8D }
    FCenter: TAffineVector; { 90 }
    FPreviousDirection: TAffineVector; { 9C }
    FField0222: TAffineVector; { A8 }
    constructor Create; override;
    procedure Process(G: TXStretchGroupCollection); override;
    function Sub_00792420: Boolean; override;
    function Sub_007A1170(O: TXGroup): TAffineVector;
    procedure Sub_007A11B8(A, B, C: TAffineVector; I1, I2: Integer; MaxD: Single; var H: Single);
    procedure Sub_007A13A0(B: Boolean);
    procedure Sub_007A182C;
    procedure Sub_007A1BB0(P: TXStretchGroupCollection; B: Boolean);
  end;

  { Wave 2 (class-metadata witness): RTTI unit name. }
  TXStretchBrush = class(TOSWBaseSceneObject)
  private
  public { f3: read by XGroup }
    FField0364: TXStretchGroupInfoList; { A0 }
  public { t5c: read by XManager }
    FField0368: Boolean; { A4 }
    FField0985: Boolean; { A5 }
    FDefaultMaterialName: String; { A8 }
    FMaterialLibrary: TXMaterialLibraryInterface; { AC }
    FField0972: TOSWLibMaterial; { B0 }
    FField0973: String; { B4 }
    FBorder: TOSWImmaterialSceneObject; { B8 }
    FField0543: TNotifyEvent; { C0 }
    FDrawBorder: Boolean; { C8 }
    FArrow: TOSWBaseSceneObject; { CC }
    FArrowLength: Single; { D0 }
    FArrowOffset: Single; { D4 }
    FField0844: TOSWBaseSceneObject; { D8 }
    FTargetArrowLength: Single; { DC }
    FTargetArrowOffset: Single; { E0 }
    FFadeTime: Single; { E4 }
    FFadeInTime: Single; { E8 }
    FField0274: Single; { EC }
    FField0272: Single; { F0 }
    FField0278: Boolean; { F4 }
    FField0277: Boolean; { F5 }
    FFadeIn: Boolean; { F6 }
    FField0846: Boolean; { F7 }
    FField0117: String; { F8 }
    FField0494: String; { FC }
    FArrowTestHeight: Single; { 100 }
    FArrowTestWidth: Single; { 104 }
    FMinTargetAngle: Single; { 108 }
    FAddMode: Boolean; { 10C }
    FField0982: Boolean; { 10D }
    function HeightProc: TXGetLineNodeEvent;
    function Sub_GetQuad(G: TXGroup; J: Integer): TXCastleWallCell;
  public
    constructor Create(AOwner: TComponent); override;                           { 0x79252C }
    destructor Destroy; override;                                               { 0x792690 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;         { slot 12, 0x79993C }
    function Sub_004C99EC: Boolean; override;                                   { slot 18, 0x7926CC }
    procedure Sub_004C9A0C(var P1: TRenderContextInfo); override;                  { slot 36, 0x793204 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; { slot 38, 0x79992C }
    procedure Sub_007926D0(var P1: TRenderContextInfo; P2: TXGroup; V: TAffineVector; A, B, C, D: Single);
    procedure Sub_00795CC0(var Value: Single; X, Z: Single);  { 0x795CC0: writes [EDX] }
    procedure Sub_00795CCC(B: Boolean);
    procedure Sub_00795D20;
    procedure Sub_00795D64(V: Single);
    procedure Sub_00795DC0(V: Single);
    procedure Sub_00795E68(V: Boolean);
    procedure Sub_00795E78(A: Boolean);
    procedure Sub_00795E84(P: TXMaterialLibraryInterface);
    procedure Sub_00795EDC(const S: String);
    procedure Sub_007994DC(const A: String; B: Integer);
    procedure Sub_00799554(A: TOSWParserStruct);
  end;

procedure Sub_00791DE8(G: TXGroup);
function Sub_00791EA4(G: TXGroup): Boolean;
function Sub_00791F04(G: TXGroup; A: Integer): Single;
function Sub_00791F28(G: TXGroup): Single;
function Sub_00792458(Self: TObject; const V: TAffineVector): Single;
function Sub_007924E0(Self: TObject; A: Single): TAffineVector;
procedure Sub_00795E18(A: TXStretchBrush; B: TXStretchGroupCollection);
function Sub_007979E0(A: TPersistentObjectList; P: TXGroup; var Best: Single): Integer;
function Sub_00797A5C(A, L: TPersistentObjectList; var Best: Single): Integer;

implementation

uses
  D7Math, XPlayer,   { in the implementation: XPlayer's interface uses this unit }
  XWallConstructor, XProject, XMap, XTrackPoint;

const
  { native object style [0, 2, 3] of the brush and its border (bit 3 is a style the declaration does not name) }
  cStretchObjectStyleBits = $0D;

function Sub_GridDensity(L: TXStretchGroupCollection): Byte; forward;

{ XMath 0x50E688 returns its vector through the last parameter; the native callers use it as a function value }
function LineProject(const A, B, C: TAffineVector): TAffineVector;
begin
  Sub_0050E688(A, B, C, Result);
end;

{ XMath 0x510674: unit direction of a planar angle in degrees (result through the first parameter) }
function AngleDirection(A: Single): TAffineVector;
begin
  Sub_00510674(Result, A);
end;
{ ---- TXGroup helpers of this unit (the native routines take the group in the first register) ---- }

procedure Sub_00791DE8(G: TXGroup);
var P: TXGameObjectsGrid;
begin
  P := G.FGameObjectsGrid;
  if P.FHasLocked then
    G.FField0819 := P.Width
  else if P.Member1135 = 1 then
    G.FField0819 := P.Width
  else if P.Member1135 = 3 then
    G.FField0819 := Sub_004A6D10(P.Member1072, G.CountGameObjects * 2)
  else
    G.FField0819 := Sub_004A6D10(P.Member1072, G.CountGameObjects);
  if G.FField0819 <= 0 then
    G.FField0819 := 1;
  G.FField0822 := NullVector;
  G.FField0820 := 0;
  G.FField0821 := ZVector;
end;

function Sub_00791EA4(G: TXGroup): Boolean;
begin
  if G.FGameObjectsGrid.Member1135 = 1 then
  begin
    Result := False;
    Exit;
  end
  else if G.FGameObjectsGrid.Member1135 = 3 then
    Result := (G.FGameObjectsGrid.Member1062 > G.FField0819) and (G.FField0819 < G.CountGameObjects * 2)
  else
    Result := (G.FGameObjectsGrid.Member1062 > G.FField0819) and (G.FField0819 < G.CountGameObjects);
end;

function Sub_00791F04(G: TXGroup; A: Integer): Single;
begin
  Result := (A + G.FField0819) * G.FMinX;
end;

function Sub_00791F28(G: TXGroup): Single;
begin
  Result := G.Sub_007B4F2C * G.FMinY;
end;

{ ---- TXStretchGroupInfo ---- }

procedure TXStretchGroupInfo.Sub_00791F50;
var I, J: Integer;
begin
  Columns := FGroup.FField0819;
  Angle := FGroup.FField0820;
  GroupIndex := FGroup.FUnknown108;
  Target := FGroup.FField0822;
  Direction := FGroup.FField0821;
  TrackMode := Boolean(FGroup.FField0825);
  Member1263 := FGroup.FStretchWallMode;
  Width := Sub_00791F04(FGroup, 0);
  Depth := Sub_00791F28(FGroup);
  Rows := FGroup.FGameObjectsGrid.Sub_007C2238(Columns);
  Across := Sub_004A3C30(Direction, -Pi / 2);
  Position := FGroup.FPosition;
  if Member1263 and TXProject(TXPlayer(FGroup.GetPlayer).FPlayers.FProject).Sub_00716634(nil,
    Sub_004A2144(Target[0], Target[1] + 100, Target[2]), Target, TObject(Member1264), Member1262) then
  begin
    Member1033 := True;
    Member1261 := Member1262[1];
  end
  else
  begin
    Member1033 := False;
    Member1264 := nil;
  end;
  with FGroup.FGameObjectsGrid do
    SetLength(Occupied, Height, Width);
  with FGroup.FGameObjectsGrid do
    for I := 0 to Height - 1 do
      for J := 0 to Width - 1 do
        Occupied[I][J] := Sub_007C126C(I, J) <> nil;
end;

procedure TXStretchGroupInfo.Sub_0079211C;
var G: TXGroup;
begin
  G := FGroup;
  G.FField0819 := Columns;
  G.FField0820 := Angle;
  G.FUnknown108 := GroupIndex;
  G.FField0822 := Target;
  G.FField0821 := Direction;
  { the native routine writes one byte of the LongBool }
  PByte(@G.FField0825)^ := Byte(TrackMode);
  G.FStretchWallMode := Member1263;
end;

constructor TXStretchGroupInfo.Create;
begin
  inherited Create;
  FGroup := nil;
  Columns := 0;
  Angle := 0;
  GroupIndex := 0;
  Target := NullVector;
  Direction := NullVector;
  TrackMode := False;
  Member1263 := False;
  Width := 0;
  Depth := 0;
  Rows := 0;
  Across := NullVector;
  Position := NullVector;
  Member1264 := nil;
  Member1262 := NullVector;
  Member1033 := False;
  Member1261 := 0;
end;

destructor TXStretchGroupInfo.Destroy;
begin
  Occupied := nil;
  inherited Destroy;
end;

procedure TXStretchGroupInfo.Sub_00792294(S: TXStretchGroupInfo);
var W, H, I, J: Integer;
begin
  FGroup := S.FGroup;
  Columns := S.Columns;
  Angle := S.Angle;
  GroupIndex := S.GroupIndex;
  Target := S.Target;
  Direction := S.Direction;
  TrackMode := S.TrackMode;
  Member1263 := S.Member1263;
  Width := S.Width;
  Depth := S.Depth;
  Rows := S.Rows;
  Across := S.Across;
  Position := S.Position;
  Member1264 := S.Member1264;
  Member1262 := S.Member1262;
  Member1033 := S.Member1033;
  Member1261 := S.Member1261;
  W := High(S.Occupied) + 1;
  if W > 0 then
    H := High(S.Occupied[0]) + 1
  else
    H := 0;
  SetLength(Occupied, W, H);
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      Occupied[I][J] := False;
  Occupied := S.Occupied;
end;

{ ---- TXStretchLogicBase ---- }

constructor TXStretchLogicBase.Create;
begin
  FMinDistance := 0.5;
  FMaxDistance := 5.5;
  FFarDistance := 20.0;
  Sub_004A2188(FDirection, 1.0, 0.0, 0.0);
  FUseDirection := False;
  FUseFarDistance := True;
end;

function TXStretchLogicBase.Sub_00792420: Boolean;
begin
  Result := True;
end;

procedure TXStretchLogicBase.Sub_00792424(A: TXStretchLogicBase);
begin
  FMinDistance := A.FMinDistance;
  FMaxDistance := A.FMaxDistance;
  FFarDistance := A.FFarDistance;
  FDirection := A.FDirection;
  FUseDirection := A.FUseDirection;
  FUseFarDistance := A.FUseFarDistance;
end;

{ Angle in degrees of V against -Z, measured in the XZ plane (0..360). }
function Sub_00792458(Self: TObject; const V: TAffineVector): Single;
var Cr, Sc: TAffineVector;
begin
  Sc := Sub_004A368C(ZVector, -1);
  Result := Sub_004A6520(Sub_004A67B8(Sub_004A3528(Sc, V)));
  Cr := Sub_004A2A60(V, Sc);
  if Cr[1] >= 0 then
    Result := 360 - Result;
end;

function Sub_007924E0(Self: TObject; A: Single): TAffineVector;
var V: TAffineVector;
begin
  V := Sub_004A368C(ZVector, -1);
  Sub_004A3B9C(V, Sub_004A64E4(A));
  Result := V;
end;

{ ---- TXStretchBrush ---- }

constructor TXStretchBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FField0364 := TXStretchGroupInfoList.Create;
  FField0972 := nil;
  FField0368 := False;
  FBorder := TOSWLineBase.Create(Self);
  PByte(@FBorder.FObjectStyle)^ := cStretchObjectStyleBits;
  FArrow := Sub_004C9EE4(TXArrowBrush);
  FArrow.Visible := True;
  FArrowLength := 1;
  FArrowOffset := 0.05;
  FField0844 := Sub_004C9EE4(TXArrowBrush);
  FField0844.Visible := True;
  FTargetArrowLength := 1;
  FTargetArrowOffset := 0.05;
  FField0543 := nil;
  FDirection.Sub_00890CD0(Sub_004A2224(0, 0, 1));
  FPosition.Y := 0;
  PByte(@FObjectStyle)^ := cStretchObjectStyleBits;
  Sub_00795E68(True);
  FFadeTime := 1;
  FFadeInTime := 1;
  FField0274 := 0;
  FField0272 := 0;
  FFadeIn := False;
  FField0982 := False;
end;

destructor TXStretchBrush.Destroy;
begin
  FField0364.Free;
  FBorder.Free;
  inherited Destroy;
end;

function TXStretchBrush.Sub_004C99EC: Boolean;
begin
  Result := True;
end;

procedure TXStretchBrush.Sub_00795CC0(var Value: Single; X, Z: Single);
begin
  Value := 0;
end;

function TXStretchBrush.HeightProc: TXGetLineNodeEvent;
begin
  if Assigned(FField0543) then
    TMethod(Result) := TMethod(FField0543)
  else
    Result := Sub_00795CC0;
end;

procedure TXStretchBrush.Sub_007926D0(var P1: TRenderContextInfo; P2: TXGroup; V: TAffineVector; A, B, C, D: Single);
var
  M: TXGetLineNodeEvent;
  L1C: TOSWMaterial;
  L34, L40, L4C, L58, L64, L70, L7C, L88: TAffineVector;
  L98: TVector;
  R1, R2: TOSWLibMaterial;
  I, J, K: Integer;
  Found: Boolean;
  Arrow: TXArrowBrush;
  GO: TXGameObject;
begin
  if P1.ignoreMaterials then Exit;
  if FMaterialLibrary = nil then Exit;
  if not FField0368 then Exit;
  M := HeightProc;
  Arrow := TXArrowBrush(FArrow);
  if FField0278 then Arrow.FOpacity := FField0274 / FFadeTime * D
  else if FField0277 then Arrow.FOpacity := FField0272 / FFadeInTime * D
  else Arrow.FOpacity := D;
  Arrow.FField0569 := True;
  Arrow.FOnGetHeight := M;
  R1 := FMaterialLibrary.MaterialLibrary.Sub_004F20B4(FDefaultMaterialName);
  L34 := Sub_004A368C(AngleDirection(A + 90), B / 2);
  L40 := Sub_004A368C(AngleDirection(A), C);
  if (P2.FStretchMatIndex < FMaterialLibrary.CountMaterials) and (P2.FStretchMatIndex >= 0) then
    R2 := FMaterialLibrary.MaterialLibrary.Materials.Sub_004F0BE4(P2.FStretchMatIndex)
  else
    R2 := R1;
  if R2 = nil then Exit;
  L1C := R2.Material;
  L1C.Sub_004EF810(P1);
  TOSWStateCache(P1.GLStates).Sub_0088F0F0(2);
  TOSWStateCache(P1.GLStates).Sub_0088F0F0(0);
  TOSWStateCache(P1.GLStates).Sub_0088FB78(6, 7);
  TOSWStateCache(P1.GLStates).Sub_0088FC8C($408, $1602);
  if L1C.LibMaterial <> nil then
    L98 := L1C.LibMaterial.Material.FrontProperties.Diffuse.Color
  else
    L98 := L1C.FrontProperties.Diffuse.Color;
  if FField0278 then L98[3] := L98[3] * FField0274 / FFadeTime * D
  else if FField0277 then L98[3] := L98[3] * FField0272 / FFadeInTime * D
  else L98[3] := L98[3] * D;
  glColor4fv(@L98);
  repeat
    for I := 0 to 9 do
    begin
      L64 := Sub_004A2504(V, L34);
      L64 := Sub_004A2338(L64, Sub_004A368C(L34, I * 2 / 10));
      L70 := Sub_004A2338(L64, Sub_004A368C(L34, 0.2));
      M(L64[0], L64[1], -L64[2]);
      M(L70[0], L70[1], -L70[2]);
      glBegin(5);
      glNormal3fv(@YVector);
      xglTexCoord2f((I + 1) / 10, 0);
      glVertex3fv(@L70);
      xglTexCoord2f(I / 10, 0);
      glVertex3fv(@L64);
      for J := 0 to 9 do
      begin
        L7C := Sub_004A2338(L70, Sub_004A368C(L40, 0.1));
        L88 := Sub_004A2338(L64, Sub_004A368C(L40, 0.1));
        M(L7C[0], L7C[1], -L7C[2]);
        M(L88[0], L88[1], -L88[2]);
        xglTexCoord2f((I + 1) / 10, (J + 1) / 10);
        glVertex3fv(@L7C);
        xglTexCoord2f(I / 10, (J + 1) / 10);
        glVertex3fv(@L88);
        L64 := L88;
        L70 := L7C;
      end;
      glEnd;
    end;
  until not L1C.Sub_004EFAFC(P1);
  if FDrawBorder then
  begin
    TOSWLineBase(FBorder).Sub_00877478(P1);
    TOSWStateCache(P1.GLStates).Sub_0088EF90(2);
    TOSWStateCache(P1.GLStates).Sub_0088FB78(6, 7);
    L98 := TOSWLineBase(FBorder).LineColor.Color;
    if FField0278 then L98[3] := L98[3] * FField0274 / FFadeTime * D
    else if FField0277 then L98[3] := L98[3] * FField0272 / FFadeInTime * D
    else L98[3] := L98[3] * D;
    glColor4fv(@L98);
    glBegin(3);
    L64 := Sub_004A2504(V, L34);
    { PORT: the native code reuses the loop counter after the loop above (10) }
    L64 := Sub_004A2338(L64, Sub_004A368C(L34, 10 * 2 / 10));
    M(L64[0], L64[1], -L64[2]);
    L70 := L64;
    for I := 0 to 9 do
    begin
      glVertex3fv(@L70);
      L70 := Sub_004A2504(L70, Sub_004A368C(L34, 0.2));
      M(L70[0], L70[1], -L70[2]);
    end;
    for J := 0 to 9 do
    begin
      glVertex3fv(@L70);
      L70 := Sub_004A2338(L70, Sub_004A368C(L40, 0.1));
      M(L70[0], L70[1], -L70[2]);
    end;
    for I := 0 to 9 do
    begin
      glVertex3fv(@L70);
      L70 := Sub_004A2338(L70, Sub_004A368C(L34, 0.2));
      M(L70[0], L70[1], -L70[2]);
    end;
    for J := 0 to 9 do
    begin
      glVertex3fv(@L70);
      L70 := Sub_004A2504(L70, Sub_004A368C(L40, 0.1));
      M(L70[0], L70[1], -L70[2]);
    end;
    glVertex3fv(@L64);
    glEnd;
    TOSWLineBase(FBorder).Sub_00877624(P1);
  end;
  if not Arrow.Visible then Exit;
  if FField0278 then Arrow.FOpacity := FField0274 / FFadeTime * D
  else if FField0277 then Arrow.FOpacity := FField0272 / FFadeInTime * D
  else Arrow.FOpacity := D;
  Arrow.FField0569 := True;
  if (FArrowTestWidth <= 0) or (FArrowTestHeight <= 0) then
    Arrow.SetMaterialName(FField0494)
  else
  begin
    Found := False;
    P2.Sub_007BDF6C(V[0], V[2], FArrowTestWidth, FArrowTestHeight);
    for K := 0 to P2.Sub_007BDF54 - 1 do
    begin
      GO := TXGameObject(P2.Sub_007BDF28(K));
      if (GO is TXGameObject) and (GO.FGroup <> nil) and
        TXPlayer(P2.GetPlayer).Sub_0078EBD8(TXPlayer(GO.FOwnerPlayer)) then
      begin
        Found := True;
        Break;
      end;
    end;
    if Found then Arrow.SetMaterialName(FField0117) else Arrow.SetMaterialName(FField0494);
  end;
  L58 := Sub_004A368C(AngleDirection(A + 180), FArrowOffset);
  L4C := Sub_004A368C(AngleDirection(A + 180), FArrowLength + FArrowOffset);
  Arrow.FStartPoint.Sub_00890D00(Sub_004A2338(V, L58));
  Arrow.FEndPoint.Sub_00890D00(Sub_004A2338(V, L4C));
  Arrow.Sub_004C9A0C(P1);
end;

function TXStretchBrush.Sub_GetQuad(G: TXGroup; J: Integer): TXCastleWallCell;
var GO: TXGameObject;
begin
  { native chain: game object J of the group -> its +CC object -> +164 / +160 / +15C }
  GO := G.Sub_007B1D58(J);
  if FField0985 then
    Result := TXCastleWallCell(TXTrackPoint(GO.FField0495).F164)
  else if TXTrackPoint(GO.FField0495).F160 <> nil then
    Result := TXCastleWallCell(TXTrackPoint(GO.FField0495).F160)
  else
    Result := TXCastleWallCell(TXTrackPoint(GO.FField0495).F15C);
end;

procedure TXStretchBrush.Sub_004C9A0C(var P1: TRenderContextInfo);
var
  O: TOSWLibMaterial;
  M: TXGetLineNodeEvent;
  J, K, L: Integer;
  L1C: TOSWMaterial;
  L20: TOSWLibMaterial;
  B: Boolean;
  S28, S2C, S30: Single;
  N34, Cnt: Integer;
  V48, V54, V60, V6C, V78, V84, V90, V9C: TAffineVector;
  VCC: TAffineVector;
  C4: TVector;
  I, C, JJ: Integer;
  Q: TXCastleWallCell;
  GI: TXStretchGroupInfo;
  Arrow, TArrow: TXArrowBrush;
  GO: TXGameObject;

  procedure Sub_DrawQuad;
  begin
    VCC := Q.Field_10;
    glBegin(5);
    glNormal3fv(@YVector);
    V78 := Sub_004A2338(Q.Field_10, Sub_004A368C(Q.Field_1C.Sub_0074B74C, Q.FWall.FCellWidth * 0.5));
    V78 := Sub_004A2504(V78, Sub_004A368C(Q.Field_1C.Sub_0074B764, Q.FWall.FCellHeight * 0.5));
    V84 := Sub_004A2504(V78, Sub_004A368C(Q.Field_1C.Sub_0074B764, Q.FWall.FCellHeight));
    V90 := Sub_004A2504(V84, Sub_004A368C(Q.Field_1C.Sub_0074B74C, Q.FWall.FCellWidth));
    V9C := Sub_004A2338(V90, Sub_004A368C(Q.Field_1C.Sub_0074B764, Q.FWall.FCellHeight));
    if GI.Member1033 then
    begin
      V78[1] := GI.Member1261;
      V84[1] := GI.Member1261;
      V90[1] := GI.Member1261;
      V9C[1] := GI.Member1261;
    end
    else
    begin
      M(V78[0], V78[1], -V78[2]);
      M(V84[0], V84[1], -V84[2]);
      M(V90[0], V90[1], -V90[2]);
      M(V9C[0], V9C[1], -V9C[2]);
    end;
    xglTexCoord2f(0, 1); glVertex3fv(@V84);
    xglTexCoord2f(0, 0); glVertex3fv(@V78);
    xglTexCoord2f(1, 1); glVertex3fv(@V90);
    xglTexCoord2f(1, 0); glVertex3fv(@V9C);
    glEnd;
  end;

begin
  if P1.ignoreMaterials then Exit;
  if FMaterialLibrary = nil then Exit;
  if not FField0368 then Exit;
  M := HeightProc;
  Arrow := TXArrowBrush(FArrow);
  TArrow := TXArrowBrush(FField0844);
  if not FField0846 then
  begin
    if FField0278 then Arrow.FOpacity := FField0274 / FFadeTime
    else if FField0277 then Arrow.FOpacity := FField0272 / FFadeInTime;
    Arrow.FField0569 := FField0278;
    Arrow.FOnGetHeight := M;
    L20 := FMaterialLibrary.MaterialLibrary.Sub_004F20B4(FDefaultMaterialName);
    for I := 0 to FField0364.Count - 1 do
    begin
      GI := FField0364.Sub_0079AC88(I);
      V48 := Sub_004A368C(GI.Direction, GI.Width / 2);
      V54 := Sub_004A368C(GI.Across, GI.Depth);
      if (GI.FGroup.FStretchMatIndex < FMaterialLibrary.CountMaterials) and (GI.FGroup.FStretchMatIndex >= 0) then
        O := FMaterialLibrary.MaterialLibrary.Materials.Sub_004F0BE4(GI.FGroup.FStretchMatIndex)
      else
        O := L20;
      if O <> nil then
      begin
        L1C := O.Material;
        L1C.Sub_004EF810(P1);
        Cnt := GI.Columns;
        C := GI.Rows;
        if FField0278 or FField0277 then
        begin
          TOSWStateCache(P1.GLStates).Sub_0088F0F0(2);
          TOSWStateCache(P1.GLStates).Sub_0088F0F0(0);
          TOSWStateCache(P1.GLStates).Sub_0088FB78(6, 7);
          TOSWStateCache(P1.GLStates).Sub_0088FC8C($408, $1602);
          if L1C.LibMaterial <> nil then C4 := L1C.LibMaterial.Material.FrontProperties.Diffuse.Color
          else C4 := L1C.FrontProperties.Diffuse.Color;
          if FField0278 then C4[3] := C4[3] * FField0274 / FFadeTime else C4[3] := C4[3] * FField0272 / FFadeInTime;
          glColor4fv(@C4);
        end;
        repeat
          if GI.Member1263 then
          begin
            for J := 0 to GI.FGroup.CountGameObjects - 1 do
            begin
              Q := Sub_GetQuad(GI.FGroup, J);
              if Q <> nil then Sub_DrawQuad;
            end;
          end
          else
          begin
            if FField0982 then glBegin(4);
            for K := 0 to Cnt - 1 do
            begin
              V78 := Sub_004A2504(GI.Target, V48);
              V78 := Sub_004A2338(V78, Sub_004A368C(V48, K * 2 / Cnt));
              V84 := Sub_004A2338(V78, Sub_004A368C(V48, 2 / Cnt));
              if GI.Member1033 then
              begin
                V78[1] := GI.Member1261;
                V84[1] := GI.Member1261;
              end
              else
              begin
                M(V78[0], V78[1], -V78[2]);
                M(V84[0], V84[1], -V84[2]);
              end;
              if not FField0982 then glBegin(5);
              glNormal3fv(@YVector);
              if not FField0982 then
              begin
                xglTexCoord2f((K + 1) / Cnt, 0); glVertex3fv(@V84);
                xglTexCoord2f(K / Cnt, 0); glVertex3fv(@V78);
              end;
              for L := 0 to C - 1 do
              begin
                V90 := Sub_004A2338(V84, Sub_004A368C(V54, 1 / C));
                V9C := Sub_004A2338(V78, Sub_004A368C(V54, 1 / C));
                if GI.Member1033 then
                begin
                  V90[1] := GI.Member1261;
                  V9C[1] := GI.Member1261;
                end
                else
                begin
                  M(V90[0], V90[1], -V90[2]);
                  M(V9C[0], V9C[1], -V9C[2]);
                end;
                if not FField0982 then
                begin
                  xglTexCoord2f((K + 1) / Cnt, (L + 1) / C); glVertex3fv(@V90);
                  xglTexCoord2f(K / Cnt, (L + 1) / C); glVertex3fv(@V9C);
                end
                else if GI.Occupied[L][K] then
                begin
                  xglTexCoord2f((K + 1) / Cnt, L / C); glVertex3fv(@V84);
                  xglTexCoord2f((K + 1) / Cnt, (L + 1) / C); glVertex3fv(@V90);
                  xglTexCoord2f(K / Cnt, L / C); glVertex3fv(@V78);
                  xglTexCoord2f(K / Cnt, (L + 1) / C); glVertex3fv(@V9C);
                  xglTexCoord2f((K + 1) / Cnt, (L + 1) / C); glVertex3fv(@V90);
                  xglTexCoord2f(K / Cnt, L / C); glVertex3fv(@V78);
                end;
                V78 := V9C;
                V84 := V90;
              end;
              if not FField0982 then glEnd;
            end;
            if FField0982 then glEnd;
          end;
        until not L1C.Sub_004EFAFC(P1);
        if FField0972 <> nil then
        begin
          FField0972.Material.Sub_004EF810(P1);
          if FField0278 or FField0277 then
          begin
            TOSWStateCache(P1.GLStates).Sub_0088F0F0(2);
            TOSWStateCache(P1.GLStates).Sub_0088F0F0(0);
            TOSWStateCache(P1.GLStates).Sub_0088FB78(6, 7);
            TOSWStateCache(P1.GLStates).Sub_0088FC8C($408, $1602);
            if FField0972.Material.LibMaterial <> nil then
              C4 := FField0972.Material.LibMaterial.Material.FrontProperties.Diffuse.Color
            else
              C4 := FField0972.Material.FrontProperties.Diffuse.Color;
            if FField0278 then C4[3] := C4[3] * FField0274 / FFadeTime else C4[3] := C4[3] * FField0272 / FFadeInTime;
            glColor4fv(@C4);
          end;
          repeat
            if GI.Member1263 then
            begin
              for J := 0 to GI.FGroup.CountGameObjects - 1 do
              begin
                Q := Sub_GetQuad(GI.FGroup, J);
                if Q <> nil then Sub_DrawQuad;
              end;
            end
            else
            begin
              if FField0982 then glBegin(4);
              for K := 0 to Cnt - 1 do
              begin
                V78 := Sub_004A2504(GI.Target, V48);
                V78 := Sub_004A2338(V78, Sub_004A368C(V48, K * 2 / Cnt));
                V84 := Sub_004A2338(V78, Sub_004A368C(V48, 2 / Cnt));
                if GI.Member1033 then
                begin
                  V78[1] := GI.Member1261;
                  V84[1] := GI.Member1261;
                end
                else
                begin
                  M(V78[0], V78[1], -V78[2]);
                  M(V84[0], V84[1], -V84[2]);
                end;
                if not FField0982 then glBegin(5);
                glNormal3fv(@YVector);
                if not FField0982 then
                begin
                  xglTexCoord2f(GI.Columns * ((K + 1) / Cnt), 0); glVertex3fv(@V84);
                  xglTexCoord2f(GI.Columns * (K / Cnt), 0); glVertex3fv(@V78);
                end;
                for L := 0 to C - 1 do
                begin
                  V90 := Sub_004A2338(V84, Sub_004A368C(V54, 1 / C));
                  V9C := Sub_004A2338(V78, Sub_004A368C(V54, 1 / C));
                  if GI.Member1033 then
                  begin
                    V90[1] := GI.Member1261;
                    V9C[1] := GI.Member1261;
                  end
                  else
                  begin
                    M(V90[0], V90[1], -V90[2]);
                    M(V9C[0], V9C[1], -V9C[2]);
                  end;
                  if GI.FGroup.FGameObjectsGrid.FHasLocked then
                  begin
                    S2C := 1;
                    S30 := 1;
                  end
                  else
                  begin
                    S2C := GI.Columns;
                    S30 := GI.Rows;
                  end;
                  if not FField0982 then
                  begin
                    xglTexCoord2f((K + 1) / Cnt * S2C, (L + 1) / C * S30); glVertex3fv(@V90);
                    xglTexCoord2f(K / Cnt * S2C, (L + 1) / C * S30); glVertex3fv(@V9C);
                  end
                  else if GI.Occupied[L][K] then
                  begin
                    xglTexCoord2f(1, 0); glVertex3fv(@V84);
                    xglTexCoord2f(0, 0); glVertex3fv(@V78);
                    xglTexCoord2f(1, 1); glVertex3fv(@V90);
                    xglTexCoord2f(0, 1); glVertex3fv(@V9C);
                    xglTexCoord2f(0, 0); glVertex3fv(@V78);
                    xglTexCoord2f(1, 1); glVertex3fv(@V90);
                  end;
                  V78 := V9C;
                  V84 := V90;
                end;
                if not FField0982 then glEnd;
              end;
              if FField0982 then glEnd;
            end;
          until not FField0972.Material.Sub_004EFAFC(P1);
        end;
        if FAddMode and not FField0982 then
        begin
          if FField0278 then Arrow.FOpacity := FField0274 / FFadeTime
          else if FField0277 then Arrow.FOpacity := FField0272 / FFadeInTime;
          Arrow.FField0569 := FField0278 or FField0277;
          Arrow.SetMaterialName(FField0494);
          if GI.Member1033 then
          begin
            V78 := GI.FGroup.FTargetPosition;
            V78[1] := GI.Member1261;
            V84 := GI.Target;
            V84[1] := GI.Member1261;
          end
          else
          begin
            V78 := GI.FGroup.FTargetPosition;
            V78[1] := 0;
            V84 := GI.Target;
            V84[1] := 0;
          end;
          if Sub_004A3264(Sub_004A2504(V78, V84)) > 0.02 then
            Sub_007926D0(P1, GI.FGroup, GI.FGroup.FTargetPosition, GI.FGroup.FAngle,
              GI.FGroup.FGameObjectsGrid.Width * GI.FGroup.FMinX, GI.FGroup.FGameObjectsGrid.Height * GI.FGroup.FMinY, 0.3);
          if GI.FGroup.Sub_007B5424 > 0 then
          begin
            for JJ := 0 to GI.FGroup.Sub_007B5424 - 2 do
            begin
              GI.FGroup.Sub_007B52EC(JJ, VCC);
              GI.FGroup.Sub_007B5364(JJ, S28);
              GI.FGroup.Sub_007B53C0(JJ, N34);
              Sub_007926D0(P1, GI.FGroup, VCC, S28, GI.FGroup.FMinX * N34,
                GI.FGroup.FGameObjectsGrid.Sub_007C2238(N34) * GI.FGroup.FMinY,
                (JJ + 1) * 0.7 / GI.FGroup.Sub_007B5424 + 0.3);
            end;
            if GI.Member1033 then
            begin
              GI.FGroup.Sub_007B52EC(GI.FGroup.Sub_007B5424 - 1, V78);
              V78[1] := GI.Member1261;
              V84 := GI.Target;
              V84[1] := GI.Member1261;
            end
            else
            begin
              GI.FGroup.Sub_007B52EC(GI.FGroup.Sub_007B5424 - 1, V78);
              V78[1] := 0;
              V84 := GI.Target;
              V84[1] := 0;
            end;
            if Sub_004A3264(Sub_004A2504(V78, V84)) > 0.02 then
            begin
              VCC := V78;
              GI.FGroup.Sub_007B5364(GI.FGroup.Sub_007B5424 - 1, S28);
              GI.FGroup.Sub_007B53C0(GI.FGroup.Sub_007B5424 - 1, N34);
              Sub_007926D0(P1, GI.FGroup, VCC, S28, GI.FGroup.FMinX * N34,
                GI.FGroup.FGameObjectsGrid.Sub_007C2238(N34) * GI.FGroup.FMinY, 1);
            end;
          end;
        end;
        if FDrawBorder and not GI.Member1263 and not FField0982 then
        begin
          TOSWLineBase(FBorder).Sub_00877478(P1);
          if FField0278 or FField0277 then
          begin
            TOSWStateCache(P1.GLStates).Sub_0088EF90(2);
            TOSWStateCache(P1.GLStates).Sub_0088FB78(6, 7);
            C4 := TOSWLineBase(FBorder).LineColor.Color;
            if FField0278 then C4[3] := C4[3] * FField0274 / FFadeTime else C4[3] := C4[3] * FField0272 / FFadeInTime;
            glColor4fv(@C4);
          end;
          glBegin(3);
          V78 := Sub_004A2504(GI.Target, V48);
          { the original uses the counter of the column loops above, one step past their end: Cnt (0x795265) }
          V78 := Sub_004A2338(V78, Sub_004A368C(V48, Cnt * 2 / Cnt));
          if GI.Member1033 then V78[1] := GI.Member1261 else M(V78[0], V78[1], -V78[2]);
          V84 := V78;
          for JJ := 0 to Cnt - 1 do
          begin
            glVertex3fv(@V84);
            V84 := Sub_004A2504(V84, Sub_004A368C(V48, 2 / Cnt));
            if GI.Member1033 then V84[1] := GI.Member1261 else M(V84[0], V84[1], -V84[2]);
          end;
          for JJ := 0 to C - 1 do
          begin
            glVertex3fv(@V84);
            V84 := Sub_004A2338(V84, Sub_004A368C(V54, 1 / C));
            if GI.Member1033 then V84[1] := GI.Member1261 else M(V84[0], V84[1], -V84[2]);
          end;
          for K := 0 to Cnt - 1 do
          begin
            glVertex3fv(@V84);
            V84 := Sub_004A2338(V84, Sub_004A368C(V48, 2 / Cnt));
            if GI.Member1033 then V84[1] := GI.Member1261 else M(V84[0], V84[1], -V84[2]);
          end;
          for JJ := 0 to C - 1 do
          begin
            glVertex3fv(@V84);
            V84 := Sub_004A2504(V84, Sub_004A368C(V54, 1 / C));
            if GI.Member1033 then V84[1] := GI.Member1261 else M(V84[0], V84[1], -V84[2]);
          end;
          glVertex3fv(@V78);
          glEnd;
          TOSWLineBase(FBorder).Sub_00877624(P1);
        end;
        if Arrow.Visible and not GI.Member1263 then
        begin
          if FField0278 then Arrow.FOpacity := FField0274 / FFadeTime
          else if FField0277 then Arrow.FOpacity := FField0272 / FFadeInTime;
          Arrow.FField0569 := FField0278 or FField0277;
          if (FArrowTestWidth <= 0) or (FArrowTestHeight <= 0) then
            Arrow.SetMaterialName(FField0494)
          else
          begin
            B := False;
            GI.FGroup.Sub_007BDF6C(GI.Target[0], GI.Target[2], FArrowTestWidth, FArrowTestHeight);
            for J := 0 to GI.FGroup.Sub_007BDF54 - 1 do
            begin
              GO := TXGameObject(GI.FGroup.Sub_007BDF28(J));
              if (GO is TXGameObject) and (GO.FGroup <> nil) and TXPlayer(GI.FGroup.GetPlayer).Sub_0078EBD8(TXPlayer(GO.FOwnerPlayer)) then
              begin
                B := True;
                Break;
              end;
            end;
            if B then Arrow.SetMaterialName(FField0117) else Arrow.SetMaterialName(FField0494);
          end;
          V6C := Sub_004A368C(GI.Across, -FArrowOffset);
          V60 := Sub_004A368C(GI.Across, -(FArrowLength + FArrowOffset));
          Arrow.FStartPoint.Sub_00890D00(Sub_004A2338(GI.Target, V6C));
          Arrow.FEndPoint.Sub_00890D00(Sub_004A2338(GI.Target, V60));
          Arrow.FField0291 := GI.Member1033;
          Arrow.FField0239 := GI.Member1261;
          Arrow.Sub_004C9A0C(P1);
        end;
      end;
    end;
  end
  else
  begin
    TArrow.FOnGetHeight := M;
    if FField0278 then TArrow.FOpacity := FField0274 / FFadeTime
    else if FField0277 then TArrow.FOpacity := FField0272 / FFadeInTime;
    TArrow.FField0569 := FField0278 or FField0277;
    for I := 0 to FField0364.Count - 1 do
    begin
      V60 := Sub_00510528(FField0364.Sub_0079AC88(I).Position, FField0364.Sub_0079AC88(I).Target);
      B := True;
      if FMinTargetAngle > 0 then
        for J := 0 to I - 1 do
          if Sub_004A6520(Sub_004A67B8(Sub_004A3528(V60, Sub_00510528(FField0364.Sub_0079AC88(J).Position,
            FField0364.Sub_0079AC88(J).Target)))) < FMinTargetAngle then
          begin
            B := False;
            Break;
          end;
      if B then
      begin
        V6C := Sub_004A368C(V60, -FTargetArrowOffset);
        V60 := Sub_004A368C(V60, -(FTargetArrowLength + FTargetArrowOffset));
        TArrow.FStartPoint.Sub_00890D00(Sub_004A2338(FField0364.Sub_0079AC88(I).Target, V60));
        TArrow.FEndPoint.Sub_00890D00(Sub_004A2338(FField0364.Sub_0079AC88(I).Target, V6C));
        TArrow.Sub_004C9A0C(P1);
      end;
    end;
  end;
end;

procedure TXStretchBrush.Sub_00795CCC(B: Boolean);
begin
  if not B and FVisible and not FField0278 and (FFadeTime > 0) then
  begin
    FField0274 := FFadeTime;
    FField0278 := True;
  end
  else
  begin
    Visible := False;
    FField0278 := False;
  end;
end;

procedure TXStretchBrush.Sub_00795D20;
begin
  Visible := True;
  FField0278 := False;
  if not FFadeIn then Exit;
  if FFadeInTime <= 0.0 then Exit;
  FField0277 := True;
  FField0272 := 0;
end;

procedure TXStretchBrush.Sub_00795D64(V: Single);
begin
  FFadeTime := V;
  if FFadeTime < 0 then FFadeTime := 0;
  if (FFadeTime <= 0) and FField0278 then
  begin
    FField0278 := False;
    Visible := False;
  end;
end;

procedure TXStretchBrush.Sub_00795DC0(V: Single);
begin
  FFadeInTime := V;
  if FFadeInTime < 0 then FFadeInTime := 0;
  if (FField0272 > FFadeInTime) and FField0277 then
  begin
    FField0272 := 0;
    FField0277 := False;
  end;
end;

procedure Sub_00795E18(A: TXStretchBrush; B: TXStretchGroupCollection);
begin
  if (B <> nil) and B.Completed then
  begin
    B.Sub_0079B074;
    A.FField0364.Sub_0079ACA8(B.Infos);
    A.FField0368 := B.Completed;
    A.FField0985 := B.FField0985;
    Exit;
  end;
  A.FField0368 := False;
  A.FField0364.Clean;
end;

procedure TXStretchBrush.Sub_00795E68(V: Boolean);
begin
  if V <> FDrawBorder then
    FDrawBorder := V;
end;

procedure TXStretchBrush.Sub_00795E78(A: Boolean);
begin
  FArrow.Visible := A;
end;

procedure TXStretchBrush.Sub_00795E84(P: TXMaterialLibraryInterface);
begin
  FMaterialLibrary := P;
  TXArrowBrush(FArrow).SetMaterialLibrary(FMaterialLibrary);
  TXArrowBrush(FField0844).SetMaterialLibrary(FMaterialLibrary);
  if FMaterialLibrary <> nil then
    FField0972 := FMaterialLibrary.Sub_00870B20(FField0973)
  else
    FField0972 := nil;
end;

procedure TXStretchBrush.Sub_00795EDC(const S: String);
var O: TXMaterialLibraryInterface;
begin
  if not SameText(FField0973, S) then
  begin
    FField0973 := S;
    O := FMaterialLibrary;
    if O <> nil then
      FField0972 := O.Sub_00870B20(FField0973)
    else
      FField0972 := nil;
  end;
end;

{ ---- TXStretchLogicLine ---- }

constructor TXStretchLogicLine.Create;
begin
  inherited Create;
  StartPoint := NullVector;
  EndPoint := NullVector;
  Angle := 0;
  Member1064 := 8.0;
end;

procedure TXStretchLogicLine.Sub_00795F9C(Flag: Boolean);
var I, J: Integer; P: TXGroup; L: TXStretchGroupCollection; V1, V2: TAffineVector;
begin
  L := Member0061;
  L.Completed := False;
  for I := 0 to L.Sub_0079AF6C - 1 do
  begin
    P := Member0061.Sub_0079AF38(I);
    V1 := LineProject(P.FPosition, StartPoint, LineDirection);
    V2 := Sub_004A2504(V1, StartPoint);
    P.FTagFloat := Sub_004A29D0(V2, LineDirection);
  end;
  for I := 0 to Member0061.Sub_0079AF6C - 2 do
    for J := I + 1 to Member0061.Sub_0079AF6C - 1 do
      if (not Flag or (Member0061.Sub_0079AF38(I).Fpriority = Member0061.Sub_0079AF38(J).Fpriority)) and
        (Member0061.Sub_0079AF38(I).FTagFloat > Member0061.Sub_0079AF38(J).FTagFloat) then
        Member0061.Sub_0079AF04(I, J);
end;

function TXStretchLogicLine.Sub_007960AC(N: Integer; var Moved: Boolean): Boolean;
var
  L8, LC: Single;
  I: Integer;
  D14: Single;
  P, Q, Best: TAffineVector;
  Item, Other: TXGroup;
  R: Byte;
begin
  Result := False;
  Moved := False;
  if N > 0 then
  begin
    Item := Member0061.Sub_0079AF38(N - 1);
    L8 := Sub_00791F04(Item, 0) / 2 + FMinDistance;
    P := Sub_004A2338(Item.FField0822, Sub_004A368C(LineDirection, L8));
  end
  else
    P := StartPoint;
  Item := Member0061.Sub_0079AF38(N);
  L8 := Sub_00791F04(Item, 0);
  P := Sub_004A2338(P, Sub_004A368C(LineDirection, L8 / 2));
  Q := P;
  R := Sub_007970D8(Item, P, LineDirection, 0.001, P);
  D14 := Sub_005103E0(P, Q);
  if (R = 1) and (Sub_004A29D0(LineDirection, Sub_004A2504(P, StartPoint)) < 1E-6) then
    Exit;
  if (R = 1) or (D14 > Member1064) then
    if N > 0 then
    begin
      Moved := True;
      Best := StartPoint;
      if N > 0 then
        for I := 0 to N - 1 do
        begin
          Other := Member0061.Sub_0079AF38(I);
          LC := Sub_00791F28(Other) + FMinDistance;
          P := Sub_004A2338(Other.FField0822, Sub_004A368C(Across, LC));
          if Sub_004A29D0(Across, Sub_004A2504(P, Best)) > 0 then
            Best := P;
        end;
      P := LineProject(Best, StartPoint, Across);
      P := Sub_004A2338(P, Sub_004A368C(LineDirection, L8 / 2));
      Q := P;
      R := Sub_007970D8(Item, P, LineDirection, 0.001, P);
      D14 := Sub_005103E0(P, Q);
      if (R = 1) or (D14 > Member1064) then
        Exit;
    end;
  Item.FField0822 := P;
  Result := True;
end;

procedure TXStretchLogicLine.Process(G: TXStretchGroupCollection);
var N, Last: Integer; St: Byte; Flag: Boolean; A, Cr, Best, Cand: TAffineVector; I: Integer; It: TXGroup; R: Byte;
begin
  for I := 0 to G.Sub_0079AF6C - 1 do G.Sub_0079AF38(I).FPositionChanged := True;
  Member0061 := G;
  Member0061.Completed := False;
  Member1103 := 0;
  for I := Member0061.Sub_0079AF6C - 1 downto 0 do
  begin
    It := Member0061.Sub_0079AF38(I);
    if It.CountGameObjects <= 0 then Member0061.Sub_0079AEBC(I);
  end;
  N := Member0061.Sub_0079AF6C - 1;
  if N < 0 then Exit;
  LineDirection := Sub_004A2504(EndPoint, StartPoint);
  LineDirection[1] := 0;
  LineLength := Sub_004A31FC(LineDirection);
  if LineLength < 1E-6 then
  begin
    Sub_004A2188(LineDirection, 0, 0, 1);
    LineLength := 1;
  end
  else
    Sub_004A35D4(LineDirection, 1 / LineLength);
  Across := Sub_004A3C30(LineDirection, -Pi / 2);
  Sub_004A2188(A, 0, 0, 1);
  Angle := Sub_004A6520(Sub_004A67B8(Sub_004A3528(A, Across)));
  Cr := Sub_004A2A60(Across, A);
  if Cr[1] >= 0 then Angle := 360 - Angle;
  if (FField0305 = nil) or (FField0305 is TXStretchLogicLine) then
    Sub_00795F9C(False)
  else
    Sub_00795F9C(True);
  Last := 0;
  for I := 0 to N do
  begin
    It := Member0061.Sub_0079AF38(I);
    Sub_00791DE8(It);
    It.FField0821 := LineDirection;
    if not Sub_007960AC(I, Flag) then Exit;
    if Flag then
    begin
      if I - 1 < Last then Exit;
      St := 0;
      while True do
      begin
        R := Sub_00796BD8(Last, I - 1, Last);
        if R = 3 then Break;
        if R = 1 then
        begin
          if St = 2 then Exit;
          Break;
        end;
        St := R;
      end;
      Sub_007967F4(Last, I - 1);
      Last := I;
    end;
  end;
  St := 0;
  while True do
  begin
    R := Sub_00796BD8(Last, N, Last);
    if R = 3 then Break;
    if R = 1 then
    begin
      if St = 2 then Exit;
      Break;
    end;
    St := R;
  end;
  Sub_007967F4(Last, N);
  Best := StartPoint;
  for I := 0 to N do
  begin
    It := Member0061.Sub_0079AF38(I);
    It.FField0820 := Angle;
    Cand := Sub_004A2338(It.FField0822, Sub_004A368C(Across, Sub_00791F28(It) + FMinDistance));
    if Sub_004A29D0(Across, Sub_004A2504(Cand, Best)) > 0 then Best := Cand;
  end;
  Cand := LineProject(Best, StartPoint, Across);
  Cand := Sub_004A2504(Cand, StartPoint);
  Member1103 := Sub_004A3264(Cand);
  if Member1103 > 1E-6 then Member1103 := Sqrt(Member1103);
  for I := 0 to G.Sub_0079AF6C - 1 do
    PByte(@G.Sub_0079AF38(I).FField0825)^ := Byte(G.Member0004);
  Member0061.Completed := True;
end;

procedure TXStretchLogicLine.Sub_007967F4(A, B: Integer);
var
  Item, Other: TXGroup;
  I, J, K, N: Integer;
  Sum, Len, Rest, W: Single;
  Flag: Boolean;
  P, D: TAffineVector;
begin
  for I := A to B do
  begin
    Item := Member0061.Sub_0079AF38(I);
    if Sub_004A29D0(Sub_004A2504(EndPoint, StartPoint), Sub_004A2504(EndPoint, Item.FField0822)) < 0 then Continue;
    Flag := True;
    J := I + 1;
    while J <= B do
    begin
      Other := Member0061.Sub_0079AF38(J);
      if Sub_00796FE4(Item, Item.FField0822, Other.FField0822, LineDirection, D) then
      begin
        Flag := False;
        Break;
      end;
      Inc(J);
    end;
    if Flag then
    begin
      D := LineProject(Item.FField0822, StartPoint, LineDirection);
      D := Sub_004A2504(Item.FField0822, D);
      Sub_00796FE4(Item, Item.FField0822, Sub_004A2338(EndPoint, D), LineDirection, D);
      J := B;
    end
    else
      Dec(J);
    Sum := 0;
    for K := I to J do
    begin
      Other := Member0061.Sub_0079AF38(K);
      Sum := Sum + Sub_00791F04(Other, 0);
    end;
    Sum := Sum + (J - I) * FMinDistance;
    Len := Sub_004A31FC(Sub_004A2504(D, Item.FField0822));
    Rest := Len - Sum;
    if Rest <= 0 then Continue;
    Flag := True;
    while Flag do
    begin
      Flag := False;
      for K := I to J do
      begin
        Other := Member0061.Sub_0079AF38(K);
        if (Rest + 1E-6 >= Other.FMinX) and Sub_00791EA4(Other) then
        begin
          Inc(Other.FField0819);
          Flag := True;
          Rest := Rest - Other.FMinX;
        end;
      end;
    end;
    if J > I then
    begin
      Rest := Rest / (J - I) + FMinDistance;
      W := KeepExt(Sub_00791F04(Item, 0)) / 2 + Sub_00791F04(Member0061.Sub_0079AF38(I + 1), 0) / 2;
      N := I + 1;
      P := Sub_004A2338(Item.FField0822, Sub_004A368C(LineDirection, W + Rest));
      for K := N to J do
      begin
        Other := Member0061.Sub_0079AF38(K);
        Other.FField0822 := P;
        if K < B then
          W := KeepExt(Sub_00791F04(Other, 0)) / 2 + Sub_00791F04(Member0061.Sub_0079AF38(K + 1), 0) / 2;
        P := Sub_004A2338(P, Sub_004A368C(LineDirection, W + Rest));
      end;
    end;
  end;
end;

function TXStretchLogicLine.Sub_00796BD8(A, B, I: Integer): Byte;
var
  W: Single;
  Flag: Boolean;
  Old, P, Q: TAffineVector;
  Item: TXGroup;
begin
  Result := 3;
  if I > B then Exit;
  if I > A then
  begin
    Item := Member0061.Sub_0079AF38(I - 1);
    W := KeepExt(Sub_00791F04(Item, 0)) / 2 + FMinDistance;
    P := Sub_004A2338(Item.FField0822, Sub_004A368C(LineDirection, W));
    W := Sub_00791F04(Member0061.Sub_0079AF38(I), 0) / 2;
    P := Sub_004A2338(P, Sub_004A368C(LineDirection, W));
  end
  else
    P := Member0061.Sub_0079AF38(I).FField0822;
  Item := Member0061.Sub_0079AF38(I);
  W := Sub_00791F04(Item, 0);
  Sub_007970D8(Item, P, LineDirection, 0.001, P);
  if Sub_004A29D0(LineDirection, Sub_004A2504(Sub_004A2338(P, Sub_004A368C(LineDirection, W / 2)), EndPoint)) > 0 then
  begin
    Result := 1;
    Exit;
  end;
  Old := Item.FField0822;
  Flag := Sub_00791EA4(Item);
  if Flag then
  begin
    W := Sub_00791F04(Item, 1);
    P := Sub_004A2338(P, Sub_004A368C(LineDirection, Item.FMinX / 2));
    if Sub_007970D8(Item, P, LineDirection, 0.001, Q) <> 0 then
    begin
      if I > A then P := Q else Flag := False;
    end
    else
      Flag := True;
    if Sub_004A29D0(LineDirection, Sub_004A2504(Sub_004A2338(Q, Sub_004A368C(LineDirection, W / 2)), EndPoint)) > 0 then
    begin
      Result := 1;
      Exit;
    end;
    if Flag then Inc(Item.FField0819);
  end;
  Item.FField0822 := P;
  Result := Sub_00796BD8(A, B, I + 1);
  if Result = 0 then Exit;
  if Result = 3 then
  begin
    if Sub_00791EA4(Item) then
      if I = A then
      begin
        if Flag then Result := 0;
      end
      else
        Result := 0;
  end
  else if Result = 1 then
  begin
    if Flag then Dec(Item.FField0819);
    Item.FField0822 := Old;
  end
  else
    Item.FField0822 := P;
end;

function TXStretchLogicLine.Sub_00796FE4(P: TXGroup; const V, A, B: TAffineVector; var O: TAffineVector): Boolean;
var
  Len: Single;
  H, D: TAffineVector;

  { native 0x796F18: clamps O to the bounds of the group collection }
  procedure Sub_00796F18;
  begin
    if Member0061.FField0824 then
    begin
      if O[0] < Member0061.Member1139[0] then O[0] := Member0061.Member1139[0];
      if O[2] < Member0061.Member1139[2] then O[2] := Member0061.Member1139[2];
      if O[0] > Member0061.Member1138[0] then O[0] := Member0061.Member1138[0];
      if O[2] > Member0061.Member1138[2] then O[2] := Member0061.Member1138[2];
    end;
  end;

begin
  D := Sub_004A2504(A, V);
  Len := Sub_004A3264(D);
  if 1E-5 < Len then
    Len := Sqrt(Len)
  else
  begin
    Result := False;
    O := V;
    Exit;
  end;
  Result := P.FCollisionInterface.Sub_0084B714(V, B, Len, O, H) <> 0;
  if not Result then
  begin
    D := Sub_004A2338(V, Sub_004A368C(B, Len));
    O := D;
  end;
  Sub_00796F18;
end;

function TXStretchLogicLine.Sub_007970D8(P: TXGroup; V1, V2: TAffineVector; A: Single; var R: TAffineVector): Byte;
var C: Byte; R1, R2, L: TAffineVector;
begin
  R := V1;
  L := V1;
  Result := 0;
  repeat
    C := P.FCollisionInterface.Sub_0084B714(L, V2, A, R1, R2);
    if C = 1 then
    begin
      R := R1;
      Result := 1;
      Break;
    end
    else if C = 2 then
    begin
      Result := 2;
      L := Sub_004A2338(R2, Sub_004A368C(V2, 0.005));
    end
    else
      R := L;
  until C = 0;
  if Member0061.FField0824 then
  begin
    if R[0] < Member0061.Member1139[0] then begin R[0] := Member0061.Member1139[0]; Result := 1; end;
    if R[2] < Member0061.Member1139[2] then begin R[2] := Member0061.Member1139[2]; Result := 1; end;
    if R[0] > Member0061.Member1138[0] then begin R[0] := Member0061.Member1138[0]; Result := 1; end;
    if R[2] > Member0061.Member1138[2] then begin R[2] := Member0061.Member1138[2]; Result := 1; end;
  end;
end;

{ ---- helpers for the owner chain of a group collection (owner: the player) ---- }

function Sub_GridDensity(L: TXStretchGroupCollection): Byte;
begin
  { native chain: Owner (player) +04 -> +34 -> +5C -> byte at +14 }
  Result := TXProject(TXPlayer(L.Owner).FPlayers.FProject).FMap.Member0046;
end;

{ ---- TXFormationLogicPoint ---- }

procedure TXFormationLogicPoint.Sub_0079D4D8;
var
  Sum, Ang, HW, HH, Dist1, Dist2: Single;
  P: TXPathCell;
  W, H, Cnt: Integer;
  A, B, C, D, E, F: TAffineVector;
  I: Integer;
  O: TXGroup;
begin
  W := TXWorld(FCollisionInterface.FWorld).FWidth;
  H := TXWorld(FCollisionInterface.FWorld).FHeight;
  HW := W / Sqrt(Sub_GridDensity(FGroups));
  HH := H / Sqrt(Sub_GridDensity(FGroups));
  if Sub_0050FBB4(FPosition[0], -HW / 2, HW / 2) and
    Sub_0050FBB4(FPosition[2], -HH / 2, HH / 2) then
  begin
    Sub_004A6AA0(2 * FPosition[2]);
    Sub_004A6AA0(2 * FPosition[0]);
    Sub_004A21B4(C, NullVector);
    Sub_004A21B4(A, NullVector);
    Sum := 0;
    Cnt := 0;
    for I := 0 to FGroups.Sub_0079AF6C - 1 do
    begin
      O := FGroups.Sub_0079AF38(I);
      Sub_00791DE8(O);
      O.FField0819 := O.FGameObjectsGrid.Width;
      Ang := Sub_004A6520(Sub_004A67B8(Sub_004A3528(ZVector, O.FTargetDirection)));
      B := Sub_004A2A60(O.FTargetDirection, ZVector);
      if B[1] >= 0 then Ang := 360 - Ang;
      Sum := Sum + Ang;
      O.FField0822 := O.Sub_007B4F58(FGroups.Member0004);
      Sub_004A23F8(C, O.FField0822);
      Sub_004A23F8(A, O.FTargetDirection);
      Inc(Cnt);
    end;
    Sum := Sum / Cnt;
    Sub_004A6530(Sum);
    if Sub_004A31FC(A) > 1e-6 then Sub_004A328C(A) else A := XVector;
    Sub_004A35D4(C, 1 / Cnt);
    E := Sub_004A2504(FPosition, C);
    E[1] := 0;
    if Sub_004A31FC(E) < 1e-6 then E := XVector;
    D := Sub_004A3308(Sub_004A2504(FPosition, C));
    Dist1 := Sub_0079DF90(C, E, FGroups);
    if not Sub_0079D224(FPosition) then
    begin
      FDirection := Sub_004A3308(E);
      Exit;
    end;
    if not Sub_0079D224(C) then
    begin
      FDirection := Sub_004A3308(E);
      Exit;
    end;
    if Sub_0079DEB0(FCollisionInterface, C, FPosition, D, F) then
    begin
      P.X := Sub_004A6AA0(2 * C[0]) + W div 2;
      P.Y := Sub_004A6AA0(2 * C[2]) + H div 2;
      FCollisionInterface.FPath.FStart.X := P.X;
      FCollisionInterface.FPath.FStart.Y := P.Y;
      P.X := Sub_004A6AA0(2 * FPosition[0]) + W div 2;
      P.Y := Sub_004A6AA0(2 * FPosition[2]) + H div 2;
      FCollisionInterface.FPath.FGoal.X := P.X;
      FCollisionInterface.FPath.FGoal.Y := P.Y;
      if FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FStart.X, FCollisionInterface.FPath.FStart.Y) and
        FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FGoal.X, FCollisionInterface.FPath.FGoal.Y) then
      begin
        if FCollisionInterface.FPath.Sub_0085DDF0 then
        begin
          with FCollisionInterface.FPath do
          begin
            Sub_004A22F4(D, FPath[FCount - 1].X, 0, FPath[FCount - 1].Y);
            Sub_004A22F4(F, FPath[FCount - 2].X, 0, FPath[FCount - 2].Y);
          end;
          E := Sub_004A2504(D, F);
        end
        else
        begin
          if Sub_004A31FC(E) > 1e-6 then FDirection := Sub_004A3308(E) else FDirection := XVector;
          Exit;
        end;
      end
      else
      begin
        if Sub_004A31FC(E) > 1e-6 then FDirection := Sub_004A3308(E) else FDirection := XVector;
        Exit;
      end;
    end;
    if Sub_004A31FC(E) < 1e-5 then
    begin
      FDirection := XVector;
      Exit;
    end;
    Dist2 := Sub_004A31FC(Sub_004A2504(FPosition, C));
    Sub_004A328C(E);
    Ang := Sub_004A6520(Sub_004A67B8(Sub_004A3528(ZVector, E)));
    B := Sub_004A2A60(E, ZVector);
    if B[1] >= 0 then Ang := 360 - Ang;
    FDirectionInverted := Abs(Sub_004A65BC(Sum - Ang)) > 90;
    if Dist2 > Dist1 then
      FDirection := E
    else
    begin
      FDirection := A;
      if FDirectionInverted then Sub_004A35D4(FDirection, -1);
      FDirection := Sub_004A27D0(E, FDirection, Dist2 / Dist1, 1 - Dist2 / Dist1);
      Sub_004A328C(FDirection);
    end;
  end;
end;

constructor TXFormationLogicPoint.Create;
begin
  inherited Create;
  FMinDistance := 0;
  FMaxDistance := 3.0;
  FMaxAngle := 10.0;
end;

{ Smallest distance from the group P to a group of the list A (index, or -1). }
function Sub_007979E0(A: TPersistentObjectList; P: TXGroup; var Best: Single): Integer;
var T: Single; I: Integer;
begin
  Result := -1;
  Best := -1;
  for I := 0 to A.Count - 1 do
  begin
    T := P.Sub_007BE8D0(TXGroup(A.Get(I)));
    if Best < 0 then
    begin
      Best := T;
      Result := I;
    end
    else if T < Best then
    begin
      Best := T;
      Result := I;
    end;
  end;
end;

function Sub_00797A5C(A, L: TPersistentObjectList; var Best: Single): Integer;
var I: Integer; D: Single;
begin
  Result := -1;
  Best := -1;
  for I := 0 to L.Count - 1 do
  begin
    Sub_007979E0(A, TXGroup(L.Get(I)), D);
    if Best < 0 then
    begin
      Best := D;
      Result := I;
    end
    else if D < Best then
    begin
      Best := D;
      Result := I;
    end;
  end;
end;

function TXFormationLogicPoint.Sub_00797B6C: Boolean;
var
  C: Single;
  B9, BA: Boolean;
  D2, D: Single;
  L1, L2: TPersistentObjectList;
  I, K: Integer;
  X: Pointer;

  { native 0x797AD8: smallest direction cosine between group I and the other groups }
  procedure Sub_00797AD8(I: Integer; var D: Single);
  var J: Integer; T: Single;
  begin
    D := 360.0;
    for J := 0 to FGroups.Sub_0079AF6C - 1 do
      if I <> J then
      begin
        T := Sub_004A29D0(FGroups.Sub_0079AF38(I).FTargetDirection, FGroups.Sub_0079AF38(J).FTargetDirection);
        if T < D then
        begin
          D := T;
          if D < C then Break;
        end;
      end;
  end;

begin
  BA := False;
  B9 := False;
  C := Cos(Sub_004A64E4(FMaxAngle));
  L1 := TPersistentObjectList.Create;
  L2 := TPersistentObjectList.Create;
  if FGroups.Sub_0079AF6C > 1 then
  begin
    for I := 0 to FGroups.Sub_0079AF6C - 1 do
    begin
      Sub_00797AD8(I, D);
      if D < C then
      begin
        BA := True;
        Break;
      end;
    end;
    if not BA then
    begin
      for I := 0 to FGroups.Sub_0079AF6C - 1 do
        L2.Add(FGroups.Sub_0079AF38(I));
      X := L2.Get(0);
      L2.Delete(0);
      L1.Add(X);
      while L2.Count > 0 do
      begin
        K := Sub_00797A5C(L1, L2, D2);
        if (D2 > FMaxDistance) or (D2 <= FMinDistance) then
        begin
          B9 := True;
          Break;
        end;
        X := L2.Get(K);
        L2.Delete(K);
        L1.Add(X);
      end;
    end;
  end;
  L1.Free;
  L2.Free;
  Result := B9 or BA;
end;

procedure TXFormationLogicPoint.Process(L: TXStretchGroupCollection);
var
  V4, V8, VC: Integer;
  V10, V14, V18, V1C: Integer;
  V20, V24, V28, V2C: Integer;
  S30, S34, S38, S3C, S40, S44, S48, S4C, S50: Single;
  V54: TXPathCell;
  B5C: Boolean;
  B5D: Boolean;
  V60, V6C, V78, V84, V90, V9C: TAffineVector;
  VA8: TAffineVector;
  VD8, VE4, VF0, VFC, V108: TAffineVector;
  Pts: TXStretchQuad;
  V144: TAffineVector;
  I, N, X: Integer;
  It: TXGroup;
  Path: TAffineVectorList;
  Z: Integer;
  O: TXFormationLogicBase;
begin
  for I := 0 to L.Sub_0079AF6C - 1 do
  begin
    L.Sub_0079AF38(I).FPositionChanged := True;
    PByte(@L.Sub_0079AF38(I).FField0825)^ := Byte(L.Member0004);
    L.Sub_0079AF38(I).FStretchWallMode := False;
  end;
  FGroups := L;
  FGroups.Completed := False;
  if Sub_00797B6C then
  begin
    O := TXFormationLogicBase(TXPlayer(L.Owner).Field_04.Field_50);
    O.FPosition := FPosition;
    B5D := O.FUseDirection;
    O.FUseDirection := False;
    O.Process(L);
    O.FUseDirection := B5D;
    Exit;
  end;
  if (TXWorld(FCollisionInterface.FWorld) = nil) or TXWorld(FCollisionInterface.FWorld).FPathGridDirty then
  begin
    FCollisionInterface.SetWorld(TXPlayer(L.Owner).Sub_0078E2D4);
    V18 := TXWorld(FCollisionInterface.FWorld).FWidth;
    V1C := TXWorld(FCollisionInterface.FWorld).FHeight;
    FCollisionInterface.FPath.Sub_0085C838(0, 0, V1C, V18);
    TXWorld(FCollisionInterface.FWorld).FPathGridDirty := False;
  end;
  N := Sub_004A6A5C(Sqrt(Sub_GridDensity(L)));
  V18 := TXWorld(FCollisionInterface.FWorld).FWidth;
  V1C := TXWorld(FCollisionInterface.FWorld).FHeight;
  X := V18 div N;
  I := V1C div N;
  V20 := $7FFFFFFF;
  V24 := $7FFFFFFF;
  V28 := -$7FFFFFFF;
  V2C := -$7FFFFFFF;
  if not Sub_0050FBB4(FPosition[0], (-X) / 2, X / 2) then Exit;
  if not Sub_0050FBB4(FPosition[2], (-I) / 2, I / 2) then Exit;
  for I := FGroups.Sub_0079AF6C - 1 downto 0 do
  begin
    It := FGroups.Sub_0079AF38(I);
    if It.CountGameObjects <= 0 then
      FGroups.Sub_0079AEBC(I)
    else
    begin
      Z := It.FCollisionInterface.FPriority;
      if Z > FCollisionInterface.FPriority then FCollisionInterface.FPriority := Z;
    end;
  end;
  if FGroups.Sub_0079AF6C < 1 then Exit;
  S44 := 1 / Sqrt(Sub_GridDensity(FGroups));
  Sub_004A21B4(V60, NullVector);
  Sub_004A21B4(V6C, NullVector);
  Sub_004A21B4(V144, NullVector);
  Sub_004A21B4(VE4, NullVector);
  Sub_004A21B4(VD8, NullVector);
  Sub_004A21B4(VF0, NullVector);
  VFC := Sub_004A368C(ZVector, -1);
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    It := FGroups.Sub_0079AF38(I);
    Sub_00791DE8(It);
    It.FField0819 := It.FGameObjectsGrid.Width;
    It.Sub_007B3C28;
    VF0 := Sub_004A2338(VF0, It.Sub_007B5050(L.Member0004));
    VD8 := Sub_004A2338(VD8, It.Sub_007B4FE8(L.Member0004));
    It.FField0822 := It.Sub_007B4F58(FGroups.Member0004);
    Sub_004A23F8(V60, It.Sub_007B4F58(FGroups.Member0004));
    Sub_004A23F8(V6C, It.Sub_007B4FA4(FGroups.Member0004));
    Sub_004A23F8(V144, It.FPosition);
  end;
  Sub_004A328C(VD8);
  Sub_004A328C(VF0);
  VE4 := VD8;
  S34 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(VFC, VD8)));
  VA8 := Sub_004A2A60(VD8, VFC);
  if VA8[1] >= 0 then S34 := 360 - S34;
  Sub_004A328C(VE4);
  Sub_004A35D4(V60, 1 / FGroups.Sub_0079AF6C);
  Sub_004A35D4(V6C, 1 / FGroups.Sub_0079AF6C);
  Sub_004A35D4(V144, 1 / FGroups.Sub_0079AF6C);
  V84 := Sub_004A2504(FPosition, V6C);
  V84[1] := 0;
  if Sub_004A31FC(V84) < 1E-6 then
  begin
    FDirection := XVector;
    Exit;
  end;
  V90 := Sub_004A3308(Sub_004A2504(FPosition, V6C));
  S3C := Sub_0079DF90(V6C, V84, FGroups);
  if not Sub_0079D224(FPosition) then
  begin
    FDirection := XVector;
    Exit;
  end;
  if not Sub_0079D224(V6C) then
  begin
    FDirection := XVector;
    Exit;
  end;
  if not Sub_0079D224(V144) then
  begin
    FDirection := XVector;
    Exit;
  end;
  V10 := Sub_004A6AA0(2 * FPosition[2]) + V1C div 2;
  V14 := Sub_004A6AA0(2 * FPosition[0]) + V18 div 2;
  if Sub_0079DEB0(FCollisionInterface, V144, FPosition, V90, V9C) then
  begin
    V54.X := Sub_004A6AA0(2 * V144[0]) + V18 div 2;
    V54.Y := Sub_004A6AA0(2 * V144[2]) + V1C div 2;
    FCollisionInterface.FPath.FStart := V54;
    V54.X := Sub_004A6AA0(2 * FPosition[0]) + V18 div 2;
    V54.Y := Sub_004A6AA0(2 * FPosition[2]) + V1C div 2;
    FCollisionInterface.FPath.FGoal := V54;
    if not FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FStart.X, FCollisionInterface.FPath.FStart.Y) then Exit;
    if not FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FGoal.X, FCollisionInterface.FPath.FGoal.Y) then Exit;
    if not FCollisionInterface.FPath.Sub_0085DDF0 then Exit;
    Path := TXWorld(FCollisionInterface.FWorld).FField0309;
    Path.Sub_004A95B4(0);
    FCollisionInterface.FPath.Sub_0085F800(Path);
    I := Path.Count - 2;
    while I > 0 do
    begin
      if L.Sub_0079AF38(0).Sub_007B5D74(Path.Sub_004A9D98(Path.Count - 1), Path.Sub_004A9D98(I - 1), V108) <> 0 then Break;
      Dec(I);
    end;
    V84 := Sub_004A2504(Path.Sub_004A9D98(Path.Count - 1), Path.Sub_004A9D98(I));
  end;
  if Sub_004A31FC(V84) < 1E-5 then
  begin
    FGroups.Completed := True;
    Exit;
  end;
  S50 := Sub_004A31FC(Sub_004A2504(FPosition, V6C));
  Sub_004A328C(V84);
  S30 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(VFC, V84)));
  VA8 := Sub_004A2A60(V84, VFC);
  if VA8[1] >= 0 then S30 := 360 - S30;
  B5C := Abs(Sub_004A65BC(S34 - S30)) > 90;
  V4 := 1;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
    FGroups.Sub_0079AF38(I).FTagFloat := -1;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    It := FGroups.Sub_0079AF38(I);
    if L.Member1241 then
    begin
      V78 := L.Center;
      VD8 := It.Sub_007B4FE8(L.Member0004);
      Sub_004A328C(VD8);
      V84 := VD8;
      S30 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(VFC, V84)));
      VA8 := Sub_004A2A60(V84, VFC);
      if VA8[1] >= 0 then S30 := 360 - S30;
      B5C := Abs(Sub_004A65BC(S34 - S30)) > 90;
    end
    else
      V78 := Sub_004A2504(It.Sub_007B4F58(FGroups.Member0004), V60);
    if Sub_004A31FC(V78) > 1E-6 then
      S40 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(VFC, V78)))
    else
      S40 := 0;
    VA8 := Sub_004A2A60(V78, VFC);
    if VA8[1] >= 0 then S40 := 360 - S40;
    S40 := S34 - S40;
    if L.Member1241 then
    begin
      It.FField0820 := S30;
      It.FField0821 := Sub_004A3C30(VD8, -Pi / 2);
    end
    else if S50 > S3C then
    begin
      VD8 := V84;
      It.FField0820 := S30;
      It.FField0821 := Sub_004A3C30(VD8, -Pi / 2);
      Sub_004A3A84(V78, YVector, Sub_004A64B8(S34 - S30));
      if B5C then
        Sub_004A3A84(V78, YVector, Sub_004A64B8(-2 * S40));
    end
    else
    begin
      VD8 := VE4;
      if B5C then Sub_004A35D4(VD8, -1);
      VD8 := Sub_004A27D0(V84, VD8, S50 / S3C, 1 - S50 / S3C);
      Sub_004A328C(VD8);
      It.FField0821 := Sub_004A3C30(VD8, -Pi / 2);
      S38 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(VFC, VD8)));
      VA8 := Sub_004A2A60(VD8, VFC);
      if VA8[1] >= 0 then S38 := 360 - S38;
      It.FField0820 := S38;
      Sub_004A3A84(V78, YVector, Sub_004A64B8(S34 - S38));
      if B5C then
        Sub_004A3A84(V78, YVector, Sub_004A64B8(-2 * S40));
    end;
    if L.Member1241 then
      It.FField0822 := Sub_004A2338(It.Sub_007B4F58(FGroups.Member0004), V78)
    else
      It.FField0822 := Sub_004A2338(FPosition, V78);
    if not It.FCollisionInterface.Sub_0084A958(Sub_004A6AA0(2 * It.FField0822[0] + V18 div 2),
      Sub_004A6AA0(2 * It.FField0822[2] + V1C div 2)) then Continue;
    if FCollisionInterface.FPath.Sub_0085C8D4(L, It, Sub_004A6AA0(2 * It.FField0822[2] + V1C div 2),
      Sub_004A6AA0(2 * It.FField0822[0] + V18 div 2), I) then Continue;
    It.FTagFloat := 0;
    S48 := Sub_00791F04(It, 0);
    S4C := Sub_00791F28(It);
    Pts[0] := Sub_004A2338(It.FField0822, Sub_004A368C(It.FField0821, S48 / 2));
    Pts[1] := Sub_004A2338(It.FField0822, Sub_004A368C(It.FField0821, (-S48) / 2));
    Pts[2] := Sub_004A2338(Pts[1], Sub_004A368C(It.Sub_007B4F3C, S4C));
    Pts[3] := Sub_004A2338(Pts[2], Sub_004A368C(It.FField0821, S48));
    FCollisionInterface.FPath.Sub_0085DB28(Pts, V20, V24, V28, V2C);
  end;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    if FGroups.Sub_0079AF38(I).FTagFloat = -1 then
    begin
      It := FGroups.Sub_0079AF38(I);
      FCollisionInterface.FPath.Sub_0085D598(V10, V14, V4, 60, 2, V8, VC, L, It, I, V20, V24, V28, V2C);
      V78 := Sub_004A2144((VC - V18 div 2) / 2 + S44 / 2, 0, (V8 - V1C div 2) / 2 + S44 / 2);
      if V8 = -1 then
      begin
        FCollisionInterface.FPath.Sub_0085C838(V20, V24, V28, V2C);
        Exit;
      end;
      It.FField0822 := V78;
      S48 := Sub_00791F04(It, 0);
      S4C := Sub_00791F28(It);
      Pts[0] := Sub_004A2338(It.FField0822, Sub_004A368C(It.FField0821, S48 / 2));
      Pts[1] := Sub_004A2338(It.FField0822, Sub_004A368C(It.FField0821, (-S48) / 2));
      Pts[2] := Sub_004A2338(Pts[1], Sub_004A368C(It.Sub_007B4F3C, S4C));
      Pts[3] := Sub_004A2338(Pts[2], Sub_004A368C(It.FField0821, S48));
      FCollisionInterface.FPath.Sub_0085DB28(Pts, V20, V24, V28, V2C);
    end;
  end;
  Sub_004A3A84(VD8, YVector, Pi / 2);
  for I := 0 to FGroups.Sub_0079AF6C - 2 do
    if Sub_004A59E8(FGroups.Sub_0079AF38(I + 1).FField0822, FGroups.Sub_0079AF38(I).FField0822, VD8) < 0.4 then
    begin
      V78 := Sub_004A597C(FGroups.Sub_0079AF38(I + 1).FField0822, FGroups.Sub_0079AF38(I).FField0822, VD8);
      if FGroups.Sub_0079AF38(I + 1).FCollisionInterface.Sub_0084A958(Sub_004A6AA0(2 * V78[0] + V18 div 2),
        Sub_004A6AA0(2 * V78[2] + V1C div 2)) then
        FGroups.Sub_0079AF38(I + 1).FField0822 := V78;
    end;
  FGroups.Completed := True;
  FCollisionInterface.FPath.Sub_0085C838(V20, V24, V28, V2C);
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
    PByte(@FGroups.Sub_0079AF38(I).FField0825)^ := Byte(FGroups.Member0004);
end;

{ ---- TXStretchBrush setup and progress ---- }

procedure TXStretchBrush.Sub_007994DC(const A: String; B: Integer);
var L0: TOSWParserEx;
begin
  L0 := TOSWParserEx.Create;
  if L0.Sub_008990CC(A) then
    Sub_00799554(L0.Sub_008990A4(0));
  L0.Free;
end;

procedure TXStretchBrush.Sub_00799554(A: TOSWParserStruct);
begin
  if A <> nil then
  begin
    Sub_00795EDC('');
    TXArrowBrush(FArrow).SetMaterialName('');
    TXArrowBrush(FField0844).SetMaterialName('');
    TOSWLineBase(FBorder).Sub_008776B8(A.Sub_008959F8('BorderSetup'));
    TXArrowBrush(FArrow).Sub_0059B2B4(A.Sub_008959F8('ArrowSetup'));
    FArrowLength := A.Sub_00896B1C('ArrowLength', 1);
    FArrowOffset := A.Sub_00896B1C('ArrowOffset', 0.05);
    Sub_00795EDC(A.Sub_00896BAC('MatUnitPosName', ''));
    FDefaultMaterialName := A.Sub_00896BAC('MatDefName', '');
    FField0494 := A.Sub_00896BAC('StretchArrMoveName', '');
    FField0117 := A.Sub_00896BAC('StretchArrAttackName', '');
    Sub_00795E68(A.Sub_008967B4('DrawBorder', True));
    Sub_00795E78(A.Sub_008967B4('DrawArrow', True));
    FArrowTestWidth := A.Sub_00896B1C('ArrowTestWidth', 0);
    FArrowTestHeight := A.Sub_00896B1C('ArrowTestHeight', 0);
    FFadeTime := A.Sub_00896B1C('FadeTime', 0);
    FFadeInTime := A.Sub_00896B1C('FadeInTime', FFadeTime);
    FMinTargetAngle := A.Sub_00896B1C('MinTargetAngle', 0);
    TXArrowBrush(FField0844).Sub_0059B2B4(A.Sub_008959F8('TargetArrowSetup'));
    FTargetArrowLength := A.Sub_00896B1C('TargetArrowLength', 1);
    FTargetArrowOffset := A.Sub_00896B1C('TargetArrowOffset', 0.05);
  end;
end;

procedure TXStretchBrush.Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  inherited Sub_004CBF58(rci, True, False);
end;

procedure TXStretchBrush.Sub_00890850(const progressTime: TProgressTimes);
begin
  if FVisible then
  begin
    if FField0278 then
    begin
      FField0274 := FField0274 - progressTime.deltaTime;
      if FField0274 < 0 then
      begin
        Visible := False;
        FField0278 := False;
      end;
    end;
    if FField0277 then
    begin
      FField0272 := FField0272 + progressTime.deltaTime;
      if FField0272 > FFadeInTime then
      begin
        FField0272 := 0;
        FField0277 := False;
      end;
    end;
  end;
  inherited Sub_00890850(progressTime);
end;

{ ---- TXStretchLogicLinesCollection ---- }

constructor TXStretchLogicLinesCollection.Create;
begin
  inherited Create;
  FLine := TXStretchLogicLine.Create;
  FFormation := nil;
  FRows := TPersistentObjectList.Create;
  FRows.OwnsItems := False;
end;

destructor TXStretchLogicLinesCollection.Destroy;
begin
  inherited Destroy;
  FLine.Free;
  FRows.CleanAndDestroy;
end;

procedure TXStretchLogicLinesCollection.Sub_00799C1C(L: TXStretchGroupCollection);
var A, B, Lo, Hi, Last: Integer; Flag: Boolean; I, J, K, N: Integer;

  { native 0x799A64: ranks the groups by kind, sorts them by rank and finds the range of rank 1 }
  procedure Sub_00799A64;
  var I, J, P: Integer;
  begin
    for I := 0 to L.Sub_0079AF6C - 1 do
    begin
      P := L.Sub_0079AF38(I).Fpriority;
      if P = A then
        L.Sub_0079AF38(I).FUnknown108 := 0
      else if P = B then
        L.Sub_0079AF38(I).FUnknown108 := 1
      else if P = 1 then
        L.Sub_0079AF38(I).FUnknown108 := 1
      else if P = 3 then
        L.Sub_0079AF38(I).FUnknown108 := 2;
    end;
    for I := 0 to L.Sub_0079AF6C - 1 do
      for J := I + 1 to L.Sub_0079AF6C - 1 do
        if L.Sub_0079AF38(I).FUnknown108 > L.Sub_0079AF38(J).FUnknown108 then
          L.Sub_0079AF04(I, J);
    Lo := 0;
    Hi := -1;
    for I := 0 to L.Sub_0079AF6C - 1 do
      if L.Sub_0079AF38(I).FUnknown108 = 1 then
      begin
        Lo := I;
        Hi := L.Sub_0079AF6C - 1;
        Break;
      end;
  end;

begin
  if (FFormation is TXFormationLogicDeepDefence) or (FFormation is TXFormationLogicDeepAttack) then
  begin
    if FFormation is TXFormationLogicDeepDefence then
    begin
      A := 2; B := 0; K := 1;
    end
    else
    begin
      A := 1; B := 0; K := 2;
    end;
    for I := 0 to L.Sub_0079AF6C - 1 do
      if L.Sub_0079AF38(I).Fpriority = A then
        L.Sub_0079AF38(I).FUnknown108 := 0
      else if L.Sub_0079AF38(I).Fpriority = B then
        L.Sub_0079AF38(I).FUnknown108 := 1
      else if L.Sub_0079AF38(I).Fpriority = K then
        L.Sub_0079AF38(I).FUnknown108 := 2
      else
        L.Sub_0079AF38(I).FUnknown108 := 3;
  end
  else if (FFormation is TXFormationLogicClassicDefence) or (FFormation is TXFormationLogicClassicAttack) then
  begin
    if FFormation is TXFormationLogicClassicDefence then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    Sub_00799A64;
    if Hi > -1 then
    begin
      Last := L.Sub_0079AF6C - 1;
      for I := Lo to Hi do
        if L.Sub_0079AF38(I).Fpriority <> 1 then
        begin
          Flag := True;
          for J := I + 1 to Hi do
            if L.Sub_0079AF38(J).Fpriority = 1 then
            begin
              Flag := False;
              L.Sub_0079AF04(I, J);
              Break;
            end;
          if Flag then
          begin
            Last := I;
            Break;
          end;
        end;
      Last := Last - Lo - 1;
      for I := Last div 2 + 1 to Last do
      begin
        J := Lo + I;
        N := Hi - (I - Last div 2 - 1);
        L.Sub_0079AF04(J, N);
      end;
    end;
  end
  else if (FFormation is TXFormationLogicRightFlankDefence) or (FFormation is TXFormationLogicRightFlankAttack) then
  begin
    if FFormation is TXFormationLogicRightFlankDefence then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    Sub_00799A64;
    for I := Lo to Hi do
      if L.Sub_0079AF38(I).Fpriority <> 1 then
      begin
        Flag := True;
        for J := I + 1 to Hi do
          if L.Sub_0079AF38(J).Fpriority = 1 then
          begin
            Flag := False;
            L.Sub_0079AF04(I, J);
            Break;
          end;
        if Flag then Break;
      end;
  end
  else if (FFormation is TXFormationLogicLeftFlankDefence) or (FFormation is TXFormationLogicLeftFlankAttack) then
  begin
    if FFormation is TXFormationLogicLeftFlankDefence then
    begin
      A := 2; B := 0;
    end
    else
    begin
      A := 0; B := 2;
    end;
    Sub_00799A64;
    for I := Hi downto Lo do
      if L.Sub_0079AF38(I).Fpriority <> 1 then
      begin
        Flag := True;
        for J := I - 1 downto Lo do
          if L.Sub_0079AF38(J).Fpriority = 1 then
          begin
            Flag := False;
            L.Sub_0079AF04(I, J);
            Break;
          end;
        if Flag then Break;
      end;
  end;
end;

procedure TXStretchLogicLinesCollection.Sub_0079A2A4(P1: TXStretchGroupCollection);
var
  L4: TXCastleWall;
  L8, LC, L14, L18: Integer;
  L1C, L20, L24, L28: Single;
  I30, I34: Integer;
  L38: TXCastleItem;
  L3C, L40, L44: Single;
  L48: TXProject;
  L4C: Integer;
  L50, L54: TXMainWallBlockItem;
  L58: TXGameObject;
  V64, V70, V7C, V88, V94: TAffineVector;
  It: TXMainWallBlockItem;
  K, R: Integer;

  { native 0x799FEC: puts the next game object of the current group (L14, L18) on the wall cell (L8, LC);
    returns <0 to try the next cell, >0 when all groups are placed and 0 to go on. }
  function Sub_00799FEC(B: Boolean): Integer;
  var Cell: TXCastleWallCell; G: TXGroup; V: TAffineVector; I: Integer;
  begin
    Cell := L4.Sub_0074B088(L8, LC);
    if Cell = nil then
    begin
      Result := -1;
      Exit;
    end;
    if B and (L4.Sub_0074B088(L8, LC).FGameObject <> nil) and
      (P1.Sub_0079AF74(TXGroup(TXGameObject(L4.Sub_0074B088(L8, LC).FGameObject).FGroup)) = -1) then
    begin
      Result := -1;
      Exit;
    end;
    TXTrackPoint(P1.Sub_0079AF38(L14).Sub_007B1D58(L18).FField0495).F164 := L4.Sub_0074B088(L8, LC);
    if L4.Sub_0074B088(L8, LC).FPosition[0] < L1C then L1C := L4.Sub_0074B088(L8, LC).FPosition[0];
    if L4.Sub_0074B088(L8, LC).FPosition[0] > L20 then L20 := L4.Sub_0074B088(L8, LC).FPosition[0];
    if L4.Sub_0074B088(L8, LC).FPosition[2] < L24 then L24 := L4.Sub_0074B088(L8, LC).FPosition[2];
    if L4.Sub_0074B088(L8, LC).FPosition[2] > L28 then L28 := L4.Sub_0074B088(L8, LC).FPosition[2];
    Inc(L18);
    if P1.Sub_0079AF38(L14).Sub_007B1F4C > L18 then
    begin
      Result := 0;
      Exit;
    end;
    V := Sub_004A2144((L20 + L1C) / 2, 0, (L28 + L24) / 2);
    P1.Sub_0079AF38(L14).FField0822 := V;
    L1C := 3.4E38;
    L24 := 3.4E38;
    L20 := -3.4E38;
    L28 := -3.4E38;
    Inc(L14);
    L18 := 0;
    if P1.Sub_0079AF6C > L14 then
    begin
      Result := 0;
      Exit;
    end;
    for I := 0 to P1.Sub_0079AF6C - 1 do
    begin
      P1.Sub_0079AF38(I).FStretchWallMode := True;
      G := P1.Sub_0079AF38(I);
      G.FField0820 := Sub_005105F0(L4.Sub_0074B764) - 180;
    end;
    P1.Completed := True;
    Result := 1;
  end;

begin
  if P1.Sub_0079AF6C = 0 then Exit;
  L48 := TXProject(TXPlayer(P1.Owner).FPlayers.FProject);
  L1C := 3.4E38;
  L24 := 3.4E38;
  L20 := -3.4E38;
  L28 := -3.4E38;
  P1.Sub_0079AFBC(1);
  Sub_0079AB84(P1.Sub_0079AFAC);
  Sub_0079AB64(0).Sub_0079AEA8;
  V7C := FStartPoint;
  V7C[1] := 0;
  V88 := FEndPoint;
  V88[1] := 0;
  L50 := nil;
  L54 := nil;
  L3C := 2;
  L40 := 2;
  if Sub_004A3950(V7C, V88) > 1E-6 then
  begin
    V94 := Sub_00510528(V7C, V88);
    for I30 := 0 to L48.FWallConstructor.Field_30.Count - 1 do
    begin
      L38 := L48.FWallConstructor.Field_30.Sub_0074A2B8(I30);
      for I34 := 0 to L38.Field_1C.Count - 1 do
      begin
        It := L38.Field_1C.Sub_00749CEC(I34);
        if It.BlockType = btWall then
        begin
          L58 := L48.FWallConstructor.Sub_00745584(It);
          if Abs(Sub_004A29D0(L58.Sub_007CC45C, V94)) >= 0.86 then
          begin
            V64 := L58.FPosition.Sub_00890D28;
            V64[1] := 0;
            V70 := LineProject(V64, V7C, V94);
            if Sub_004A29D0(Sub_004A2504(V70, V7C), Sub_004A2504(V70, V88)) > 0 then
            begin
              if L50 = nil then
              begin
                L44 := Sub_004A6B7C(Sub_005103E0(V64, V7C), Sub_005103E0(V64, V88));
                if L40 > L44 then
                begin
                  L54 := It;
                  L40 := L44;
                end;
              end;
            end
            else
            begin
              L44 := Sub_005103E0(V64, V70);
              if L3C > L44 then
              begin
                L50 := It;
                L3C := L44;
              end;
            end;
          end;
        end;
      end;
    end;
  end
  else
  begin
    if FField1015 = nil then Exit;
    L50 := L48.FWallConstructor.Sub_00747558(TXGameObject(FField1015).Sub_007C7D48);
  end;
  L4 := L48.FWallConstructor.Sub_007481E0(L50);
  if L4 = nil then L4 := L48.FWallConstructor.Sub_007481E0(L54);
  if L4 = nil then Exit;
  if L4.Sub_0074B068 = 0 then Exit;
  if L4.Sub_0074B05C = 0 then Exit;
  K := L4.Sub_0074B0C8(FStartPoint);
  L4C := L4.Sub_0074B0C8(FEndPoint);
  if K > L4C then
  begin
    L8 := L4C;
    L4C := K;
    K := L8;
  end;
  L14 := 0;
  L18 := 0;
  for LC := 0 to L4.Sub_0074B068 - 1 do
    for L8 := K to L4C do
    begin
      R := Sub_00799FEC(True);
      if R < 0 then Continue;
      if R > 0 then Exit;
    end;
  while (K > 0) or (L4.Sub_0074B05C - 1 > L4C) do
  begin
    L8 := K - 1;
    if L8 >= 0 then
    begin
      K := L8;
      for LC := 0 to L4.Sub_0074B068 - 1 do
      begin
        R := Sub_00799FEC(True);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
    end;
    L8 := L4C + 1;
    if L4.Sub_0074B05C > L8 then
    begin
      L4C := L8;
      for LC := 0 to L4.Sub_0074B068 - 1 do
      begin
        R := Sub_00799FEC(True);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
    end;
  end;
  while True do
    for LC := 0 to L4.Sub_0074B068 - 1 do
      for L8 := 0 to L4.Sub_0074B05C - 1 do
      begin
        R := Sub_00799FEC(False);
        if R < 0 then Continue;
        if R > 0 then Exit;
      end;
end;

procedure TXStretchLogicLinesCollection.Process(P: TXStretchGroupCollection);
var X: TXGroup; I, J, V: Integer; Q, D: TAffineVector; L: TXStretchGroupCollection;
begin
  FLine.Sub_00792424(Self);
  P.Completed := False;
  if (FFormation <> nil) and not (FFormation is TXFormationLogicPoint) and not (FFormation is TXFormationLogicPointDot) then
    if (FFormation is TXFormationLogicDeepDefence) or (FFormation is TXFormationLogicDeepAttack) then
      P.Sub_0079AFBC(4)
    else
      P.Sub_0079AFBC(3);
  Sub_0079AB84(P.Sub_0079AFAC);
  if P.Sub_0079AFAC = 0 then Exit;
  for I := P.Sub_0079AFAC - 1 downto 0 do
    Sub_0079AB64(I).Sub_0079AEA8;
  for I := P.Sub_0079AF6C - 1 downto 0 do
  begin
    X := P.Sub_0079AF38(I);
    if X.CountGameObjects <= 0 then
      P.Sub_0079AEBC(I)
    else
    begin
      X.FStretchWallMode := False;
      J := P.Sub_0079AF6C div P.Sub_0079AFAC + 1;
      V := P.Sub_0079AF6C mod P.Sub_0079AFAC;
      if I <= J * V then
        X.FUnknown108 := I div J
      else
        X.FUnknown108 := V + (I - J * V) div (J - 1);
    end;
  end;
  for I := 0 to P.Sub_0079AF6C - 2 do
  begin
    V := P.Sub_0079AF38(I).FUnknown108;
    for J := I + 1 to P.Sub_0079AF6C - 1 do
      if V > P.Sub_0079AF38(J).FUnknown108 then
      begin
        V := P.Sub_0079AF38(J).FUnknown108;
        P.Sub_0079AF04(I, J);
      end;
  end;
  if (FFormation <> nil) and not (FFormation is TXFormationLogicPoint) then
    Sub_00799C1C(P);
  for I := P.Sub_0079AF6C - 1 downto 0 do
  begin
    X := P.Sub_0079AF38(I);
    Sub_0079AB64(X.FUnknown108).Sub_0079ADDC(X);
  end;
  if FField1014 then
    Sub_0079A2A4(P)
  else if P.Sub_0079AF6C > 0 then
  begin
    Q := FStartPoint;
    D := Sub_004A2504(FEndPoint, FStartPoint);
    D[1] := 0;
    for I := 0 to P.Sub_0079AFAC - 1 do
    begin
      L := Sub_0079AB64(I);
      L.Member0004 := P.Member0004;
      L.FField0824 := P.FField0824;
      L.Member1139 := P.Member1139;
      L.Member1138 := P.Member1138;
      if L.Sub_0079AF6C > 0 then
      begin
        FLine.StartPoint := Q;
        FLine.EndPoint := Sub_004A2338(Q, D);
        FLine.Process(L);
        if not L.Completed then Exit;
        Q := Sub_004A2338(Q, Sub_004A368C(FLine.Across, FLine.Member1103));
      end;
    end;
    P.Completed := True;
  end;
end;

function TXStretchLogicLinesCollection.Sub_0079AB64(I: Integer): TXStretchGroupCollection;
begin
  if I < FRowCount then
    Result := TXStretchGroupCollection(FRows.Get(I))
  else
    Result := nil;
end;

procedure TXStretchLogicLinesCollection.Sub_0079AB84(P: Integer);
var I: Integer;
begin
  if P > 32 then P := 32;
  for I := FRows.Count to P - 1 do
    FRows.Add(TXStretchGroupCollection.Create(nil));
  FRowCount := P;
end;

procedure TXStretchLogicLinesCollection.Sub_0079ABC8(Value: TXFormationLogicBase);
begin
  FFormation := Value;
  FLine.FField0305 := FFormation;
end;

function TXStretchLogicLinesCollection.Sub_0079ABD4: Single;
begin
  Result := FLine.Member1064;
end;

procedure TXStretchLogicLinesCollection.Sub_0079ABE4(V: Single);
begin
  FLine.Member1064 := V;
end;

{ ---- TXStretchGroupInfoList ---- }

constructor TXStretchGroupInfoList.Create;
begin
  inherited Create;
  OwnsItems := False;
end;

destructor TXStretchGroupInfoList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

procedure TXStretchGroupInfoList.Sub_0079AC5C(V: TXGroup);
var I: Integer;
begin
  for I := 0 to Count - 1 do
    if V = TXStretchGroupInfo(Get(I)).FGroup then
    begin
      DeleteAndFree(I);
      Break;
    end;
end;

function TXStretchGroupInfoList.Sub_0079AC88(I: Integer): TXStretchGroupInfo;
begin
  if (I >= 0) and (I < Count) then
    Result := TXStretchGroupInfo(Get(I))
  else
    Result := nil;
end;

procedure TXStretchGroupInfoList.Sub_0079ACA8(A: TXStretchGroupInfoList);
var L2: TXStretchGroupInfo; I1: Integer;
begin
  Clean;
  for I1 := 0 to A.Count - 1 do
  begin
    L2 := Sub_0079ACF0;
    L2.Sub_00792294(A.Sub_0079AC88(I1));
  end;
end;

function TXStretchGroupInfoList.Sub_0079ACF0: TXStretchGroupInfo;
begin
  Result := TXStretchGroupInfo.Create;
  Add(Result);
end;

{ ---- TXStretchGroupCollection ---- }

constructor TXStretchGroupCollection.Create(AOwner: TObject);
begin
  Owner := AOwner;
  Infos := TXStretchGroupInfoList.Create;
  Completed := False;
  Sub_0079AFBC(1);
  FField0824 := False;
  Member1139 := NullVector;
  Member1138 := NullVector;
  Member1241 := False;
  Center := NullVector;
end;

destructor TXStretchGroupCollection.Destroy;
begin
  Sub_0079AEA8;
  Infos.Free;
  inherited Destroy;
end;

procedure TXStretchGroupCollection.Sub_0079ADDC(A: TXGroup);
var T0: TXStretchGroupInfo;
begin
  if A = nil then Exit;
  T0 := Infos.Sub_0079ACF0;
  T0.FGroup := A;
  T0.Sub_00791F50;
  Completed := False;
end;

procedure TXStretchGroupCollection.Sub_0079AE00(A: TXStretchGroupCollection);
var L0, I1: Integer;
begin
  Sub_0079AEA8;
  L0 := A.Sub_0079AF6C;
  for I1 := 0 to L0 - 1 do
    Sub_0079ADDC(A.Sub_0079AF38(I1));
  Completed := A.Completed;
end;

procedure TXStretchGroupCollection.Sub_0079AE44(Source: TXStretchGroupCollection);
begin
  Member1141 := Source.Member1141;
  Member0004 := Source.Member0004;
  FField0824 := Source.FField0824;
  Member1139 := Source.Member1139;
  Member1138 := Source.Member1138;
  Member1241 := Source.Member1241;
  Center := Source.Center;
end;

procedure TXStretchGroupCollection.Sub_0079AEA8;
begin
  Infos.Clean;
  Completed := False;
end;

procedure TXStretchGroupCollection.Sub_0079AEBC(A: Integer);
begin
  if Sub_0079AF6C <= 0 then Exit;
  if A >= Sub_0079AF6C then Exit;
  Infos.DeleteAndFree(A);
end;

procedure TXStretchGroupCollection.Sub_0079AEE8(A: TXGroup);
var T0: Integer;
begin
  T0 := Sub_0079B014(A);
  if T0 < 0 then Exit;
  Sub_0079AEBC(T0);
end;

procedure TXStretchGroupCollection.Sub_0079AF04(A, B: Integer);
begin
  if A >= Sub_0079AF6C then Exit;
  if B >= Sub_0079AF6C then Exit;
  Infos.Exchange(A, B);
  Completed := False;
end;

function TXStretchGroupCollection.Sub_0079AF38(A: Integer): TXGroup;
begin
  if Sub_0079AF6C > 0 then
    if A < Sub_0079AF6C then
    begin
      Result := Infos.Sub_0079AC88(A).FGroup;
      Exit;
    end;
  Result := nil;
end;

function TXStretchGroupCollection.Sub_0079AF6C: Integer;
begin
  Result := Infos.Count;
end;

function TXStretchGroupCollection.Sub_0079AF74(P: TXGroup): Integer;
var I: Integer;
begin
  Result := -1;
  for I := Sub_0079AF6C - 1 downto 0 do
    if P = Sub_0079AF38(I) then
    begin
      Result := I;
      Break;
    end;
end;

function TXStretchGroupCollection.Sub_0079AFAC: Integer;
begin
  Result := High(Member1141) + 1;
end;

procedure TXStretchGroupCollection.Sub_0079AFBC(Count: Integer);
begin
  if Count > 32 then
    Count := 32
  else if Count < 1 then
    Count := 1;
  SetLength(Member1141, Count);
end;

procedure TXStretchGroupCollection.Sub_0079AFF4(A: Integer; B: Integer);
begin
  if A >= Sub_0079AFAC then Exit;
  Member1141[A] := B;
end;

function TXStretchGroupCollection.Sub_0079B014(X: TXGroup): Integer;
var I: Integer;
begin
  Result := -1;
  for I := Sub_0079AF6C - 1 downto 0 do
    if Sub_0079AF38(I) = X then
    begin
      Result := I;
      Exit;
    end;
end;

procedure TXStretchGroupCollection.Sub_0079B048;
var L0, I1: Integer;
begin
  L0 := Sub_0079AF6C;
  for I1 := L0 - 1 downto 0 do
    Infos.Sub_0079AC88(I1).Sub_0079211C;
end;

procedure TXStretchGroupCollection.Sub_0079B074;
var L0, I1: Integer;
begin
  L0 := Sub_0079AF6C;
  for I1 := L0 - 1 downto 0 do
    Infos.Sub_0079AC88(I1).Sub_00791F50;
end;

procedure TXStretchGroupCollection.Sub_0079B0A0(V: TAffineVector);
var I, J: Integer; E: TXGroup; D, A, P: TAffineVector;
begin
  D := Sub_004A3C30(V, Pi / 2);
  for I := Sub_0079AF6C - 1 downto 0 do
  begin
    E := Sub_0079AF38(I);
    P := E.Sub_007B4F58(True);
    A := LineProject(P, NullVector, D);
    E.FTagFloat := Sub_004A29D0(Sub_004A2504(A, NullVector), D);
  end;
  for I := 0 to Sub_0079AF6C - 2 do
    for J := I + 1 to Sub_0079AF6C - 1 do
      if Sub_0079AF38(I).FTagFloat > Sub_0079AF38(J).FTagFloat then
        Sub_0079AF04(I, J);
end;

function TXStretchGroupCollection.Sub_0079B1A0(B: Byte): Boolean;
var I: Integer;
begin
  Result := False;
  for I := Sub_0079AF6C - 1 downto 0 do
    if Sub_0079AF38(I).FGameObjectsGrid.Member1135 = B then
    begin
      Result := True;
      Break;
    end;
end;

function TXStretchGroupCollection.Sub_0079B1E0(V: Single): Single;
var A, B: Single;
begin
  if FField0824 then
  begin
    A := Member1139[0];
    B := Member1138[0];
  end
  else
  begin
    A := -TXProject(TXPlayer(Owner).FPlayers.FProject).FMap.FWidth div 2;
    B := TXProject(TXPlayer(Owner).FPlayers.FProject).FMap.FWidth div 2;
  end;
  Result := Sub_004A6E64(V, A, B);
end;

function TXStretchGroupCollection.Sub_0079B24C(V: Single): Single;
var A, B: Single;
begin
  if FField0824 then
  begin
    A := Member1139[2];
    B := Member1138[2];
  end
  else
  begin
    A := -TXProject(TXPlayer(Owner).FPlayers.FProject).FMap.FHeight div 2;
    B := TXProject(TXPlayer(Owner).FPlayers.FProject).FMap.FHeight div 2;
  end;
  Result := Sub_004A6E64(V, A, B);
end;

{ ---- TXFormationLogicBase ---- }

constructor TXFormationLogicBase.Create;
var Q: TXCollisionInterface;
begin
  inherited Create;
  FGroups := nil;
  Q := TXCollisionInterface.Create;
  FCollisionInterface := Q;
  Q.SetMask(TXCollisionMask.Create(1, 1));
  FCollisionInterface.FMask.Sub_0084A150(0, 0, True);
  with FCollisionInterface do
  begin
    FOptions := [Low(TXCollisionOption)];
    FPriority := 90;
    FTestTypeOption := TXCollisionTestTypeOption(1);
    FTestPriorityOption := TXCollisionTestPriorityOption(6);
  end;
  FMaxWidth := 0;
  FKindOneWidth := 0;
  FOtherKindsWidth := 0;
end;

destructor TXFormationLogicBase.Destroy;
var L0: TXCollisionMask;
begin
  L0 := FCollisionInterface.FMask;
  FCollisionInterface.Free;
  L0.Free;
  inherited Destroy;
end;

function TXFormationLogicBase.Sub_0079B3A4(O: TXCollisionInterface; const V1, V3, V2: TAffineVector;
  var Res: TAffineVector): Boolean;
var D: Single; A, B, C: TAffineVector; R: Byte;
begin
  D := Sub_004A3264(Sub_004A2504(V3, V1));
  if 1E-5 < D then
    D := Sqrt(D)
  else
  begin
    Result := False;
    Res := V1;
    Exit;
  end;
  A := V1;
  B := V2;
  R := O.Sub_0084B714(A, B, D, Res, C);
  if R = 0 then
  begin
    Res := Sub_004A2338(V1, Sub_004A368C(V2, D));
    Result := True;
  end
  else if R = 2 then
  begin
    Res := Sub_004A2338(V1, Sub_004A368C(V2, Sub_004A3910(A, C)));
    Result := True;
  end
  else
    Result := False;
end;

function TXFormationLogicBase.Sub_0079B5B0(O: TXGroup; P: TAffineVector; B: TAffineVector; F: Single;
  var R: TAffineVector): Byte;
var H, N, Cur: TAffineVector; K: Byte;

  { native 0x79B4C8: clamps R to the bounds of the groups; marks a clamp in the result }
  procedure Sub_0079B4C8;
  begin
    if FGroups.FField0824 then
    begin
      if R[0] < FGroups.Member1139[0] then begin R[0] := FGroups.Member1139[0]; Result := 1; end;
      if R[2] < FGroups.Member1139[2] then begin R[2] := FGroups.Member1139[2]; Result := 1; end;
      if R[0] > FGroups.Member1138[0] then begin R[0] := FGroups.Member1138[0]; Result := 1; end;
      if R[2] > FGroups.Member1138[2] then begin R[2] := FGroups.Member1138[2]; Result := 1; end;
    end;
  end;

begin
  R := P;
  Cur := P;
  Result := 0;
  repeat
    K := O.FCollisionInterface.Sub_0084B714(Cur, B, F, H, N);
    if K = 1 then
    begin
      R := H;
      Result := 1;
      Sub_0079B4C8;
      Exit;
    end
    else if K = 2 then
    begin
      Result := 2;
      Cur := Sub_004A2338(N, Sub_004A368C(B, 0.005));
    end
    else
      R := Cur;
  until K = 0;
  Result := 0;
  Sub_0079B4C8;
end;

procedure TXFormationLogicBase.Sub_0079B69C;
var I, J, V: Integer;
begin
  I := 0;
  while I < FGroups.Sub_0079AF6C - 1 do
  begin
    V := FGroups.Sub_0079AF38(I).Fpriority;
    J := I + 1;
    if V > FGroups.Sub_0079AF38(J).Fpriority then
    begin
      FGroups.Sub_0079AF04(I, J);
      I := I - 2;
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;

procedure TXFormationLogicBase.Sub_0079B6F0(const P: TAffineVector);
var A, N: Integer;
begin
  A := Sub_0079BE00(0); N := Sub_0079BDC0(0);
  if N > 0 then Sub_0079B7A8(A, A + N - 1, P);
  A := Sub_0079BE00(2); N := Sub_0079BDC0(2);
  if N > 0 then Sub_0079B7A8(A, A + N - 1, P);
  A := Sub_0079BE00(1); N := Sub_0079BDC0(1);
  if N > 0 then Sub_0079B7A8(A, A + N - 1, P);
  A := Sub_0079BE00(3); N := Sub_0079BDC0(3);
  if N > 0 then Sub_0079B7A8(A, A + N - 1, P);
end;

procedure TXFormationLogicBase.Sub_0079B7A8(A, B: Integer; const P: TAffineVector);
var Mid: Integer; V20, V2C, N, Q: TAffineVector; X: TXGroup; I, J, H: Integer;
begin
  if A < B then
  begin
    N := NullVector;
    for I := A to B do
    begin
      Sub_004A23F8(N, FGroups.Sub_0079AF38(I).FTargetDirection);
      FGroups.Sub_0079AF38(I).FUnknown108 := -1;
    end;
    if Sub_004A31FC(N) > 1E-6 then Sub_004A328C(N)
    else N := XVector;
    Q := Sub_004A3C30(N, -Pi / 2);
    for I := A to B do
    begin
      X := FGroups.Sub_0079AF38(I);
      V20 := LineProject(X.FTargetPosition, FPosition, Q);
      X.FTagFloat := Sub_004A29D0(Sub_004A2504(V20, FPosition), Q);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if FGroups.Sub_0079AF38(I).FTagFloat < FGroups.Sub_0079AF38(J).FTagFloat then FGroups.Sub_0079AF04(I, J);
    Mid := (B + A) div 2;
    for I := A to B do
    begin
      X := FGroups.Sub_0079AF38(I);
      V20 := LineProject(X.FTargetPosition, FPosition, N);
      X.FTagFloat := Sub_004A29D0(Sub_004A2504(V20, FPosition), N);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if (FGroups.Sub_0079AF38(I).FTagFloat < FGroups.Sub_0079AF38(J).FTagFloat) and
          (((I - Mid) * (J - Mid) > 0) or (J = Mid)) then
          FGroups.Sub_0079AF04(I, J);
    FGroups.Sub_0079AF38(A).FUnknown108 := 0;
    for I := A + 1 to Mid do
    begin
      V2C := Sub_004A2504(FGroups.Sub_0079AF38(I).FTargetPosition, FGroups.Sub_0079AF38(I - 1).FTargetPosition);
      if Cos(Sub_004A64E4(85)) > Abs(Sub_004A3528(V2C, FGroups.Sub_0079AF38(I).FTargetDirection)) then
        FGroups.Sub_0079AF38(I).FUnknown108 := FGroups.Sub_0079AF38(I - 1).FUnknown108
      else
        FGroups.Sub_0079AF38(I).FUnknown108 := FGroups.Sub_0079AF38(I - 1).FUnknown108 + 1;
    end;
    FGroups.Sub_0079AF38(Mid + 1).FUnknown108 := 0;
    for I := Mid + 2 to B do
    begin
      V2C := Sub_004A2504(FGroups.Sub_0079AF38(I).FTargetPosition, FGroups.Sub_0079AF38(I - 1).FTargetPosition);
      if Cos(Sub_004A64E4(85)) > Abs(Sub_004A3528(V2C, FGroups.Sub_0079AF38(I).FTargetDirection)) then
        FGroups.Sub_0079AF38(I).FUnknown108 := FGroups.Sub_0079AF38(I - 1).FUnknown108
      else
        FGroups.Sub_0079AF38(I).FUnknown108 := FGroups.Sub_0079AF38(I - 1).FUnknown108 + 1;
    end;
    for I := A to B do
    begin
      X := FGroups.Sub_0079AF38(I);
      V20 := LineProject(X.FTargetPosition, FPosition, P);
      X.FTagFloat := Sub_004A29D0(Sub_004A2504(V20, FPosition), P);
    end;
    for I := A to B - 1 do
      for J := I + 1 to B do
        if (((I - Mid) * (J - Mid) > 0) or (J = Mid)) and
          (FGroups.Sub_0079AF38(I).FUnknown108 = FGroups.Sub_0079AF38(J).FUnknown108) and
          (FGroups.Sub_0079AF38(I).FTagFloat > FGroups.Sub_0079AF38(J).FTagFloat) then
          FGroups.Sub_0079AF04(I, J);
    if Sub_004A29D0(Q, P) > 0 then
    begin
      H := (B - A) div 2;
      for I := A to H + A do FGroups.Sub_0079AF04(I, B + A - I);
      H := (B - Mid - 1) div 2;
      for I := Mid + 1 to H + (Mid + 1) do FGroups.Sub_0079AF04(I, B + Mid + 1 - I);
      H := (Mid - A) div 2;
      for I := A to H + A do FGroups.Sub_0079AF04(I, A + Mid - I);
    end;
  end;
end;

function TXFormationLogicBase.Sub_0079BDC0(V: Integer): Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
    if FGroups.Sub_0079AF38(I).Fpriority = V then
      Inc(Result);
end;

function TXFormationLogicBase.Sub_0079BE00(A: Integer): Integer;
var L0, I1: Integer;
begin
  Result := -1;
  L0 := FGroups.Sub_0079AF6C;
  for I1 := 0 to L0 - 1 do
    if A = FGroups.Sub_0079AF38(I1).Fpriority then
    begin
      Result := I1;
      Break;
    end;
end;

function TXFormationLogicBase.Sub_0079BE44(const P, D: TAffineVector; Key: Integer): TAffineVector;
var
  Z, T, Best: Single;
  I: Integer;
  Q: TAffineVector;
  E: TXGroup;
begin
  Result := P;
  Best := -1.4012984643248170709e-45;
  E := nil;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
    if FGroups.Sub_0079AF38(I).Fpriority = Key then
    begin
      E := FGroups.Sub_0079AF38(I);
      Z := Sub_00791F04(E, 0);
      T := Sub_00791F28(E);
      Q := LineProject(Sub_004A2338(E.FField0822, Sub_004A368C(FDirection, -T)), P, Sub_004A368C(FDirection, -1.0));
      if Sub_004A3910(P, Q) > Best then
      begin
        Best := Sub_004A3910(P, Q);
        Result := Q;
      end;
    end;
  if E <> nil then
    Result := Sub_004A2338(Result, Sub_004A368C(FDirection, -FMinDistance));
  FRowDistance := Sub_004A3910(Result, P);
end;

procedure TXFormationLogicBase.Sub_0079BFA4(const P, D: TAffineVector; Tag: Integer; var R1, R2: TAffineVector);
var W, H, Lo, Hi: Single; Dir, A, B: TAffineVector; I: Integer; O: TXGroup;
begin
  Dir := D;
  Hi := -3.4E38;
  Lo := 3.4E38;
  R1 := P;
  R2 := P;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
    if FGroups.Sub_0079AF38(I).Fpriority = Tag then
    begin
      O := FGroups.Sub_0079AF38(I);
      W := Sub_00791F04(O, 0);
      H := Sub_00791F28(O);
      A := LineProject(Sub_004A2338(O.FField0822, Sub_004A368C(Dir, -W / 2)), P, Sub_004A368C(Dir, 1));
      B := LineProject(Sub_004A2338(O.FField0822, Sub_004A368C(Dir, W / 2)), P, Sub_004A368C(Dir, -1));
      if Sub_004A29D0(Dir, Sub_004A2504(A, P)) < Lo then
      begin
        Lo := Sub_004A29D0(Dir, Sub_004A2504(A, P));
        R1 := A;
      end;
      if Sub_004A29D0(Dir, Sub_004A2504(B, P)) > Hi then
      begin
        Hi := Sub_004A29D0(Dir, Sub_004A2504(B, P));
        R2 := B;
      end;
    end;
end;

function TXFormationLogicBase.Sub_0079C1A8(E: TXGroup; P: TAffineVector; Q: TAffineVector; U: Single): Boolean;
var R8, D: Single; H, W: Integer; V34, V40: TAffineVector;
begin
  Sub_004A2188(V34, 3.4E38, 3.4E38, 3.4E38);
  Sub_004A2188(V40, 3.4E38, 3.4E38, 3.4E38);
  Result := False;
  H := TXWorld(E.FCollisionInterface.FWorld).FWidth;
  W := TXWorld(E.FCollisionInterface.FWorld).FHeight;
  R8 := Sub_00791F04(E, 0);
  D := Sub_00791F28(E);
  if E.FCollisionInterface.Sub_0084A958(Sub_004A6AA0(2 * P[0]) + H div 2, Sub_004A6AA0(2 * P[2]) + W div 2) then
  begin
    E.FField0822 := P;
    Result := True;
  end
  else if (Sub_0079B5B0(E, P, Q, R8, V34) = 0) or
    (Sub_0079B5B0(E, P, Sub_004A368C(Q, -1), R8, V40) = 0) then
  begin
    if Sub_004A3910(V40, P) < Sub_004A3910(V34, P) then
      V34 := V40;
    E.FField0822 := V34;
    Result := True;
  end;
end;

procedure TXFormationLogicBase.Sub_0079C340(const P1, P2: TAffineVector; A1: Integer; A2: Single);
var
  L8, LC, L10, L14, L18, L1C: Single;
  L20: Integer;
  L24: TXGroup;
  L30, L3C: TAffineVector;
  J: Integer;
begin
  L18 := TXWorld(FCollisionInterface.FWorld).FWidth;
  L1C := TXWorld(FCollisionInterface.FWorld).FHeight;
  L8 := L18 / Sqrt(Sub_GridDensity(FGroups));
  LC := L1C / Sqrt(Sub_GridDensity(FGroups));
  if not Sub_0050FBB4(FPosition[0], -L8 / 2, L8 / 2) then Exit;
  if not Sub_0050FBB4(FPosition[2], -LC / 2, LC / 2) then Exit;
  L30 := P2;
  if Sub_0079BDC0(A1) <= 0 then Exit;
  if Sub_0079BDC0(A1) = 1 then
  begin
    L24 := FGroups.Sub_0079AF38(Sub_0079BE00(A1));
    Sub_0079C1A8(L24, P1, P2, A2);
    Exit;
  end;
  J := Sub_0079BE00(A1);
  L20 := J + Sub_0079BDC0(A1) div 2 + Sub_0079BDC0(A1) mod 2 - 1;
  Sub_004A35D4(L30, -1);
  L24 := FGroups.Sub_0079AF38(J);
  L10 := Sub_00791F04(L24, 0);
  L14 := Sub_00791F28(L24);
  L3C := Sub_004A2338(P1, Sub_004A368C(L30, L10 / 2 + FMinDistance / 2));
  if not (Sub_0050FBB4(L3C[0], -L8 / 2, L8 / 2) and Sub_0050FBB4(L3C[2], -LC / 2, LC / 2)) then
  begin
    FGroups.Completed := False;
    Exit;
  end;
  Sub_0079C8A4(J, L20);
  Sub_0079CAD8(P1, L30, J, L20, A2 / 2);
  J := L20 + 1;
  L20 := Sub_0079BE00(A1) + Sub_0079BDC0(A1) - 1;
  Sub_004A35D4(L30, -1);
  L24 := FGroups.Sub_0079AF38(J);
  L10 := Sub_00791F04(L24, 0);
  L14 := Sub_00791F28(L24);
  L3C := Sub_004A2338(P1, Sub_004A368C(L30, L10 / 2 + FMinDistance / 2));
  if not (Sub_0050FBB4(L3C[0], -L8 / 2, L8 / 2) and Sub_0050FBB4(L3C[2], -LC / 2, LC / 2)) then
  begin
    FGroups.Completed := False;
    Exit;
  end;
  Sub_0079CAD8(P1, L30, J, L20, A2 / 2);
end;

procedure TXFormationLogicBase.Sub_0079C6B8(const P1, P2: TAffineVector; const A1: TAffineVector; A2: Integer);
var L: TAffineVector; B, I: Integer;
begin
  L := A1;
  if Sub_0079BDC0(A2) > 0 then
  begin
    B := Sub_0079BE00(1);
    I := Sub_0079BDC0(A2) div 2 + B + Sub_0079BDC0(A2) mod 2 - 1;
    Sub_004A35D4(L, -1);
    Sub_0079C8A4(B, I);
    Sub_0079CAD8(P1, L, B, I, FKindOneWidth / 2);
    B := I + 1;
    I := Sub_0079BE00(1) + Sub_0079BDC0(A2) - 1;
    Sub_004A35D4(L, -1);
    Sub_0079CAD8(P2, L, B, I, FKindOneWidth / 2);
  end;
end;

procedure TXFormationLogicBase.Sub_0079C7BC(const A: TAffineVector; const V: TAffineVector; B: Integer);
var L: TAffineVector; S, E: Integer;
begin
  L := V;
  if Sub_0079BDC0(B) > 0 then
  begin
    S := Sub_0079BE00(1);
    E := Sub_0079BDC0(B) + S - 1;
    Sub_004A35D4(L, -1);
    Sub_0079C8A4(S, E);
    Sub_0079CAD8(A, L, S, E, FKindOneWidth);
  end;
end;

procedure TXFormationLogicBase.Sub_0079C83C(const P: TAffineVector; const R: TAffineVector; A: Integer);
var N, C: Integer; L: TAffineVector;
begin
  L := R;
  if Sub_0079BDC0(A) > 0 then
  begin
    N := Sub_0079BE00(1);
    C := Sub_0079BDC0(A) + N - 1;
    Sub_0079CAD8(P, L, N, C, FKindOneWidth);
  end;
end;

procedure TXFormationLogicBase.Sub_0079C8A4(A, B: Integer);
var I, J, N: Integer;
begin
  I := A;
  while I < B do
  begin
    J := I;
    while J <= B do
    begin
      if FGroups.Sub_0079AF38(J).FUnknown108 <> FGroups.Sub_0079AF38(I).FUnknown108 then Break;
      Inc(J);
    end;
    N := J - I;
    for J := 0 to N div 2 - 1 do
      FGroups.Sub_0079AF04(I + J, N + I - 1 - J);
    I := I + N;
  end;
end;

procedure TXFormationLogicBase.Sub_0079CAD8(const P1: TAffineVector; const P2: TAffineVector; From, ToI: Integer;
  Lim: Single);
var
  Start, Cur, G30, V4C: TAffineVector;
  MaxH, W, H: Single;
  Flag21, Done, First, Ok: Boolean;
  Item: TXGroup;
  Mode, I, Wd, Ht: Integer;
  V70, V7C, V88, V94: TAffineVector;

  { native 0x79C934: starts the next row behind the current one }
  procedure Sub_0079C934;
  begin
    Cur := Sub_004A2338(Start, Sub_004A368C(FDirection, -MaxH - FMinDistance));
    Start := Cur;
    if not Flag21 then
    begin
      Flag21 := True;
      G30 := Cur;
    end;
    if FUseFarDistance and (Sub_005103E0(G30, Cur) > FFarDistance) then
    begin
      Item.FField0822 := FPosition;
      Done := True;
    end;
    Cur := Sub_004A2338(Cur, Sub_004A368C(P2, W / 2 + FMinDistance / 2));
    V4C := Cur;
    Cur := Sub_004A2504(Cur, Sub_004A368C(P2, W / 2));
    MaxH := 0;
    First := True;
  end;

begin
  if ToI < From then Exit;
  Cur := P1;
  Start := P1;
  MaxH := 0;
  Flag21 := False;
  Mode := FGroups.Sub_0079AF38(From).Fpriority;
  G30 := NullVector;
  for I := From to ToI do
  begin
    Item := FGroups.Sub_0079AF38(I);
    Wd := TXWorld(Item.FCollisionInterface.FWorld).FWidth;
    Ht := TXWorld(Item.FCollisionInterface.FWorld).FHeight;
    W := Sub_00791F04(Item, 0);
    H := Sub_00791F28(Item);
    V4C := Sub_004A2338(Cur, Sub_004A368C(P2, W / 2 + FMinDistance / 2));
    Done := False;
    First := True;
    while not Done do
    begin
      Done := False;
      if (Lim > 0) and (Sub_005103E0(Start, Cur) + W > Lim) and (I > From) then Sub_0079C934;
      if Item.FCollisionInterface.Sub_0084A958(Sub_004A6AA0(2 * V4C[0]) + Wd div 2, Sub_004A6AA0(2 * V4C[2]) + Ht div 2) then
      begin
        Item.FField0822 := V4C;
        Flag21 := False;
        Sub_004A23F8(Cur, Sub_004A368C(P2, W + FMinDistance));
        if H > MaxH then MaxH := H;
        Done := True;
        First := False;
      end
      else
      begin
        Ok := Sub_0079B5B0(Item, V4C, P2, FMaxDistance, V70) <> 0;
        if not Sub_0050FBB4(V70[0], -Wd div 4, Wd div 4) or not Sub_0050FBB4(V70[2], -Ht div 4, Ht div 4) then
        begin
          if I > From then
          begin
            V7C := LineProject(V70, Start, P2);
            V7C := Sub_004A2338(V7C, Sub_004A368C(FDirection, -MaxH - FMinDistance));
          end
          else
          begin
            V7C := LineProject(V70, FPosition, P2);
            case Mode of
              2: begin V88 := Sub_0079BE44(FPosition, P2, 0); V94 := Sub_0079BE44(FPosition, P2, 1); end;
              0: begin V88 := Sub_0079BE44(FPosition, P2, 2); V94 := Sub_0079BE44(FPosition, P2, 1); end;
              1: begin V88 := Sub_0079BE44(FPosition, P2, 0); V94 := Sub_0079BE44(FPosition, P2, 2); end;
            end;
            if Sub_004A59E8(V88, FPosition, P2) < Sub_004A59E8(V94, FPosition, P2) then V88 := V94;
            if Sub_004A59E8(V88, FPosition, P2) < 1E-6 then V88 := Sub_0079BE44(FPosition, P2, Mode);
            if (Sub_004A59E8(V88, FPosition, P2) < 1E-6) or not Sub_0050FBB4(V88[0], -Wd div 4, Wd div 4) or
              not Sub_0050FBB4(V88[2], -Ht div 4, Ht div 4) then
            begin
              FGroups.Completed := False;
              Exit;
            end;
            V7C := Sub_004A2338(V7C, Sub_004A368C(FDirection, -Sub_004A59E8(V88, FPosition, P2)));
          end;
          Sub_0079C934;
        end
        else
        begin
          if not Ok and ((First and (Sub_004A3910(Start, V70) < FMaxDistance - FMinDistance)) or
            (not First and (Sub_004A3910(FGroups.Sub_0079AF38(I - 1).FField0822, V70) < FMaxDistance - FMinDistance))) then
          begin
            if Sub_0079B3A4(Item.FCollisionInterface, V70, Sub_004A2338(V70, Sub_004A368C(P2, W / 2)), P2, V88) then
              V70 := V88;
            Item.FField0822 := V70;
            Flag21 := False;
            Cur := Sub_004A2338(V70, Sub_004A368C(P2, W / 2 + FMinDistance));
            if H > MaxH then MaxH := H;
            Done := True;
            First := False;
          end
          else
            Sub_0079C934;
        end;
      end;
    end;
  end;
end;

procedure TXFormationLogicBase.Sub_0079D220;
begin
end;

function TXFormationLogicBase.Sub_0079D224(var V: TAffineVector): Boolean;
var X8, Yc, OX, OY: Integer; Map: TXPath; W, H, Scale: Integer;
begin
  Result := True;
  Map := FCollisionInterface.FPath;
  W := TXWorld(FCollisionInterface.FWorld).FWidth;
  H := TXWorld(FCollisionInterface.FWorld).FHeight;
  Scale := Sub_GridDensity(FGroups);
  Scale := Sub_004A6A5C(Sqrt(Scale));
  if (-W div Scale) / 2 > V[0] then
    V[0] := 1 / Scale / 2 + (-W div Scale) / 2;
  if (W div Scale) / 2 < V[0] then
    V[0] := (W div Scale) / 2 - 1 / Scale / 2;
  if (-H div Scale) / 2 > V[2] then
    V[2] := 1 / Scale / 2 + (-H div Scale) / 2;
  if (H div Scale) / 2 < V[2] then
    V[2] := (H div Scale) / 2 - 1 / Scale / 2;
  X8 := Sub_004A6AA0(Scale * V[2]) + H div 2;
  Yc := Sub_004A6AA0(Scale * V[0]) + W div 2;
  Map.Sub_0085D154(X8, Yc, Scale * 7, OX, OY);
  if (OX <> X8) or (OY <> Yc) then
  begin
    V[0] := OY / Scale - (W div 2) / Scale + 1 / Scale / 2;
    V[2] := OX / Scale - (H div 2) / Scale + 1 / Scale / 2;
    Result := True;
  end;
  if (OX = -1) and (OY = -1) then
    Result := False;
end;

procedure TXFormationLogicBase.Sub_0079D4D8;
var Sum, Ang, HW, HH, Q, Dist: Single; P: TXPathCell; W, H, Cnt: Integer; Dir, Cr, Ctr, N50, D, V68, V74: TAffineVector;
  I: Integer; It: TXGroup; Path: TAffineVectorList;
begin
  W := TXWorld(FCollisionInterface.FWorld).FWidth;
  H := TXWorld(FCollisionInterface.FWorld).FHeight;
  HW := W / Sqrt(Sub_GridDensity(FGroups));
  HH := H / Sqrt(Sub_GridDensity(FGroups));
  if not Sub_0050FBB4(FPosition[0], -HW / 2, HW / 2) then Exit;
  if not Sub_0050FBB4(FPosition[2], -HH / 2, HH / 2) then Exit;
  Sub_004A6AA0(2 * FPosition[2]);
  Sub_004A6AA0(2 * FPosition[0]);
  Sub_004A21B4(Ctr, NullVector);
  Sub_004A21B4(Dir, NullVector);
  Sum := 0;
  Cnt := 0;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    It := FGroups.Sub_0079AF38(I);
    Sub_00791DE8(It);
    It.FField0819 := It.FGameObjectsGrid.Width;
    Ang := Sub_004A6520(Sub_004A67B8(Sub_004A3528(ZVector, It.FTargetDirection)));
    Cr := Sub_004A2A60(It.FTargetDirection, ZVector);
    if Cr[1] >= 0 then Ang := 360 - Ang;
    Sum := Sum + Ang;
    It.FField0822 := It.Sub_007B4FA4(FGroups.Member0004);
    Sub_004A23F8(Ctr, It.FField0822);
    Sub_004A23F8(Dir, It.FDirection);
    Inc(Cnt);
  end;
  Sum := Sum / Cnt;
  Sub_004A6530(Sum);
  Sub_004A328C(Dir);
  Sub_004A35D4(Ctr, 1 / Cnt);
  D := Sub_004A2504(FPosition, Ctr);
  D[1] := 0;
  if Sub_004A31FC(D) < 1E-6 then D := XVector;
  N50 := Sub_004A3308(Sub_004A2504(FPosition, Ctr));
  Q := Sub_0079DF90(Ctr, D, FGroups);
  if not Sub_0079D224(FPosition) then
  begin
    FDirection := Sub_004A3308(D);
    Exit;
  end;
  if not Sub_0079D224(Ctr) then
  begin
    FDirection := Sub_004A3308(D);
    Exit;
  end;
  if Sub_0079DEB0(FCollisionInterface, Ctr, FPosition, N50, V74) then
  begin
    P.X := Sub_004A6AA0(2 * Ctr[0]) + W div 2;
    P.Y := Sub_004A6AA0(2 * Ctr[2]) + H div 2;
    FCollisionInterface.FPath.FStart := P;
    P.X := Sub_004A6AA0(2 * FPosition[0]) + W div 2;
    P.Y := Sub_004A6AA0(2 * FPosition[2]) + H div 2;
    FCollisionInterface.FPath.FGoal := P;
    if FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FStart.X, FCollisionInterface.FPath.FStart.Y) and
      FCollisionInterface.Sub_0084A958(FCollisionInterface.FPath.FGoal.X, FCollisionInterface.FPath.FGoal.Y) then
    begin
      if FCollisionInterface.FPath.Sub_0085DDF0 then
      begin
        Path := TXWorld(FCollisionInterface.FWorld).FField0309;
        Path.Sub_004A95B4(0);
        FCollisionInterface.FPath.Sub_0085F800(Path);
        I := Path.Count - 2;
        while I > 0 do
        begin
          if FGroups.Sub_0079AF38(0).Sub_007B5D74(Path.Sub_004A9D98(Path.Count - 1), Path.Sub_004A9D98(I - 1), V68) <> 0 then Break;
          Dec(I);
        end;
        D := Sub_004A2504(Path.Sub_004A9D98(Path.Count - 1), Path.Sub_004A9D98(I));
      end
      else
      begin
        if Sub_004A31FC(D) > 1E-6 then FDirection := Sub_004A3308(D) else FDirection := XVector;
        Exit;
      end;
    end
    else
    begin
      if Sub_004A31FC(D) > 1E-6 then FDirection := Sub_004A3308(D) else FDirection := XVector;
      Exit;
    end;
  end;
  if Sub_004A31FC(D) < 1E-5 then
  begin
    FDirection := XVector;
    Exit;
  end;
  Dist := Sub_004A31FC(Sub_004A2504(FPosition, Ctr));
  Sub_004A328C(D);
  Ang := Sub_004A6520(Sub_004A67B8(Sub_004A3528(ZVector, D)));
  Cr := Sub_004A2A60(D, ZVector);
  if Cr[1] >= 0 then Ang := 360 - Ang;
  FDirectionInverted := Abs(Sub_004A65BC(Sum - Ang)) > 90;
  if Dist > Q then
  begin
    FDirection := D;
    Exit;
  end;
  FDirection := Dir;
  if FDirectionInverted then Sub_004A35D4(FDirection, -1);
  FDirection := Sub_004A27D0(D, FDirection, Dist / Q, 1 - Dist / Q);
  Sub_004A328C(FDirection);
end;

procedure TXFormationLogicBase.Sub_0079DCC4;
var A: Single; V: TAffineVector; I: Integer; B: TXGroup;
begin
  A := Sub_005105F0(FDirection);
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    B := FGroups.Sub_0079AF38(I);
    B.FField0820 := A - 180;
    V := FDirection;
    Sub_004A3A84(V, YVector, Pi / 2);
    B.FField0821 := V;
  end;
end;

function TXFormationLogicBase.Sub_0079DD60: Boolean;
var W, H: Integer; SX, SY: Single;
begin
  Result := False;
  if FGroups.Sub_0079AF6C = 0 then
  begin
    Result := True;
    Exit;
  end;
  W := TXWorld(FCollisionInterface.FWorld).FWidth;
  H := TXWorld(FCollisionInterface.FWorld).FHeight;
  SX := W / Sqrt(Sub_GridDensity(FGroups));
  SY := H / Sqrt(Sub_GridDensity(FGroups));
  if not (Sub_0050FBB4(FPosition[0], -SX / 2, SX / 2) and Sub_0050FBB4(FPosition[2], -SY / 2, SY / 2)) then
    Result := True;
  if not FCollisionInterface.Sub_0084A958(Sub_004A6AA0(2 * FPosition[0] + W div 2), Sub_004A6AA0(2 * FPosition[2] + H div 2)) then
    Result := True;
end;

function TXFormationLogicBase.Sub_0079DEB0(P: TXCollisionInterface; const V: TAffineVector; const S1, S2: TAffineVector;
  var O: TAffineVector): Boolean;
var L: Single; A, B, C: TAffineVector;
begin
  L := Sub_004A3264(Sub_004A2504(S1, V));
  if 1E-5 < L then
    L := Sqrt(L)
  else
  begin
    Result := False;
    O := V;
    Exit;
  end;
  A := V;
  B := S2;
  Result := P.Sub_0084B714(A, B, L, O, C) <> 0;
  if not Result then
    O := Sub_004A2338(V, Sub_004A368C(S2, L));
end;

function TXFormationLogicBase.Sub_0079DF90(const P: TAffineVector; const U: TAffineVector; B: TXStretchGroupCollection): Single;
var E: TXGroup; A, D: Single; I: Integer; V: TAffineVector;
begin
  Result := -3.4E38;
  for I := 0 to B.Sub_0079AF6C - 1 do
  begin
    E := B.Sub_0079AF38(I);
    A := Sub_00791F04(E, 0);
    Sub_00791F28(E);
    D := Sub_004A3910(P, E.FField0822);
    if D > Result then Result := D;
    V := Sub_004A2338(E.FField0822, Sub_004A368C(E.FField0821, A / 2));
    D := Sub_004A3910(P, V);
    if D > Result then Result := D;
    V := Sub_004A2338(E.FField0822, Sub_004A368C(E.FField0821, -A / 2));
    D := Sub_004A3910(P, V);
    if D > Result then Result := D;
  end;
end;

procedure TXFormationLogicBase.Process(G: TXStretchGroupCollection);
var Y, X: Integer; A: Single; R: TAffineVector; C: TAffineVector; I: Integer; It: TXGroup;
begin
  for I := 0 to G.Sub_0079AF6C - 1 do
  begin
    PByte(@G.Sub_0079AF38(I).FField0825)^ := Byte(G.Member0004);
    G.Sub_0079AF38(I).FStretchWallMode := False;
  end;
  for I := 0 to G.Sub_0079AF6C - 1 do
    G.Sub_0079AF38(I).FPositionChanged := True;
  if (FCollisionInterface.FWorld = nil) or TXWorld(FCollisionInterface.FWorld).FPathGridDirty then
  begin
    FCollisionInterface.SetWorld(TXPlayer(G.Owner).Sub_0078E2D4);
    Y := TXWorld(FCollisionInterface.FWorld).FWidth;
    X := TXWorld(FCollisionInterface.FWorld).FHeight;
    FCollisionInterface.FPath.Sub_0085C838(0, 0, X, Y);
    TXWorld(FCollisionInterface.FWorld).FPathGridDirty := False;
  end;
  FGroups := G;
  FGroups.Completed := False;
  Sub_0079E360;
  if G.Sub_0079AF6C = 0 then Exit;
  for I := FGroups.Sub_0079AF6C - 1 downto 0 do
  begin
    It := FGroups.Sub_0079AF38(I);
    if (It.Fpriority <> 0) and (It.Fpriority <> 2) and (It.Fpriority <> 1) and (It.Fpriority <> 3) then It.Fpriority := 0;
    if It.CountGameObjects <= 0 then FGroups.Sub_0079AEBC(I);
  end;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    It := FGroups.Sub_0079AF38(I);
    Sub_00791DE8(It);
    It.FField0819 := It.FGameObjectsGrid.Width;
  end;
  Sub_0079D220;
  Sub_0079D224(FPosition);
  if not FUseDirection then
    Sub_0079D4D8
  else
    for I := 0 to FGroups.Sub_0079AF6C - 1 do
      FGroups.Sub_0079AF38(I).FField0822 := FGroups.Sub_0079AF38(I).Sub_007B4FA4(FGroups.Member0004);
  R := FDirection;
  Sub_004A3A84(R, YVector, -Pi / 2);
  Sub_0079B69C;
  Sub_0079B6F0(R);
  A := Sub_004A6520(Sub_004A67B8(Sub_004A3528(XVector, R)));
  C := Sub_004A2A60(R, XVector);
  if C[1] >= 0 then A := 360 - A;
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    It := FGroups.Sub_0079AF38(I);
    It.FField0820 := A - 180;
  end;
end;

procedure TXFormationLogicBase.Sub_0079E360;
var S0, S4: Single; L0, I1: Integer; T0: TXGroup;
begin
  if FMaxWidth > 0.0 then
  begin
    S0 := 0;
    S4 := 0;
    L0 := FGroups.Sub_0079AF6C;
    for I1 := 0 to L0 - 1 do
    begin
      T0 := FGroups.Sub_0079AF38(I1);
      if T0.Fpriority = 1 then
        S4 := T0.FGameObjectsGrid.Width * T0.FMinX * T0.FMinY * T0.FGameObjectsGrid.Height + S4
      else
        S0 := T0.FGameObjectsGrid.Width * T0.FMinX * T0.FMinY * T0.FGameObjectsGrid.Height + S0;
    end;
    FOtherKindsWidth := FMaxWidth * S0 / (S0 + S4);
    FKindOneWidth := FMaxWidth * S4 / (S0 + S4);
  end
  else
  begin
    FOtherKindsWidth := 0.0;
    FKindOneWidth := 0.0;
  end;
end;

{ Shared body of the classic formations (native 0x79E428 and 0x79E6F0 have the same recovered body). }
procedure TXFormationLogicBase.Sub_ClassicTail(E: TXStretchGroupCollection);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TAffineVector;
begin
  begin
    if Sub_0079DD60 then Exit;
    FGroups.Completed := True;
    Dir := FDirection;
    Sub_004A3A84(Dir, YVector, -1.5707963705);
    Sub_0079C340(FPosition, Dir, 0, FOtherKindsWidth);
    Q := Sub_0079BE44(FPosition, Dir, 0);
    Sub_0079C340(Q, Dir, 2, FOtherKindsWidth);
    Q2 := Sub_0079BE44(Q, Dir, 2);
    Sub_0079C340(Q2, Dir, 3, FOtherKindsWidth);
    if (Sub_0079BDC0(0) = 0) and (Sub_0079BDC0(2) = 0) then
      Q := Q2
    else if Sub_0079BDC0(2) = 0 then
      Q := FPosition;
    if Sub_0079BDC0(0) + Sub_0079BDC0(2) + Sub_0079BDC0(3) = 0 then
      Sub_0079C340(FPosition, Dir, 1, FMaxWidth)
    else
    begin
      Sub_0079BFA4(Q, Dir, 0, L00, L0C);
      Sub_0079BFA4(Q, Dir, 2, L18, L24);
      Sub_0079BFA4(Q, Dir, 3, L30, L3C);
      if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L18) then L00 := L18;
      if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L30) then L00 := L30;
      if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L24) then L0C := L24;
      if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L3C) then L0C := L3C;
      Sub_0079C6B8(L00, L0C, Dir, 1);
    end;
    Sub_0079DCC4;
    E.Completed := True;
  end;
end;

procedure TXFormationLogicClassicDefence.Process(E: TXStretchGroupCollection);
begin
  { PORT: the recovered carrier of 0x79E428 is the same as 0x79E6F0 (711 vs 714 bytes); kept as recovered }
  inherited Process(E);
  Sub_ClassicTail(E);
end;

procedure TXFormationLogicClassicAttack.Process(E: TXStretchGroupCollection);
begin
  inherited Process(E);
  Sub_ClassicTail(E);
end;

procedure TXFormationLogicDeepDefence.Process(A: TXStretchGroupCollection);
var V, Dir, W: TAffineVector;
begin
  inherited Process(A);
  if not Sub_0079DD60 then
  begin
    FGroups.Completed := True;
    Dir := FDirection;
    Sub_004A3A84(Dir, YVector, -Pi / 2);
    Sub_0079C340(FPosition, Dir, 2, FMaxWidth);
    V := Sub_0079BE44(FPosition, Dir, 2);
    Sub_0079C340(V, Dir, 0, FMaxWidth);
    if Sub_0079BDC0(0) = 0 then V := Sub_0079BE44(FPosition, Dir, 2);
    W := Sub_0079BE44(V, Dir, 0);
    V := W;
    Sub_0079C340(V, Dir, 1, FMaxWidth);
    W := Sub_0079BE44(V, Dir, 1);
    V := W;
    Sub_0079C340(V, Dir, 3, FMaxWidth);
    Sub_0079DCC4;
    A.Completed := True;
  end;
end;

procedure TXFormationLogicDeepAttack.Process(P: TXStretchGroupCollection);
var A, B: TAffineVector;
begin
  inherited Process(P);
  if not Sub_0079DD60 then
  begin
    FGroups.Completed := True;
    B := FDirection;
    Sub_004A3A84(B, YVector, -Pi / 2);
    Sub_0079C340(FPosition, B, 1, FMaxWidth);
    A := Sub_0079BE44(FPosition, B, 1);
    Sub_0079C340(A, B, 0, FMaxWidth);
    if Sub_0079BDC0(0) = 0 then A := Sub_0079BE44(FPosition, B, 1);
    A := Sub_0079BE44(A, B, 0);
    Sub_0079C340(A, B, 2, FMaxWidth);
    A := Sub_0079BE44(A, B, 2);
    Sub_0079C340(A, B, 3, FMaxWidth);
    Sub_0079DCC4;
    P.Completed := True;
  end;
end;

procedure TXFormationLogicRightFlankDefence.Process(E: TXStretchGroupCollection);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TAffineVector;
begin
  inherited Process(E);
  if Sub_0079DD60 then Exit;
  FGroups.Completed := True;
  Dir := FDirection;
  Sub_004A3A84(Dir, YVector, -1.5707963705);
  Sub_0079C340(FPosition, Dir, 2, FOtherKindsWidth);
  Q := Sub_0079BE44(FPosition, Dir, 2);
  Sub_0079C340(Q, Dir, 0, FOtherKindsWidth);
  Q2 := Sub_0079BE44(Q, Dir, 0);
  Sub_0079C340(Q2, Dir, 3, FOtherKindsWidth);
  if (Sub_0079BDC0(0) = 0) and (Sub_0079BDC0(2) = 0) then
    Q := Q2
  else if Sub_0079BDC0(0) = 0 then
    Q := FPosition;
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) + Sub_0079BDC0(3) = 0 then
    Sub_0079C340(FPosition, Dir, 1, FMaxWidth)
  else
  begin
    Sub_0079BFA4(Q, Dir, 0, L00, L0C);
    Sub_0079BFA4(Q, Dir, 2, L18, L24);
    Sub_0079BFA4(Q, Dir, 3, L30, L3C);
    if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L18) then L00 := L18;
    if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L30) then L00 := L30;
    Sub_0079C7BC(L00, Dir, 1);
  end;
  Sub_0079DCC4;
  E.Completed := True;
end;

procedure TXFormationLogicRightFlankAttack.Process(E: TXStretchGroupCollection);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TAffineVector;
begin
  inherited Process(E);
  if Sub_0079DD60 then Exit;
  FGroups.Completed := True;
  Dir := FDirection;
  Sub_004A3A84(Dir, YVector, -1.5707963705);
  Sub_0079C340(FPosition, Dir, 0, FOtherKindsWidth);
  Q := Sub_0079BE44(FPosition, Dir, 0);
  Sub_0079C340(Q, Dir, 2, FOtherKindsWidth);
  Q2 := Sub_0079BE44(Q, Dir, 2);
  Sub_0079C340(Q2, Dir, 3, FOtherKindsWidth);
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) = 0 then
    Q := Q2
  else if Sub_0079BDC0(2) = 0 then
    Q := FPosition;
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) + Sub_0079BDC0(3) = 0 then
    Sub_0079C340(FPosition, Dir, 1, FMaxWidth)
  else
  begin
    Sub_0079BFA4(Q, Dir, 0, L00, L0C);
    Sub_0079BFA4(Q, Dir, 2, L18, L24);
    Sub_0079BFA4(Q, Dir, 3, L30, L3C);
    if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L18) then L00 := L18;
    if Sub_004A3910(Q, L00) < Sub_004A3910(Q, L30) then L00 := L30;
    Sub_0079C7BC(L00, Dir, 1);
    Sub_0079DCC4;
  end;
  E.Completed := True;
end;

procedure TXFormationLogicLeftFlankDefence.Process(E: TXStretchGroupCollection);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TAffineVector;
begin
  inherited Process(E);
  if Sub_0079DD60 then Exit;
  FGroups.Completed := True;
  Dir := FDirection;
  Sub_004A3A84(Dir, YVector, -1.5707963705);
  Sub_0079C340(FPosition, Dir, 2, FOtherKindsWidth);
  Q := Sub_0079BE44(FPosition, Dir, 2);
  Sub_0079C340(Q, Dir, 0, FOtherKindsWidth);
  Q2 := Sub_0079BE44(Q, Dir, 0);
  Sub_0079C340(Q2, Dir, 3, FOtherKindsWidth);
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) = 0 then
    Q := Q2
  else if Sub_0079BDC0(0) = 0 then
    Q := FPosition;
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) + Sub_0079BDC0(3) = 0 then
    Sub_0079C340(FPosition, Dir, 1, FMaxWidth)
  else
  begin
    Sub_0079BFA4(Q, Dir, 0, L00, L0C);
    Sub_0079BFA4(Q, Dir, 2, L18, L24);
    Sub_0079BFA4(Q, Dir, 3, L30, L3C);
    if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L24) then L0C := L24;
    if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L3C) then L0C := L3C;
    Sub_0079C83C(L0C, Dir, 1);
  end;
  Sub_0079DCC4;
  E.Completed := True;
end;

procedure TXFormationLogicLeftFlankAttack.Process(E: TXStretchGroupCollection);
var L00, L0C, L18, L24, L30, L3C, Q, Q2, Dir: TAffineVector;
begin
  inherited Process(E);
  if Sub_0079DD60 then Exit;
  FGroups.Completed := True;
  Dir := FDirection;
  Sub_004A3A84(Dir, YVector, -1.5707963705);
  Sub_0079C340(FPosition, Dir, 0, FOtherKindsWidth);
  Q := Sub_0079BE44(FPosition, Dir, 0);
  Sub_0079C340(Q, Dir, 2, FOtherKindsWidth);
  Q2 := Sub_0079BE44(Q, Dir, 2);
  Sub_0079C340(Q2, Dir, 3, FOtherKindsWidth);
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) = 0 then
    Q := Q2
  else if Sub_0079BDC0(2) = 0 then
    Q := FPosition;
  if Sub_0079BDC0(0) + Sub_0079BDC0(2) + Sub_0079BDC0(3) = 0 then
    Sub_0079C340(FPosition, Dir, 1, FMaxWidth)
  else
  begin
    Sub_0079BFA4(Q, Dir, 0, L00, L0C);
    Sub_0079BFA4(Q, Dir, 2, L18, L24);
    Sub_0079BFA4(Q, Dir, 3, L30, L3C);
    if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L24) then L0C := L24;
    if Sub_004A3910(Q, L0C) < Sub_004A3910(Q, L3C) then L0C := L3C;
    Sub_0079C83C(L0C, Dir, 1);
  end;
  Sub_0079DCC4;
  E.Completed := True;
end;

procedure TXFormationLogicBase.Sub_0079F564(const X: TAffineVector);
var T: TAffineVector; I: Integer; E: TXGroup;
begin
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    E := FGroups.Sub_0079AF38(I);
    T := LineProject(E.FField0822, FPosition, X);
    E.FTagFloat := Sub_004A3910(T, FPosition);
  end;
  I := 0;
  while I < FGroups.Sub_0079AF6C - 1 do
  begin
    if FGroups.Sub_0079AF38(I).FTagFloat > FGroups.Sub_0079AF38(I + 1).FTagFloat then
    begin
      FGroups.Sub_0079AF04(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
  I := 0;
  while I < FGroups.Sub_0079AF6C - 1 do
  begin
    if (FGroups.Sub_0079AF38(I).Fpriority = 1) and (FGroups.Sub_0079AF38(I + 1).Fpriority <> 1) then
    begin
      FGroups.Sub_0079AF04(I, I + 1);
      Dec(I, 2);
    end;
    Inc(I);
    if I < 0 then I := 0;
  end;
end;

procedure TXFormationLogicBase.Sub_0079F668(const P1: TAffineVector; const P2: TAffineVector; A1: Single);
var L: Integer; V: TAffineVector; N, M: Integer;
begin
  V := P2;
  N := Sub_0079BE00(1);
  if N > 0 then
  begin
    L := 0;
    M := (N - 1) div 2 + (N - 1) mod 2 - 1;
    Sub_004A35D4(V, -1);
    Sub_0079CAD8(P1, V, L, M, A1 / 2);
    L := M + 1;
    M := N - 1;
    Sub_004A35D4(V, -1);
    Sub_0079CAD8(P1, V, L, M, A1 / 2);
  end;
end;

procedure TXFormationLogicLine.Process(G: TXStretchGroupCollection);
var D, A1, A2, B1, B2: TAffineVector;
begin
  inherited Process(G);
  if not Sub_0079DD60 then
  begin
    D := FDirection;
    Sub_004A3A84(D, YVector, -1.5707963705);
    Sub_0079F564(D);
    FGroups.Completed := True;
    Sub_0079F668(FPosition, D, FOtherKindsWidth);
    if Sub_0079BDC0(0) + Sub_0079BDC0(2) = 0 then
      Sub_0079C340(FPosition, D, 1, FMaxWidth)
    else
    begin
      Sub_0079BFA4(FPosition, D, 0, A1, A2);
      Sub_0079BFA4(FPosition, D, 2, B1, B2);
      if Sub_004A3910(FPosition, A1) < Sub_004A3910(FPosition, B1) then A1 := B1;
      if Sub_004A3910(FPosition, A2) < Sub_004A3910(FPosition, B2) then A2 := B2;
      Sub_0079C6B8(A1, A2, D, 1);
    end;
    Sub_0079DCC4;
  end;
end;

{ ---- TXFormationLogicAntiCover ---- }

function TXFormationLogicAntiCover.Sub_0079F8A0(I: Integer): TXGroup;
begin
  Result := FCovers.Sub_0079AF38(I);
end;

constructor TXFormationLogicAntiCover.Create;
begin
  inherited Create;
  FCovers := TXStretchGroupCollection.Create(nil);
  FBound4C := 2147483647;
  FBound54 := 2147483647;
  FBound50 := -2147483647;
  FBound58 := -2147483647;
  FField5C := 1;
end;

destructor TXFormationLogicAntiCover.Destroy;
begin
  FCovers.Destroy;
  inherited Destroy;
end;

procedure TXFormationLogicAntiCover.Sub_0079F948;
var I, J, K: Integer;
begin
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
    for J := I + 1 to FCovers.Sub_0079AF6C - 1 do
      if FCovers.Sub_0079AF38(J).FLastMovementTime > FCovers.Sub_0079AF38(I).FLastMovementTime then
        FCovers.Sub_0079AF04(I, J);
  K := 0;
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
    if Sub_0079F8A0(I).FPosCorrected then
    begin
      FCovers.Sub_0079AF04(I, K);
      Inc(K);
    end;
end;

function TXFormationLogicAntiCover.Sub_0079F9FC(A, B: TAffineVector; U: TXGroup; var Out: TXGroup): Boolean;
var
  H: Integer;
  S: Single;
  O10, O14: Single;
  O18: TObject;
  V3C, V48, V54, V60, V6C: TAffineVector;
  N, I: Integer;
  G: TXWallConstructor;
begin
  Result := True;
  I := TXWorld(FCollisionInterface.FWorld).FWidth;
  H := TXWorld(FCollisionInterface.FWorld).FHeight;
  N := Sub_004A6A5C(Sqrt(Sub_GridDensity(FGroups)));
  I := Sub_004A6AA0(N * A[0]) + I div 2;
  N := Sub_004A6AA0(N * A[2]) + H div 2;
  if not FCollisionInterface.Sub_0084A958(I, N) then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
    if Sub_0079F8A0(I).CountGameObjects > 0 then
      if Sub_0079F8A0(I) <> U then
      begin
        V3C[0] := -Sin(Sub_004A64E4(U.FField0820));
        V3C[1] := 0;
        V3C[2] := -Cos(Sub_004A64E4(U.FField0820));
        V48[0] := -Sin(Sub_004A64E4(Sub_0079F8A0(I).FField0820));
        V48[1] := 0;
        V48[2] := -Cos(Sub_004A64E4(Sub_0079F8A0(I).FField0820));
        if (Sub_0079F8A0(I).FPosCorrected or (Sub_0079F8A0(I).FTag > -1)) and
          U.Sub_007BEDC0(A, Sub_0079F8A0(I).FField0822, B, V48, Sub_0079F8A0(I)) then
        begin
          Result := False;
          Out := Sub_0079F8A0(I);
          Exit;
        end;
      end;
  V54 := A;
  V54[1] := V54[1] + 100;
  if TXProject(TXPlayer(U.GetPlayer).FPlayers.FProject).Sub_00716634(nil, V54, A, O18, V60) and TXGameObject(O18).Sub_007CD02C then
  begin
    Out := nil;
    Result := False;
    Exit;
  end;
  G := TXProject(TXPlayer(U.GetPlayer).FPlayers.FProject).FWallConstructor;
  for I := 0 to G.Member0045.Count - 1 do
  begin
    V54 := TXCastleWall(G.Member0045[I]).FStart;
    V60 := TXCastleWall(G.Member0045[I]).FEnd;
    V6C := Sub_004A2504(V60, V54);
    Sub_004A328C(V6C);
    S := TXCastleWall(G.Member0045[I]).FBlock.Size;
    S := 2 * S;
    V54 := Sub_004A2504(V54, Sub_004A368C(V6C, S));
    V60 := Sub_004A2338(V60, Sub_004A368C(V6C, S));
    if Sub_0050DFF8(O10, O14, V54[0], V54[2], V60[0], V60[2], A[0], A[2], U.FTargetPosition[0], U.FTargetPosition[2]) then
    begin
      Out := nil;
      Result := False;
      Exit;
    end;
  end;
end;

procedure TXFormationLogicAntiCover.Sub_0079FD94(P: TXGroup);
var
  W, H: Single;
  V1, V2: TAffineVector;
  Q: TXStretchQuad;
begin
  W := P.FGameObjectsGrid.Width * P.FMinX;
  H := P.FGameObjectsGrid.Height * P.FMinY;
  V1[0] := -Sin(Sub_004A64E4(P.FField0820));
  V1[1] := 0;
  V1[2] := -Cos(Sub_004A64E4(P.FField0820));
  V2 := V1;
  Sub_004A3A84(V2, YVector, Pi / 2);
  Q[0] := Sub_004A2338(P.FField0822, Sub_004A368C(V2, W / 2));
  Q[1] := Sub_004A2338(Q[0], Sub_004A368C(V1, -H));
  Q[2] := Sub_004A2338(Q[1], Sub_004A368C(V2, -W));
  Q[3] := Sub_004A2338(Q[2], Sub_004A368C(V1, H));
  FCollisionInterface.FPath.Sub_0085DB28(Q, FBound4C, FBound54, FBound50, FBound58);
end;

function TXFormationLogicAntiCover.Sub_0079FF4C(P1, P2: TXGroup; V: TAffineVector; Depth: Integer): Boolean;
var
  A1, A2, B1, B2: Single;
  Order: array[0..3] of Byte;
  R, W, Save, NV: TAffineVector;
  A: array[0..3] of TXGroup;
  I: Integer;
begin
  Result := False;
  if P2 = nil then Exit;
  for I := 0 to 3 do A[I] := nil;
  if not P2.FCircularBuilded then
  begin
    A1 := P2.FGameObjectsGrid.Width * P2.FMinX;
    A2 := P2.FGameObjectsGrid.Height * P2.FMinY;
  end
  else
  begin
    A1 := P2.Sub_007BED44 * 2;
    A2 := A1;
  end;
  if not P1.FCircularBuilded then
  begin
    B1 := P1.FGameObjectsGrid.Width * P1.FMinX;
    B2 := P1.FGameObjectsGrid.Height * P1.FMinY;
  end
  else
  begin
    B1 := P1.Sub_007BED44 * 2;
    B2 := B1;
  end;
  W := V;
  Sub_004A3A84(W, YVector, Pi / 2);
  Order[0] := P2.Sub_007BF7F0(P1.FPosition[0], P1.FPosition[2], 30);
  case Order[0] of
    1: begin Order[1] := 3; Order[2] := 2; Order[3] := 0; end;
    3: begin Order[1] := 1; Order[2] := 2; Order[3] := 0; end;
    0: begin Order[1] := 2; Order[2] := 1; Order[3] := 3; end;
    2: begin Order[1] := 0; Order[2] := 1; Order[3] := 3; end;
  end;
  for I := 0 to 3 do
  begin
    case Order[I] of
      1: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, -(A1 / 2 + B1 / 2 + FMinDistance)));
      3: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, A1 / 2 + B1 / 2 + FMinDistance));
      0: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, -(A2 + FMinDistance)));
      2: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, B2 + FMinDistance));
    end;
    if Sub_0079F9FC(R, V, P1, A[I]) then
    begin
      P1.FField0822 := R;
      P1.FField0820 := Sub_004A6520(Sub_0050DBF0(-V[0], -V[2]));
      P1.FField0821 := W;
      Sub_0079FD94(P1);
      P1.FTagFloat := 0;
      Result := True;
      Exit;
    end;
  end;
  case Order[0] of
    1: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, -(A1 / 2 + B1 / 2 + FMinDistance)));
    3: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, A1 / 2 + B1 / 2 + FMinDistance));
    0: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, -(A2 + FMinDistance)));
    2: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, B2 + FMinDistance));
  end;
  Save := P1.FField0822;
  for I := 0 to 3 do
  begin
    case Order[I] of
      1: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, -(A1 / 2 + B1 / 2 + FMinDistance)));
      3: R := Sub_004A2338(P2.FField0822, Sub_004A368C(W, A1 / 2 + B1 / 2 + FMinDistance));
      0: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, -(A2 + FMinDistance)));
      2: R := Sub_004A2338(P2.FField0822, Sub_004A368C(V, B2 + FMinDistance));
    end;
    P1.FField0822 := R;
    if (A[I] <> nil) and (Depth + 1 < 3) then
    begin
      NV[0] := -Sin(Sub_004A64E4(A[I].FField0820));
      NV[1] := 0;
      NV[2] := -Cos(Sub_004A64E4(A[I].FField0820));
      W := NV;
      Sub_004A3A84(W, YVector, Pi / 2);
      if Sub_0079FF4C(P1, A[I], NV, Depth + 1) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;

{ 0x7A0548: places the groups of G around the groups that are already standing (the covers); the first group
  keeps its target position, every other group that intersects a placed one is moved beside it. }
procedure TXFormationLogicAntiCover.Process(G: TXStretchGroupCollection);
var
  I, CurIdx: Integer;
  Cur, P, E, X: TXGroup;
  MaxTime: Single;
  Flag: Boolean;
  V14, V20, V2C, V38, V44, V50, V5C: TAffineVector;
  Groups: TXGroups;
begin
  for I := 0 to G.Sub_0079AF6C - 1 do
  begin
    G.Sub_0079AF38(I).FPositionChanged := False;
    G.Sub_0079AF38(I).FStretchWallMode := False;
    G.Sub_0079AF38(I).Sub_007B26CC;
  end;
  FGroups := G;
  G.Completed := False;
  if G.Sub_0079AF6C - 1 < 0 then Exit;
  if (FCollisionInterface.FWorld = nil) or TXWorld(FCollisionInterface.FWorld).FPathGridDirty then
  begin
    FCollisionInterface.SetWorld(TXPlayer(G.Owner).Sub_0078E2D4);
    FCollisionInterface.FPath.Sub_0085C838(0, 0, TXWorld(FCollisionInterface.FWorld).FHeight,
      TXWorld(FCollisionInterface.FWorld).FWidth);
    TXWorld(FCollisionInterface.FWorld).FPathGridDirty := False;
  end;
  FBound4C := 2147483647;
  FBound54 := 2147483647;
  FBound50 := -2147483647;
  FBound58 := -2147483647;
  FField5C := 1;
  FCovers.Sub_0079AEA8;
  for I := 0 to G.Sub_0079AF6C - 1 do
  begin
    FCovers.Sub_0079ADDC(G.Sub_0079AF38(I));
    G.Sub_0079AF38(I).FTag := -1;
  end;
  Flag := False;
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
    if not Sub_0079F8A0(I).FPosCorrected then
    begin
      Flag := True;
      Break;
    end;
  if not Flag then Exit;
  Sub_0079F948;
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
  begin
    Sub_0079F8A0(I).Sub_007B3C28;
    E := Sub_0079F8A0(I);
    Sub_00791DE8(E);
    V2C := Sub_0079F8A0(I).FTargetDirection;
    Sub_0079F8A0(I).FField0820 := Sub_004A6520(Sub_0050DBF0(-V2C[0], -V2C[2]));
    if not Sub_0079F8A0(I).FCircularBuilded then
      V5C := Sub_0079F8A0(I).Sub_007B4FA4(FGroups.Member0004)
    else
      V5C := Sub_0079F8A0(I).Sub_007B4F58(FGroups.Member0004);
    Sub_0079F8A0(I).FField0822 := V5C;
    V20 := V2C;
    Sub_004A3A84(V20, YVector, Pi / 2);
    Sub_0079F8A0(I).FField0821 := V20;
    E.FField0819 := E.FGameObjectsGrid.Width;
  end;
  { the standing groups of the player that are not moved by this order are covers as well }
  Groups := TXGroups(TXPlayer(FGroups.Owner).FGroups);
  for I := 0 to Groups.Count - 1 do
    if (FCovers.Sub_0079AF74(Groups.Sub_007C00F0(I)) = -1) and (Groups.Sub_007C00F0(I).FMovementGameObjects = 0) then
    begin
      Groups.Sub_007C00F0(I).Sub_007B3C28;
      FCovers.Sub_0079ADDC(Groups.Sub_007C00F0(I));
      Groups.Sub_007C00F0(I).FTag := 1;
    end;
  FCovers.Sub_0079B074;
  MaxTime := -3.4E38;
  Cur := nil;
  for I := 0 to FCovers.Sub_0079AF6C - 1 do
    if Sub_0079F8A0(I).FPosCorrected and (Sub_0079F8A0(I).FTag = -1) then
    begin
      Cur := Sub_0079F8A0(I);
      Break;
    end;
  if Cur = nil then
    for I := 0 to FCovers.Sub_0079AF6C - 1 do
      if (Sub_0079F8A0(I).FTag = -1) and (Sub_0079F8A0(I).FLastMovementTime > MaxTime) then
      begin
        MaxTime := Sub_0079F8A0(I).FLastMovementTime;
        Cur := Sub_0079F8A0(I);
      end;
  V14 := Cur.FTargetDirection;
  V20 := V14;
  Sub_004A3A84(V20, YVector, Pi / 2);
  Cur.FTag := 0;
  Cur.FField0820 := Sub_004A6520(Sub_0050DBF0(-V14[0], -V14[2]));
  Cur.FField0821 := V20;
  Sub_0079FD94(Cur);
  CurIdx := 0;
  repeat
    P := nil;
    for I := 0 to FCovers.Sub_0079AF6C - 1 do
      if Sub_0079F8A0(I).FTag = 0 then
      begin
        P := Sub_0079F8A0(I);
        CurIdx := I;
        Break;
      end;
    if P = nil then
      for I := 0 to FCovers.Sub_0079AF6C - 1 do
        if Sub_0079F8A0(I).FPosCorrected and (Sub_0079F8A0(I).FTag = -1) then
        begin
          P := Sub_0079F8A0(I);
          CurIdx := I;
          Cur := P;
          V14 := Cur.FTargetDirection;
          V20 := V14;
          Sub_004A3A84(V20, YVector, Pi / 2);
          Break;
        end;
    if P = nil then
      for I := 0 to FCovers.Sub_0079AF6C - 1 do
        if (Sub_0079F8A0(I).FTag = -1) and not Sub_0079F8A0(I).FPosCorrected then
        begin
          P := Sub_0079F8A0(I);
          CurIdx := I;
          Cur := P;
          V14 := Cur.FTargetDirection;
          V20 := V14;
          Sub_004A3A84(V20, YVector, Pi / 2);
          Break;
        end;
    if (P = nil) or (P.Sub_007B1F4C = 0) then Break;
    for I := 0 to FCovers.Sub_0079AF6C - 1 do
    begin
      if I = CurIdx then Continue;
      if Sub_0079F8A0(I).Sub_007B1F4C <= 0 then Continue;
      if Sub_0079F8A0(I).FTag <> -1 then Continue;
      if Sub_0079F8A0(I).FPosCorrected then Continue;
      V2C[0] := -Sin(Sub_004A64E4(P.FField0820));
      V2C[1] := 0;
      V2C[2] := -Cos(Sub_004A64E4(P.FField0820));
      V38[0] := -Sin(Sub_004A64E4(Sub_0079F8A0(I).FField0820));
      V38[1] := 0;
      V38[2] := -Cos(Sub_004A64E4(Sub_0079F8A0(I).FField0820));
      if not P.FCircularBuilded then
        V44 := P.FField0822
      else
        V44 := P.Sub_007B4F58(FGroups.Member0004);
      if not Sub_0079F8A0(I).FCircularBuilded then
        V50 := Sub_0079F8A0(I).FField0822
      else
        V50 := Sub_0079F8A0(I).Sub_007B4F58(FGroups.Member0004);
      if P.Sub_007BEDC0(V44, V50, V2C, V38, Sub_0079F8A0(I)) then
      begin
        if Sub_0079FF4C(Sub_0079F8A0(I), P, V14, 0) then
          Sub_0079F8A0(I).FPositionChanged := True;
        Sub_0079F8A0(I).FTag := 0;
      end;
    end;
    P.FTag := 1;
    Flag := False;
    for I := 0 to FCovers.Sub_0079AF6C - 1 do
      if Sub_0079F8A0(I).FTag < 1 then
      begin
        Flag := True;
        Break;
      end;
  until not Flag;
  FGroups.Completed := True;
  for I := G.Sub_0079AF6C to FCovers.Sub_0079AF6C - 1 do
    FCovers.Infos.Sub_0079AC88(I).Sub_0079211C;
  FCollisionInterface.FPath.Sub_0085C838(FBound4C, FBound54, FBound50, FBound58);
end;

{ ---- TXFormationLogicPointDot ---- }

constructor TXFormationLogicPointDot.Create;
begin
  inherited Create;
end;

procedure TXFormationLogicPointDot.Process(L: TXStretchGroupCollection);
var V, W: TAffineVector; I: Integer; O: TXGroup;
begin
  for I := 0 to L.Sub_0079AF6C - 1 do
  begin
    L.Sub_0079AF38(I).FPositionChanged := True;
    PByte(@L.Sub_0079AF38(I).FField0825)^ := Byte(L.Member0004);
    L.Sub_0079AF38(I).FStretchWallMode := False;
  end;
  FGroups := L;
  FGroups.Completed := False;
  if L.Sub_0079AF6C <> 0 then
  begin
    for I := FGroups.Sub_0079AF6C - 1 downto 0 do
    begin
      O := FGroups.Sub_0079AF38(I);
      if O.CountGameObjects <= 0 then
        FGroups.Sub_0079AEBC(I)
      else
      begin
        Sub_00791DE8(O);
        O.FField0819 := O.FGameObjectsGrid.Width;
        O.FField0822 := FPosition;
        V := Sub_00510528(FPosition, O.FPosition);
        O.FField0820 := Sub_004A67B8(Sub_004A3528(ZVector, V));
        W := Sub_004A2A60(V, ZVector);
        if W[1] >= 0 then O.FField0820 := 2 * Pi - O.FField0820;
        O.FField0820 := Sub_004A6520(O.FField0820);
        W := Sub_004A3C30(V, 1.5707964);
        O.FField0821 := W;
        PByte(@O.FField0825)^ := Byte(L.Member0004);
      end;
    end;
    FGroups.Completed := True;
  end;
end;

procedure TXFormationLogicPointDot.Sub_0079D4D8;
begin
  { native 0x7A1050: empty }
end;

{ ---- TXFormationLogicRotate ---- }

constructor TXFormationLogicRotate.Create;
begin
  inherited Create;
  FReactionRadius := 0;
  FAlignPosition := False;
  FAlignDefDirection := True;
  FBlockRadius := 0;
  FDefaultDirection := XVector;
  FSamplingDirRadius := 0;
  FDeltaAngle := 0;
  FFindFreePosition := True;
  FUsePointFormation := True;
  FUseLinesFormation := True;
  FDirection := NullVector;
  FShift := 0;
  FRowShift := 0;
  FField0475 := 1E-6;
  FMaxGroupsDist := 0;
  FMaxGroupsAngle := -1;
  FUseReflect := False;
  FStaticDir := False;
  FCenter := NullVector;
  FPreviousDirection := NullVector;
  FField0222 := NullVector;
end;

function TXFormationLogicRotate.Sub_007A1170(O: TXGroup): TAffineVector;
var H: Single; T: TAffineVector;
begin
  H := O.FGameObjectsGrid.Height * O.FMinY / 2;
  T := Sub_004A368C(O.FTargetDirection, H);
  Result := Sub_004A2504(O.FTargetPosition, T);
end;

procedure TXFormationLogicRotate.Sub_007A11B8(A, B, C: TAffineVector; I1, I2: Integer; MaxD: Single; var H: Single);
var L8, LC, L10, L14: Single; R, P: TAffineVector; S, I: Integer; O: TXGroup;
begin
  R := Sub_004A3C30(C, 1.57079637050628662109375);
  L10 := Sub_00792458(Self, R);
  P := A;
  I1 := Sub_004A6E54(I1, 0, FGroups.Sub_0079AF6C - 1);
  I2 := Sub_004A6E54(I2, 0, FGroups.Sub_0079AF6C - 1);
  if I1 < I2 then
    S := 1
  else if I1 > I2 then
    S := -1
  else
    S := 0;
  I := I1;
  repeat
    O := FGroups.Sub_0079AF38(I);
    if O.FUnknown108 = 0 then
    begin
      L8 := O.FGameObjectsGrid.Width * O.FMinX;
      LC := O.FGameObjectsGrid.Height * O.FMinY;
      L14 := Sub_005103E0(P, A) + L8;
      if L14 > MaxD then
        Exit;
      R := Sub_004A2338(P, Sub_004A368C(B, L8 / 2));
      O.FField0822 := R;
      O.FField0820 := L10;
      O.FField0821 := C;
      O.FUnknown108 := 1;
      P := Sub_004A2338(P, Sub_004A368C(B, L8 + FShift));
      if LC > H then
        H := LC;
    end;
    I := I + S;
    if S = 0 then
      Exit;
  until (I - I2) * S > 0;
end;

procedure TXFormationLogicRotate.Sub_007A13A0(B: Boolean);
var L4, A8, LC, L10: Single; R: TXPathCell; F: Boolean; V20, V2C, V38, V44, V50, V5C: TAffineVector;
  I: Integer; E: TXGroup; M: TXCollisionInterface;
begin
  V2C := Sub_004A3C30(FField0222, -Pi / 2);
  LC := Sub_00792458(Self, FField0222);
  A8 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(FPreviousDirection, FField0222)));
  V44 := Sub_004A2A60(FPreviousDirection, FField0222);
  if V44[1] > 0 then A8 := 360 - A8;
  if FUseReflect then FDirectionInverted := Sub_004A29D0(FField0222, FPreviousDirection) < 0 else FDirectionInverted := False;
  F := FGroups.Sub_0079B1A0(4);
  for I := 0 to FGroups.Sub_0079AF6C - 1 do
  begin
    E := FGroups.Sub_0079AF38(I);
    if E.FGameObjectsGrid.Member1135 <> 4 then
    begin
      if not FStaticDir then
      begin
        E.FField0820 := LC;
        E.FField0821 := V2C;
      end
      else if F then
      begin
        E.FField0820 := Sub_00792458(Self, FPreviousDirection);
        V5C := Sub_004A3C30(FPreviousDirection, -Pi / 2);
        E.FField0821 := V5C;
      end
      else
      begin
        E.FField0820 := LC;
        E.FField0821 := V2C;
      end;
      E.FField0822 := FPosition;
    end
    else
    begin
      L10 := Sub_004A6520(Sub_004A67B8(Sub_004A3528(E.FTargetDirection, FPreviousDirection)));
      V44 := Sub_004A2A60(E.FTargetDirection, FPreviousDirection);
      if V44[1] > 0 then L10 := 360 - L10;
      if FAlignPosition then V38 := Sub_007A1170(FGroups.Sub_0079AF38(I))
      else V38 := FGroups.Sub_0079AF38(I).FTargetPosition;
      V20 := Sub_004A2504(V38, FCenter);
      if not FStaticDir then
      begin
        Sub_004A3B9C(V20, -Sub_004A64E4(A8));
        if FDirectionInverted then Sub_004A359C(V20);
        E.FField0820 := LC + L10;
        V5C := Sub_004A3C30(V2C, Sub_004A64E4(L10));
        E.FField0821 := V5C;
      end
      else
      begin
        E.FField0820 := Sub_00792458(Self, E.FTargetDirection);
        V5C := Sub_004A3C30(E.FTargetDirection, -Pi / 2);
        E.FField0821 := V5C;
      end;
      V5C := Sub_004A2338(FPosition, V20);
      E.FField0822 := V5C;
    end;
    if FAlignPosition then
    begin
      L4 := E.FGameObjectsGrid.Height * E.FMinY / 2;
      if FDirectionInverted then V20 := Sub_007924E0(Self, Pi + E.FField0820)
      else V20 := Sub_007924E0(Self, E.FField0820);
      V50 := Sub_004A368C(V20, L4);
      V5C := Sub_004A2338(E.FField0822, V50);
      E.FField0822 := V5C;
    end;
  end;
  if B then
  begin
    TXWorld(FCollisionInterface.FWorld).Sub_007D9374(FPosition, R);
    M := FCollisionInterface;
    if not M.Sub_0084A7D8(R.X, R.Y) then
      if FCollisionInterface.Sub_0084A5A4(FPosition, V38, -1) then
        FPosition := V38;
  end;
  FGroups.Completed := True;
  FStretchResult := 1;
end;

procedure TXFormationLogicRotate.Sub_007A182C;
var
  Idx, Cnt: Integer;
  W, Ang, S10, H: Single;
  V18, V24, V30, V3C, P48: TAffineVector;
  I, N: Integer;
  G: TXGroup;
begin
  V3C := Sub_004A3C30(FField0222, -Pi / 2);
  Ang := Sub_00792458(Self, FField0222);
  FGroups.Sub_0079B0A0(FPreviousDirection);
  for I := FGroups.Sub_0079AF6C - 1 downto 0 do
    FGroups.Sub_0079AF38(I).FUnknown108 := 0;
  N := FGroups.Sub_0079AF6C;
  P48 := FPosition;
  while N > 0 do
  begin
    Cnt := 0;
    Idx := -1;
    for I := 0 to FGroups.Sub_0079AF6C - 1 do
      if FGroups.Sub_0079AF38(I).FUnknown108 = 0 then
      begin
        Inc(Cnt);
        if (N + 1) div 2 = Cnt then
        begin
          Idx := I;
          Break;
        end;
      end;
    if Idx < 0 then Break;
    G := FGroups.Sub_0079AF38(Idx);
    G.FField0822 := P48;
    G.FField0820 := Ang;
    G.FField0821 := V3C;
    G.FUnknown108 := 1;
    if N > 1 then
    begin
      G := FGroups.Sub_0079AF38(Idx);
      W := G.FGameObjectsGrid.Width * G.FMinX;
      H := G.FGameObjectsGrid.Height * G.FMinY;
      V18 := Sub_004A2338(P48, Sub_004A368C(V3C, W / 2 + FShift));
      V24 := Sub_004A2338(P48, Sub_004A368C(V3C, -W / 2 - FShift));
      S10 := FMaxWidth / 2 - W / 2 - FShift;
      V30 := V3C;
      if Idx > 0 then
        Sub_007A11B8(V18, V30, V3C, Idx - 1, 0, S10, H);
      Sub_004A359C(V30);
      if FGroups.Sub_0079AF6C - 1 > Idx then
        Sub_007A11B8(V24, V30, V3C, Idx + 1, FGroups.Sub_0079AF6C - 1, S10, H);
      P48 := Sub_004A2504(P48, Sub_004A368C(FField0222, H + FRowShift));
    end;
    N := 0;
    for I := FGroups.Sub_0079AF6C - 1 downto 0 do
      if FGroups.Sub_0079AF38(I).FUnknown108 = 0 then Inc(N);
  end;
  for I := FGroups.Sub_0079AF6C - 1 downto 0 do
  begin
    G := FGroups.Sub_0079AF38(I);
    if G.FUnknown108 = 0 then
    begin
      G.FField0822 := FPosition;
      G.FField0820 := Ang;
      G.FField0821 := V3C;
    end;
  end;
  FGroups.Completed := True;
  FStretchResult := 1;
end;

procedure TXFormationLogicRotate.Process(G: TXStretchGroupCollection);
begin
  { native 0x7A1BA8 }
  Sub_007A1BB0(G, True);
end;

procedure TXFormationLogicRotate.Sub_007A1BB0(P: TXStretchGroupCollection; B: Boolean);
var
  D, T: Single;
  F3, F0, F1, F2: Boolean;
  PA, PB, Tmp, Sum: TAffineVector;
  N, X, Y, I, J, Cnt: Integer;
  It: TXGroup;
  L: TXStretchGroupCollection;
  R: Boolean;
begin
  FGroups := P;
  FGroups.Completed := False;
  FStretchResult := 0;
  if FUseStretchRadius and (Sub_004A31FC(FDirection) < FStretchRadius) then
  begin
    FStretchResult := -1;
    Exit;
  end;
  if (FCollisionInterface.FWorld = nil) or TXWorld(FCollisionInterface.FWorld).FPathGridDirty then
  begin
    FCollisionInterface.SetWorld(TXPlayer(P.Owner).Sub_0078E2D4);
    FCollisionInterface.FPath.Sub_0085C838(0, 0, TXWorld(FCollisionInterface.FWorld).FHeight,
      TXWorld(FCollisionInterface.FWorld).FWidth);
    TXWorld(FCollisionInterface.FWorld).FPathGridDirty := False;
  end;
  N := Sub_004A6A5C(Sqrt(Sub_GridDensity(P)));
  X := TXWorld(FCollisionInterface.FWorld).FWidth div N;
  Y := TXWorld(FCollisionInterface.FWorld).FHeight div N;
  if not Sub_0050FBB4(FPosition[0], -X / 2, X / 2) then Exit;
  if not Sub_0050FBB4(FPosition[2], -Y / 2, Y / 2) then Exit;
  for I := FGroups.Sub_0079AF6C - 1 downto 0 do
  begin
    It := FGroups.Sub_0079AF38(I);
    if It.CountGameObjects <= 0 then FGroups.Sub_0079AEBC(I);
  end;
  if FGroups.Sub_0079AF6C >= 1 then
  begin
    FCenter := NullVector;
    FPreviousDirection := NullVector;
    Sum := NullVector;
    F0 := FGroups.Sub_0079B1A0(4);
    Cnt := 0;
    for I := 0 to FGroups.Sub_0079AF6C - 1 do
    begin
      It := FGroups.Sub_0079AF38(I);
      if (not F0) or (It.FGameObjectsGrid.Member1135 = 4) then
      begin
        Sub_00791DE8(It);
        It.FField0819 := It.FGameObjectsGrid.Width;
        It.Sub_007B3C28;
        if FAlignPosition then Tmp := Sub_007A1170(It)
        else Tmp := It.Sub_007B4F58(FGroups.Member0004);
        Sub_004A23F8(FCenter, Tmp);
        Sub_004A23F8(FPreviousDirection, It.Sub_007B4FE8(FGroups.Member0004));
        Sub_004A23F8(Sum, It.FPosition);
        Inc(Cnt);
      end;
    end;
    if Sub_004A31FC(FPreviousDirection) > 1E-6 then Sub_004A328C(FPreviousDirection)
    else FPreviousDirection := XVector;
    if Cnt > 1 then
    begin
      Sub_004A35D4(FCenter, 1 / Cnt);
      Sub_004A35D4(Sum, 1 / Cnt);
    end;
    if FAlignDefDirection then Tmp := Sum else Tmp := FCenter;
    if Sub_004A31FC(FDirection) <= FReactionRadius then
    begin
      if Sub_005103E0(Tmp, FPosition) < FBlockRadius then
      begin
        FStretchResult := -2;
        Exit;
      end;
      FDirection := Sub_004A2504(FPosition, Tmp);
    end;
    if Sub_004A31FC(FDirection) < FSamplingDirRadius then
    begin
      T := Sub_00510BBC(FDirection, FDefaultDirection);
      T := Sub_004A6A5C(T / FDeltaAngle) * FDeltaAngle;
      FDirection := Sub_004A3C30(FDefaultDirection, Sub_004A64E4(T));
      FDefaultDirection := FDirection;
    end;
    FField0222 := FDirection;
    FField0222[1] := 0;
    if Sub_004A31FC(FField0222) < 1E-6 then
    begin
      FDirection := XVector;
      Exit;
    end;
    Sub_004A328C(FField0222);
    if not FUsePointFormation and not FUseLinesFormation then
    begin
      FUsePointFormation := True;
      FUseLinesFormation := True;
    end;
    R := FUsePointFormation;
    if R and FUseLinesFormation then
    begin
      L := FGroups;
      F1 := False;
      F2 := False;
      if FMaxGroupsAngle >= 0 then
        for I := L.Sub_0079AF6C - 1 downto 0 do
          for J := I - 1 downto 0 do
          begin
            T := Sub_004A6520(Sub_004A67B8(Sub_004A3528(L.Sub_0079AF38(I).FTargetDirection, L.Sub_0079AF38(J).FTargetDirection)));
            if T > FMaxGroupsAngle then F2 := True;
          end;
      if not F2 then
      begin
        F1 := False;
        for I := L.Sub_0079AF6C - 1 downto 0 do
          for J := 0 to I - 1 do
            if Sub_004A3910(L.Sub_0079AF38(I).FTargetPosition, L.Sub_0079AF38(J).FTargetPosition) < FField0475 then F1 := True;
        if not F1 then
        begin
          F3 := False;
          for I := L.Sub_0079AF6C - 1 downto 0 do
            if L.Sub_0079AF38(I).FGameObjectsGrid.Member1135 = 4 then
              if not F3 then
              begin
                L.Sub_0079AF38(I).FTagFloat := 1;
                F3 := True;
              end
              else
                L.Sub_0079AF38(I).FTagFloat := 0;
          while F3 do
          begin
            F3 := False;
            for I := L.Sub_0079AF6C - 1 downto 0 do
              if (L.Sub_0079AF38(I).FGameObjectsGrid.Member1135 = 4) and (L.Sub_0079AF38(I).FTagFloat = 0) then
              begin
                PA := L.Sub_0079AF38(I).FTargetPosition;
                for J := L.Sub_0079AF6C - 1 downto 0 do
                  if L.Sub_0079AF38(J).FTagFloat = 1 then
                  begin
                    PB := L.Sub_0079AF38(J).FTargetPosition;
                    D := Sub_005103E0(PA, PB);
                    if D < FMaxGroupsDist then
                    begin
                      L.Sub_0079AF38(I).FTagFloat := 1;
                      F3 := True;
                      Break;
                    end;
                  end;
              end;
          end;
          F1 := False;
          for I := L.Sub_0079AF6C - 1 downto 0 do
            if (L.Sub_0079AF38(I).FGameObjectsGrid.Member1135 = 4) and (L.Sub_0079AF38(I).FTagFloat = 0) then
            begin
              F1 := True;
              Break;
            end;
        end;
      end;
      if F1 or F2 then R := False else R := True;
    end;
    if R then Sub_007A13A0(B) else Sub_007A182C;
  end;
end;

function TXFormationLogicRotate.Sub_00792420: Boolean;
begin
  { native 0x7A2390 }
  Result := False;
end;

end.

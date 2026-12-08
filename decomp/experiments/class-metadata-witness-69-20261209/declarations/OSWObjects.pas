unit OSWObjects;

{ Classes of the native unit OSWObjects (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWMisc, OSWTexture, OSWScene, OSWVectorTypes, OSWContext;

type
  { Sixty-first route (class-metadata-witness-61, ANON17): the spline mode of the line objects (enumeration TypeInfo of unit
    OSWObjects; PropType of TOSWMovementPath.PathSplineMode). }
  TLineSplineMode = (lsmLines, lsmCubicSpline, lsmBezierSpline, lsmNURBSCurve, lsmSegments, lsmLoop);

  TOSWLinesNodes = class(TOSWNodes);

type
  TOSWLinesNode = class(TOSWNode)
  private
    FColor: TOSWColor;
    procedure dep_008778F8(Value: TOSWColor);
    function dep_0087791C: Boolean;
  published
    property Color: TOSWColor read FColor write dep_008778F8 stored dep_0087791C;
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
    FNormals: TNormalSmoothing;
    FNormalDirection: TNormalDirection;
    procedure dep_00878658(const Value: TNormalSmoothing);
    procedure dep_00878670(const Value: TNormalDirection);
  published
    property Normals: TNormalSmoothing read FNormals write dep_00878658 default nsSmooth;
    property NormalDirection: TNormalDirection read FNormalDirection write dep_00878670 default ndOutside;
  end;

  TOSWSphere = class(TOSWQuadricObject)
  private
    FRadius: Single;
    FSlices, FStacks: Integer;
    FTop: TAngleLimit1;
    FBottom: TAngleLimit1;
    FStart: TAngleLimit2;
    FStop: TAngleLimit2;
    FTopCap, FBottomCap: TCapType;
    procedure dep_00879220(const Value: TAngleLimit1);
    procedure dep_00879238(const Value: TCapType);
    procedure dep_00879250(const Value: Single);
    procedure dep_0087927C(Value: Integer);
    procedure dep_008792A4(Value: Integer);
    procedure dep_008792CC(const Value: TAngleLimit2);
    procedure dep_008792E8(const Value: TAngleLimit2);
    procedure dep_00879304(const Value: TAngleLimit1);
    procedure dep_0087931C(const Value: TCapType);
  published
    property Bottom: TAngleLimit1 read FBottom write dep_00879220 default -90;
    property BottomCap: TCapType read FBottomCap write dep_00879238 default ctNone;
    property Radius: Single read FRadius write dep_00879250;
    property Slices: Integer read FSlices write dep_0087927C default 16;
    property Stacks: Integer read FStacks write dep_008792A4 default 16;
    property Start: TAngleLimit2 read FStart write dep_008792CC default 0;
    property Stop: TAngleLimit2 read FStop write dep_008792E8 default 360;
    property Top: TAngleLimit1 read FTop write dep_00879304 default 90;
    property TopCap: TCapType read FTopCap write dep_0087931C default ctNone;
  end;

type
  { Sixty-fourth route (class-metadata-witness-64, ANON17): the sprite. Published properties of the RTTI record; the
    unpublished vectors and flags are named after the XML attributes that TOSWBSpriteFX's attribute routines read and
    write on its sprite (StartPosition, EndPosition, LerpPosition, LerpAround, TexScale, TexScroll, TexOffset).
    declarations.json cites the native accesses. }
  TOSWSprite = class(TOSWCustomSceneObject)
  private
    FWidth: Single;                              { A8 }
    FHeight: Single;                             { AC }
    FRotation: Single;                           { B0 }
    FTurn: Single;                               { B4 }
    FAlphaChannel: Single;                       { B8 }
    FMirrorU: Boolean;                           { BC }
    FMirrorV: Boolean;                           { BD }
    FNoZWrite: Boolean;                          { BE }
    FNoZTest: Boolean;                           { BF }
    FUseLifeColor: Boolean;                      { C0 }
    FLerpScale: Boolean;                         { C1 }
    FLerpRotation: Boolean;                      { C2 }
    FStartScale: Single;                         { C4 }
    FStartRotation: Single;                      { C8 }
    FStartColor: TOSWColor;                      { CC }
    FStartTime: Single;                          { D0 }
    FStartPower: Single;                         { D4 }
    FLifeColor: TOSWColor;                       { D8 }
    FLifeTime: Single;                           { DC }
    FEndScale: Single;                           { E0 }
    FEndRotation: Single;                        { E4 }
    FEndColor: TOSWColor;                        { E8 }
    FEndTime: Single;                            { EC }
    FEndPower: Single;                           { F0 }
    FBirthTime: Single;                          { F4 }
    FCurrTime: Single;                           { F8 }
    FOnEndTimeReached: TNotifyEvent;             { 100 }
    FTimeLoop: Boolean;                          { 108 }
    FTimeLoopBackward: Boolean;                  { 109 }
    FTimeBounceBackward: Boolean;                { 10A }
    FSleepTime: Single;                          { 10C }
    FStartPosition: TAffineVector;               { 110 }
    FEndPosition: TAffineVector;                 { 11C }
    FLerpPosition: Boolean;                      { 128 }
    FLerpAround: Boolean;                        { 129 }
    FTexScale: TAffineVector;                    { 12C }
    FTexScroll: TAffineVector;                   { 138 }
    FTexOffset: TAffineVector;                   { 144 }
    FTurnTime: Single;                           { 150 }
    FTurnDelta: Single;                          { 154 }
    FScrollTime: Single;                         { 158 }
    FScrollDelta: Single;                        { 15C }
    FAlphaStartFactor: Single;                   { 160 }
    FAlphaEndFactor: Single;                     { 164 }
    FAlphaTime: Single;                          { 168 }
    FAlphaDelta: Single;                         { 16C }
    FAlphaPower: Single;                         { 170 }
    FAlphaReset: Boolean;                        { 174 }
    FAlphaDisabled: Boolean;                     { 175 }
    FAlphaInvisible: Boolean;                    { 176 }
    FEnabled: Boolean;                           { 177 }
    FAlphaBlend: Single;                         { 178 }
    procedure dep_00876B7C(Value: Single);
    procedure dep_00876B9C(Value: Single);
    procedure dep_00876BBC(Value: Single);
    procedure dep_00876BDC(Value: Single);
    function dep_00876C38: Boolean;
    procedure dep_00876C54(Value: Boolean);
    procedure dep_00876C5C(Value: Boolean);
    procedure dep_00876C64(Value: Boolean);
    procedure dep_00876C6C(Value: Boolean);
    function dep_00876C74: TOSWFaceProperties;
    procedure dep_00876C8C(Value: TOSWColor);
    procedure dep_00876C98(Value: TOSWColor);
    procedure dep_00876CA4(Value: TOSWColor);
  published
    property Width: Single read FWidth write dep_00876B7C;
    property Height: Single read FHeight write dep_00876B9C;
    property Rotation: Single read FRotation write dep_00876BBC;
    property Turn: Single read FTurn write FTurn;
    property AlphaChannel: Single read FAlphaChannel write dep_00876BDC stored dep_00876C38;
    property NoZWrite: Boolean read FNoZWrite write dep_00876C54;
    property NoZTest: Boolean read FNoZTest write dep_00876C5C;
    property MirrorU: Boolean read FMirrorU write dep_00876C64 default False;
    property MirrorV: Boolean read FMirrorV write dep_00876C6C default False;
    property FrontProperties: TOSWFaceProperties read dep_00876C74;
    property UseLifeColor: Boolean read FUseLifeColor write FUseLifeColor;
    property StartColor: TOSWColor read FStartColor write dep_00876C8C;
    property StartTime: Single read FStartTime write FStartTime;
    property StartPower: Single read FStartPower write FStartPower;
    property LifeColor: TOSWColor read FLifeColor write dep_00876C98;
    property LifeTime: Single read FLifeTime write FLifeTime;
    property EndColor: TOSWColor read FEndColor write dep_00876CA4;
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

type
  { Sixty-ninth route (ANON18): the PropType of TOSWDummyCube.OnVisibilityDetermination; its native tkMethod TypeInfo
    0x8738F4 lists exactly this signature. }
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;

  { Sixty-ninth route (class-metadata-witness-69, ANON18): the dummy cube (GLScene TGLDummyCube). Published properties of
    the RTTI record; FGroupList from installed code (declarations.json cites it). The own block starts at $B0 (block alignment). }
  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FCubeSize: Single;                           { B0 }
    FEdgeColor: TOSWColor;                       { B4 }
    FVisibleAtRunTime: Boolean;                  { B8 }
    FAmalgamate: Boolean;                        { B9 }
    FGroupList: TOSWListHandle;                  { BC }
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent;{ C0 }
    procedure dep_00875708(const Value: Single);
    procedure dep_00875734(Value: TOSWColor);
    procedure dep_00875758(Value: Boolean);
    procedure dep_00875770(Value: Boolean);
  published
    property CubeSize: Single read FCubeSize write dep_00875708;
    property EdgeColor: TOSWColor read FEdgeColor write dep_00875734;
    property VisibleAtRunTime: Boolean read FVisibleAtRunTime write dep_00875758 default False;
    property Amalgamate: Boolean read FAmalgamate write dep_00875770 default False;
    property CamInvarianceMode default cimNone;
    property OnVisibilityDetermination: TOSWVisibilityDeterminationEvent read FOnVisibilityDetermination write FOnVisibilityDetermination;
  end;

implementation

procedure TOSWLinesNode.dep_008778F8(Value: TOSWColor); begin end;
function TOSWLinesNode.dep_0087791C: Boolean; begin end;
procedure TOSWQuadricObject.dep_00878658(const Value: TNormalSmoothing); begin end;
procedure TOSWQuadricObject.dep_00878670(const Value: TNormalDirection); begin end;
procedure TOSWSphere.dep_00879220(const Value: TAngleLimit1); begin end;
procedure TOSWSphere.dep_00879238(const Value: TCapType); begin end;
procedure TOSWSphere.dep_00879250(const Value: Single); begin end;
procedure TOSWSphere.dep_0087927C(Value: Integer); begin end;
procedure TOSWSphere.dep_008792A4(Value: Integer); begin end;
procedure TOSWSphere.dep_008792CC(const Value: TAngleLimit2); begin end;
procedure TOSWSphere.dep_008792E8(const Value: TAngleLimit2); begin end;
procedure TOSWSphere.dep_00879304(const Value: TAngleLimit1); begin end;
procedure TOSWSphere.dep_0087931C(const Value: TCapType); begin end;

procedure TOSWSprite.dep_00876B7C(Value: Single); begin end;
procedure TOSWSprite.dep_00876B9C(Value: Single); begin end;
procedure TOSWSprite.dep_00876BBC(Value: Single); begin end;
procedure TOSWSprite.dep_00876BDC(Value: Single); begin end;
function TOSWSprite.dep_00876C38: Boolean; begin Result := False; end;
procedure TOSWSprite.dep_00876C54(Value: Boolean); begin end;
procedure TOSWSprite.dep_00876C5C(Value: Boolean); begin end;
procedure TOSWSprite.dep_00876C64(Value: Boolean); begin end;
procedure TOSWSprite.dep_00876C6C(Value: Boolean); begin end;
function TOSWSprite.dep_00876C74: TOSWFaceProperties; begin Result := nil; end;
procedure TOSWSprite.dep_00876C8C(Value: TOSWColor); begin end;
procedure TOSWSprite.dep_00876C98(Value: TOSWColor); begin end;
procedure TOSWSprite.dep_00876CA4(Value: TOSWColor); begin end;

procedure TOSWDummyCube.dep_00875708(const Value: Single); begin end;
procedure TOSWDummyCube.dep_00875734(Value: TOSWColor); begin end;
procedure TOSWDummyCube.dep_00875758(Value: Boolean); begin end;
procedure TOSWDummyCube.dep_00875770(Value: Boolean); begin end;

end.

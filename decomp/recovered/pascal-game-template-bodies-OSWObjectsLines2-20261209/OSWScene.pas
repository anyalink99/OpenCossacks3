unit OSWScene;

{ OSWObjectsLines revision companion (wave 14 ANON17): the WideDelimiters revision's copy (as in the OSWVFOBuildList
  revision) with TOSWCameraInvariantObject (VMT 0x4C73F0, parent TOSWImmaterialSceneObject, TypeInfo 0x4C74C0 names
  OSWScene), the parent of OSWObjects' TOSWDummyCube, as a member-less type stub (owner decision Q-META6-1 A; its
  own field at +A8 is outside this description).

  Declarations of the native unit OSWScene (RTTI unit name): the behaviour and object-effect items of the
  scene objects. The ancestor TOSWCollectionItem is the accepted OSWCollection unit of the base Pascal layer.
  Every own field is evidenced by the game code (declarations.json: the instructions of installed routines that
  read or write it, with their widths); methods are outside this description. }

interface

uses Classes, OSWCollection, OSWVectorTypes, OSWMisc, OSWPersistentClasses;

type
  TOSWBaseBehaviour = class(TOSWCollectionItem);

  TOSWBehaviour = class(TOSWBaseBehaviour);

  TOSWObjectEffect = class(TOSWBaseBehaviour)
  private
    FDeferred: Boolean;
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect);

  TOSWObjectPrePostEffect = class(TOSWObjectEffect);

  TOSWBehaviours = class(TOSWCollection);

  TOSWObjectEffects = class(TOSWCollection)
  private
    FDeferredCount: Integer;
    FAlpha: Single;
  end;

type
  { Sixth route (class-metadata-witness-6): the scene object root of the OSW fork of GLScene. Every own field is
    evidenced by installed code of the class or of a unit-level routine of OSWScene (declarations.json); the names,
    the enumerations without TypeInfo and the matrix pointer are those of the GLScene ancestor TGLBaseSceneObject and
    of the installed OSWScene template bodies (pascal-game-template-bodies-329, TC004C6550), none reaches the image.
    Two fields are declared with the nearest declarable ancestor of their class (owner decision B2): FListHandle
    (TOSWListHandle, no unit evidence) and FScene (TOSWScene, not declared here). FChildren has its real class, the
    OSW fork's TPersistentObjectList (seventh route: declared OSWPersistentClasses, owner decision V1).
    XHeightField revision: the destructor override is the boundary of the installed TOSWBaseSceneObject.Destroy
    (0x4C980C, IDR OSWScene.TOSWBaseSceneObject.Destroy) that TXHeightField.Destroy calls as `inherited Destroy`
    (virtual slot placeholder bound to the real body, owner decision V2 of 2026-12-03). }
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;
  { The normal direction of the quadric objects; its TypeInfo names OSWScene as EnumUnitName. }
  TNormalDirection = (ndInside, ndOutside);

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
    FLocalMatrix: PMatrix;
    FObjectStyle: TOSWObjectStyles;
    FListHandle: TObject;
    FPosition: TOSWCoordinates;
    FDirection, FUp: TOSWCoordinates;
    FScaling: TOSWCoordinates;
    FChanges: TObjectChanges;
    FParent: TOSWBaseSceneObject;
    FScene: TOSWUpdateAbleComponent;
    FChildren: TPersistentObjectList;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TOSWCoordinates;
    FIsCalculating: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnAddedToParent: TNotifyEvent;
    FOnPicked: TNotifyEvent;
    FGLBehaviours: TOSWBehaviours;
    FGLObjectEffects: TOSWObjectEffects;
    FTagObject: TObject;
    FTagFloat: Single;
  public
    destructor Destroy; override;
    { XCliff revision: GLScene TGLBaseSceneObject's overrides of the TComponent dynamic methods GetChildren (-3),
      SetParentComponent (-8), GetParentComponent (-14) and HasParent (-15): the native dynamic table 0x4C664C of
      TOSWBaseSceneObject holds exactly these four (0x4C9D30, 0x4CB7B0, 0x4CACA0, 0x4CACA4), placeholders bound to
      the native bodies (owner decision V2). }
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure SetParentComponent(Value: TComponent); override;
    function GetParentComponent: TComponent; override;
    function HasParent: Boolean; override;
    { OSWLensFlare revision: virtual slots 14..40 (VMT+0x38..+0xA0) of TOSWBaseSceneObject (VMT 0x4C659C) as
      placeholders bound to the class's native slot bodies (owner decision V2 of 2026-12-03); TOSWLensFlare.
      SetResolution calls slot 40 (+0xA0, 0x4CB85C, GLScene's StructureChanged). }
    procedure dep_004CC3A4(Value: Boolean); virtual;  { slot 14: SetVisible (FREE20 v2: GLScene parameter) }
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    procedure dep_004C9928; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    procedure dep_004CA740; virtual;
    procedure dep_004CA884; virtual;
    procedure dep_004CA8F4; virtual;
    procedure dep_004CA980; virtual;
    procedure dep_004C9EE4; virtual;
    procedure dep_004C9F04; virtual;
    procedure dep_004C9E8C(AChild: TOSWBaseSceneObject); virtual;
    procedure dep_004C9A64; virtual;
    procedure dep_004CBBA0; virtual;
    procedure dep_004CBC20; virtual;
    procedure dep_004CB90C; virtual;
    procedure dep_004C99F0; virtual;
    procedure dep_004C99F4; virtual;
    procedure dep_004C9A0C; virtual;
    procedure dep_004CBD30; virtual;
    procedure dep_004CBF58; virtual;
    procedure dep_004CBFB4; virtual;
    procedure dep_004CB85C; virtual;
  { FREE20 (source revision v2, wave 14): GLScene TGLBaseSceneObject's public properties that
    TOSWImmaterialSceneObject publishes; the accessors are boundaries of the installed OSWScene bodies
    (dep_<VA>, as the class witness routes declare them). }
  private
    function dep_004CB5E4: Single;
    function dep_004CB5F4: Single;
    function dep_004CB604: Single;
    procedure dep_004CB1B4(Value: Single);
    procedure dep_004CB374(Value: Single);
    procedure dep_004CB524(Value: Single);
    procedure dep_004CB6C4(Value: Boolean);
    procedure dep_004CB6D0(Value: TOSWCoordinates);
    procedure dep_004CC340(Value: TOSWCoordinates);
    procedure dep_004CC354(Value: TOSWCoordinates);
    procedure dep_004CC37C(Value: TOSWCoordinates);
    procedure dep_004CC3B4(Value: TOSWObjectsSorting);
    procedure dep_004CC3C0(Value: TOSWVisibilityCulling);
    function dep_004CC3E4: TOSWBehaviours;
    procedure dep_004CC3CC(Value: TOSWBehaviours);
    function dep_004CC430: TOSWObjectEffects;
    procedure dep_004CC418(Value: TOSWObjectEffects);
  public
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write dep_004CC3B4 default osInherited;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write dep_004CC3C0 default vcInherited;
    property Direction: TOSWCoordinates read FDirection write dep_004CC354;
    property PitchAngle: Single read dep_004CB5E4 write dep_004CB1B4;
    property Position: TOSWCoordinates read FPosition write dep_004CC340;
    property RollAngle: Single read dep_004CB604 write dep_004CB374;
    property Scale: TOSWCoordinates read FScaling write dep_004CB6D0;
    property ShowAxes: Boolean read FShowAxes write dep_004CB6C4 default False;
    property TurnAngle: Single read dep_004CB5F4 write dep_004CB524;
    property Up: TOSWCoordinates read FUp write dep_004CC37C;
    property Visible: Boolean read FVisible write dep_004CC3A4 default True;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Behaviours: TOSWBehaviours read dep_004CC3E4 write dep_004CC3CC stored False;
    property Effects: TOSWObjectEffects read dep_004CC430 write dep_004CC418 stored False;
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject);

  { FMaterial: the installed constructor creates TOSWMaterial into it (declared with its nearest declarable ancestor,
    owner decision B2); FHint: the String the native InitTable lists at $A4. Names of GLScene TGLCustomSceneObject. }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWUpdateAbleObject;
    FHint: String;
  public
    property Hint: String read FHint write FHint;  { FREE20 v2: GLScene TGLCustomSceneObject's public Hint }
  end;

  { WideDelimiters revision: the two descendants between TOSWCustomSceneObject and the space text, which add no
    fields (InstanceSize 0xA8 in the game image: VMTs 0x4C708C and 0x4C753C; their TypeInfo 0x4C715C and 0x4C7600
    name OSWScene). Names of GLScene's TGLImmaterialSceneObject and TGLSceneObject. }
  { Source revision v2 (FREE20, wave 14): the published section of its native TypeInfo (GLScene
    TGLImmaterialSceneObject). }
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  published
    property ObjectsSorting;
    property VisibilityCulling;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
    property Hint;
  end;

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject);

  TOSWSceneObject = class(TOSWImmaterialSceneObject);

implementation

destructor TOSWBaseSceneObject.Destroy; begin end;
procedure TOSWBaseSceneObject.GetChildren(Proc: TGetChildProc; Root: TComponent); begin end;
procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent); begin end;
function TOSWBaseSceneObject.GetParentComponent: TComponent; begin Result := nil; end;
function TOSWBaseSceneObject.HasParent: Boolean; begin Result := False; end;
procedure TOSWBaseSceneObject.dep_004CC3A4(Value: Boolean); begin end;
function TOSWBaseSceneObject.dep_004CB5E4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB5F4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB604: Single; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CB1B4(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB374(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB524(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB6C4(Value: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB6D0(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC340(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC354(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC37C(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B4(Value: TOSWObjectsSorting); begin end;
procedure TOSWBaseSceneObject.dep_004CC3C0(Value: TOSWVisibilityCulling); begin end;
function TOSWBaseSceneObject.dep_004CC3E4: TOSWBehaviours; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC3CC(Value: TOSWBehaviours); begin end;
function TOSWBaseSceneObject.dep_004CC430: TOSWObjectEffects; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC418(Value: TOSWObjectEffects); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C(AChild: TOSWBaseSceneObject); begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;

end.

unit OSWScene;

{ Declarations of the native unit OSWScene (RTTI unit name): the behaviour and object-effect items of the
  scene objects. The ancestor TOSWCollectionItem is the accepted OSWCollection unit of the base Pascal layer.
  Every own field is evidenced by the game code (declarations.json: the instructions of installed routines that
  read or write it, with their widths); methods are outside this description. }

interface

uses Classes, OSWCollection, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWGeometry;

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
    procedure dep_004CC3A4; virtual;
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
    { XCameraTrack revision: GLScene's public Position property of the scene object (TGLBaseSceneObject), read from
      FPosition (0x44; TOSWCamera's RTTI 0x4C8490 republishes it: read field 0x44, write 0x4CC340); the writer
      SetPosition is a placeholder bound to the native body (owner decision V1, not linked here). }
    procedure dep_004CC340(aPosition: TOSWCoordinates);
    property Position: TOSWCoordinates read FPosition write dep_004CC340;
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject);

  { FMaterial: the installed constructor creates TOSWMaterial into it (declared with its nearest declarable ancestor,
    owner decision B2); FHint: the String the native InitTable lists at $A4. Names of GLScene TGLCustomSceneObject. }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWUpdateAbleObject;
    FHint: String;
  end;

type
  { XCameraTrack revision: the camera of the OSW fork of GLScene (TGLCamera; VMT 0x4C83D0, InstanceSize 0xE8,
    parent TOSWBaseSceneObject; TypeInfo 0x4C8490). TOSWCameraStyle (TypeInfo 0x4C828C) and TOnCustomPerspective
    (TypeInfo 0x4C82FC) are declared as their TypeInfo records give them (EnumUnitName OSWScene; the method's
    parameter flags, names and types). Fields in the order and with the names of GLScene's TGLCamera; the offsets
    come from the published properties of TypeInfo 0x4C8490: FocalLength A0, DepthOfView A4, NearPlaneBias AC,
    TargetObject B4, CameraStyle C8, SceneScaleX CC and SceneScaleY D0 (the fork splits GLScene's FSceneScale in
    two), OnCustomApply D8 (in GLScene's place of FDeferredApply; 8-byte aligned, hence the hole at D4),
    OnCustomPerspective E0; and from the installed code: FNearPlane A8 (written by the perspective routine 0x4CDD9C,
    round 117), FViewPortRadius B0 (copied by 0x4CE23C, round 119), FLastDirection B8 (a TVector, 0x4CDBDC, round
    78). The size E8 is the native InstanceSize. TargetObject is GLScene's public reader of FTargetObject with the
    native writer SetTargetObject 0x4CE668 as a placeholder (owner decision V1, not linked here); the published
    interface and the methods are otherwise outside this description. }
  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective);

  TOnCustomPerspective = procedure(const viewport: TRectangle; width, height: Integer; dpi: Integer;
                                   var viewPortRadius: Single) of object;

  TOSWCamera = class(TOSWBaseSceneObject)
  private
    FFocalLength: Single;                    { A0 }
    FDepthOfView: Single;                    { A4 }
    FNearPlane: Single;                      { A8 }
    FNearPlaneBias: Single;                  { AC }
    FViewPortRadius: Single;                 { B0 }
    FTargetObject: TOSWBaseSceneObject;      { B4 }
    FLastDirection: TVector;                 { B8 }
    FCameraStyle: TOSWCameraStyle;           { C8 }
    FSceneScaleX: Single;                    { CC }
    FSceneScaleY: Single;                    { D0 }
    FOnCustomApply: TNotifyEvent;            { D8 }
    FOnCustomPerspective: TOnCustomPerspective; { E0 }
  protected
    procedure dep_004CE668(const val: TOSWBaseSceneObject);
  public
    property TargetObject: TOSWBaseSceneObject read FTargetObject write dep_004CE668;
  end;

implementation

destructor TOSWBaseSceneObject.Destroy; begin end;
procedure TOSWBaseSceneObject.GetChildren(Proc: TGetChildProc; Root: TComponent); begin end;
procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent); begin end;
function TOSWBaseSceneObject.GetParentComponent: TComponent; begin Result := nil; end;
function TOSWBaseSceneObject.HasParent: Boolean; begin Result := False; end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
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
procedure TOSWBaseSceneObject.dep_004CC340(aPosition: TOSWCoordinates); begin end;
procedure TOSWCamera.dep_004CE668(const val: TOSWBaseSceneObject); begin end;

end.

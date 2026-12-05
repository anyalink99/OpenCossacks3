unit OSWScene;

{ Declarations of the native unit OSWScene (RTTI unit name): the behaviour and object-effect items of the
  scene objects. The ancestor TOSWCollectionItem is the accepted OSWCollection unit of the base Pascal layer.
  Every own field is evidenced by the game code (declarations.json: the instructions of installed routines that
  read or write it, with their widths); methods are outside this description. }

interface

uses Classes, OSWCollection, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWContext;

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
    FScene is declared with the nearest declarable ancestor of its class (owner decision B2: TOSWScene, not
    declared here); FListHandle has its real class TOSWListHandle (fifteenth route: declared OSWContext, unit from
    Q-META12-1; the sixth route typed it TObject while the class had no unit evidence). FChildren has its real class,
    the OSW fork's TPersistentObjectList (seventh route: declared OSWPersistentClasses, owner decision V1). }
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;
  { The normal direction of the quadric objects; its TypeInfo names OSWScene as EnumUnitName. }
  TNormalDirection = (ndInside, ndOutside);
  { The light source style (eighteenth route: the type of TXLightSourceData.FLightStyle); its TypeInfo names
    OSWScene as EnumUnitName. }
  TLightStyle = (lsSpot, lsOmni, lsParallel);

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
    FLocalMatrix: PMatrix;
    FObjectStyle: TOSWObjectStyles;
    FListHandle: TOSWListHandle;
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
  protected
    procedure dep_004CC3A4(Value: Boolean); virtual;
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
    property Hint: String read FHint write FHint;
  end;

  { Tenth route (class-metadata-witness-10): the scene objects that publish the protected and public properties of
    TOSWBaseSceneObject and TOSWCustomSceneObject (GLScene TGLImmaterialSceneObject, TGLCameraInvariantObject,
    TGLProxyObject). Names of the GLScene ancestors; FCamInvarianceMode's enumeration has no TypeInfo in the game. }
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

  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;
  end;

  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  private
    FRendering: Boolean;
    FMasterObject: TOSWBaseSceneObject;
    FProxyOptions: TOSWProxyObjectOptions;
    procedure dep_004CF338(Value: TOSWBaseSceneObject);
    procedure dep_004CF36C(Value: TOSWProxyObjectOptions);
  published
    property MasterObject: TOSWBaseSceneObject read FMasterObject write dep_004CF338;
    property ProxyOptions: TOSWProxyObjectOptions read FProxyOptions write dep_004CF36C default [pooEffects, pooObjects, pooTransformation];
    property ObjectsSorting;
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
  end;

implementation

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
procedure TOSWBaseSceneObject.dep_004CC3A4(Value: Boolean); begin end;
procedure TOSWProxyObject.dep_004CF338(Value: TOSWBaseSceneObject); begin end;
procedure TOSWProxyObject.dep_004CF36C(Value: TOSWProxyObjectOptions); begin end;

end.

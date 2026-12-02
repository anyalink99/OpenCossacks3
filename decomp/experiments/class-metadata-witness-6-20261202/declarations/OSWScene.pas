unit OSWScene;

{ Declarations of the native unit OSWScene (RTTI unit name): the behaviour and object-effect items of the
  scene objects. The ancestor TOSWCollectionItem is the accepted OSWCollection unit of the base Pascal layer.
  Every own field is evidenced by the game code (declarations.json: the instructions of installed routines that
  read or write it, with their widths); methods are outside this description. }

interface

uses Classes, OSWCollection, OSWVectorTypes, OSWMisc;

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
    Three fields are declared with the nearest declarable ancestor of their class (owner decision B2): FListHandle
    (TOSWListHandle, no unit evidence), FScene (TOSWScene, not declared here) and FChildren (the OSW fork's
    TPersistentObjectList, whose ancestor TPersistentObject implements an interface). }
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;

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
    FChildren: TPersistent;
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
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject);

  { FMaterial: the installed constructor creates TOSWMaterial into it (declared with its nearest declarable ancestor,
    owner decision B2); FHint: the String the native InitTable lists at $A4. Names of GLScene TGLCustomSceneObject. }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWUpdateAbleObject;
    FHint: String;
  end;

implementation

end.

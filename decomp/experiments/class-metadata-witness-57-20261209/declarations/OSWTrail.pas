unit OSWTrail;

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWTrail (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWMisc, OSWScene, OSWPersistentClasses, OSWCadencer, OSWTexture, OSWMesh;

type
  TOSWTrailFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { Thirty-fifth route (class-metadata-witness-35, CORE14): the trail effect manager. }
  TOSWTrailFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWTrailFXRenderer;              { 38 }
    FManagerName: String;                        { 3C }
    FMaterialLibrary: TOSWMaterialLibrary;       { 40 }
    FVisibilityCulling: Boolean;                 { 44 }
    procedure dep_00803210(Value: TOSWCadencer);
    procedure dep_00803150(Value: TOSWTrailFXRenderer);
    procedure dep_0080323C(Value: TOSWMaterialLibrary);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_00803210;
    property Renderer: TOSWTrailFXRenderer read FRenderer write dep_00803150;
    property ManagerName: String read FManagerName write FManagerName;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_0080323C;
    property VisibilityCulling: Boolean read FVisibilityCulling write FVisibilityCulling;
  end;

  { The trail effect of a scene object: FManager is the TOSWTrailFXManager the slot-26 reader finds by
    'LibManagerName', FTrail the TOSWTrail scene object the installed constructor creates; both are declared with their
    nearest declarable ancestors (owner decision B2; tenth route: FTrail moves to TOSWImmaterialSceneObject, now
    declared; eightieth route: to TOSWMesh, now declared). Descriptive names. }
  TOSWBTrailFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWTrailFXManager;
    FTrail: TOSWMesh;
  end;

implementation

procedure TOSWTrailFXManager.dep_00803210(Value: TOSWCadencer); begin end;
procedure TOSWTrailFXManager.dep_00803150(Value: TOSWTrailFXRenderer); begin end;
procedure TOSWTrailFXManager.dep_0080323C(Value: TOSWMaterialLibrary); begin end;

end.

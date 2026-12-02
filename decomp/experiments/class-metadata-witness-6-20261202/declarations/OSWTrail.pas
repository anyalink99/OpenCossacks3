unit OSWTrail;

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWTrail (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The field is declared with the nearest
  declarable ancestor of that class (owner decision B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWMisc, OSWScene;

type
  TOSWTrailFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistent;
  end;

  { The trail effect of a scene object: FManager is the TOSWTrailFXManager the slot-26 reader finds by
    'LibManagerName', FTrail the TOSWTrail scene object the installed constructor creates; both are declared with their
    nearest declarable ancestors (owner decision B2). Descriptive names. }
  TOSWBTrailFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWCadenceAbleComponent;
    FTrail: TOSWCustomSceneObject;
  end;

implementation

end.

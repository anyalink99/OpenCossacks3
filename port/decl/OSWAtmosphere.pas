unit OSWAtmosphere;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWAtmosphere (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The seventh route declares the field with
  that class (declared OSWPersistentClasses, owner decision V1; the sixth route used its nearest declarable ancestor, B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene, OSWPersistentClasses, OSWMisc, OSWCadencer;

type
  { Twenty-sixth route (class-metadata-witness-26, META19), first batch: The atmosphere effect of a scene object
    (TOSWObjectPostEffect descendant). }
  TOSWAtmosphereFXManager = class;

  TOSWBAtmosphereFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWAtmosphereFXManager;           { 10 }
    FAtmosphere: TOSWBaseSceneObject;            { 14 TOSWAtmosphere }
    FUnscale: Boolean;                           { 18 }
    FUnrotate: Boolean;                          { 19 }
    FUnposition: Boolean;                        { 1A }
  end;

  TOSWAtmosphereFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistentObjectList;
  end;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the atmosphere effect manager. }
  TOSWAtmosphereFXManager = class(TOSWCadenceAbleComponent)
  private
    FClients: TList;                             { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FRenderer: TOSWAtmosphereFXRenderer;         { 38 }
    FManagerName: String;                        { 3C }
    procedure dep_007FFD60(Value: TOSWCadencer);
    procedure dep_007FFCC4(Value: TOSWAtmosphereFXRenderer);
  published
    property Cadencer: TOSWCadencer read FCadencer write dep_007FFD60;
    property Renderer: TOSWAtmosphereFXRenderer read FRenderer write dep_007FFCC4;
    property ManagerName: String read FManagerName write FManagerName;
  end;

implementation

procedure TOSWAtmosphereFXManager.dep_007FFD60(Value: TOSWCadencer); begin end;
procedure TOSWAtmosphereFXManager.dep_007FFCC4(Value: TOSWAtmosphereFXRenderer); begin end;

end.

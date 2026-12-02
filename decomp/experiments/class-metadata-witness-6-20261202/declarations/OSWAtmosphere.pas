unit OSWAtmosphere;

{ Sixth route (class-metadata-witness-6): the effect renderer of the native unit OSWAtmosphere (RTTI unit name). Its own
  field holds the list of the effect managers drawn by the renderer: the installed constructor creates the OSW
  fork's TPersistentObjectList into it, the installed destructor frees it. The field is declared with the nearest
  declarable ancestor of that class (owner decision B2); the name is that of the GLScene ancestor
  (TGLParticleFXRenderer.FManagerList). Methods are outside this description. }

interface

uses Classes, OSWScene;

type
  TOSWAtmosphereFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TPersistent;
  end;

implementation

end.

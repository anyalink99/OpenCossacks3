unit XGameObject;

{ TXGameObject (class TypeInfo 0x7C328C, unit XGameObject): the game object that the grid cells hold. Its members
  are not used here; the grid keeps the cell of each object in the inherited TComponent.Tag. }

interface

uses OSWScene;

type
  TXGameObject = class(TOSWBaseSceneObject)
  end;

implementation

end.

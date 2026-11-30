unit OSWMisc;

{ Classes of the native unit OSWMisc (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes;

type
  TOSWCadenceAbleComponent = class(TComponent);
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent);
  TOSWNodes = class(TOwnedCollection);

implementation

end.

unit XObjectEffect;

{ Declarations of the native unit XObjectEffect (RTTI unit name): object effects whose own fields are evidenced by
  the game code (declarations.json: the instructions of installed routines that read or write each field with its
  width; the name is the value name the class's own XML value reader passes for the field). Methods are outside
  this description. }

interface

uses OSWScene;

type
  TXTLFAnimationEffect = class(TOSWObjectPrePostEffect)
  private
    FFullHierarchy: Boolean;
  end;

type
  TXRenderDeferredEffect = class(TOSWObjectPrePostEffect);

implementation

end.

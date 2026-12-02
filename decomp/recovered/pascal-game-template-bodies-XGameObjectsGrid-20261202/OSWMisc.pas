unit OSWMisc;

{ GLScene GLMisc as linked into the game: TOSWCadenceAbleComponent (VMT 0x8901C0, size 0x30), a TComponent that a
  cadencer progresses, and TOSWUpdateAbleComponent. Their members are not used here. }

interface

uses Classes;

type
  TOSWCadenceAbleComponent = class(TComponent)
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  end;

implementation

end.

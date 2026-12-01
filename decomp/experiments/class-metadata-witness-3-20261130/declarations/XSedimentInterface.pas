unit XSedimentInterface;

{ Declarations of the native unit XSedimentInterface (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses Classes;

type
  TXParticleCollection = class(TCollection)
  private
    FFileName: String;
  published
    property FileName: String read FFileName;
  end;

implementation

end.

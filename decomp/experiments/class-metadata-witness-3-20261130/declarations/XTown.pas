unit XTown;

{ Declarations of the native unit XTown (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo); methods are outside this description. }

interface

uses Classes;

type
  TXTownTypeCollection = class(TCollection)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

end.

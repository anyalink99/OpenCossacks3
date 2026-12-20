unit OSWState;
{$I oc3.inc}

{ Declarations of the native unit OSWState (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

type
  TPolygonMode = (pmFill, pmLines, pmPoints);

implementation

end.

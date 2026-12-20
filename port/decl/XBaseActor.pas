unit XBaseActor;
{$I oc3.inc}

{ Declarations of the native unit XBaseActor (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses Classes;

type
  TXAnimation = class(TCollectionItem)
  private
    FName: String;
    FStartFrame: Integer;
    FEndFrame: Integer;
    FAAGroup: Integer;
    procedure dep_00551320(Value: Integer);
    procedure dep_0055133C(Value: Integer);
    procedure dep_00551358(Value: String);
    function dep_005514D4: String;
  published
    property Name: String read FName write FName;
    property StartFrame: Integer read FStartFrame write dep_00551320;
    property EndFrame: Integer read FEndFrame write dep_0055133C;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AsString: String read dep_005514D4 write dep_00551358;
  end;

implementation

procedure TXAnimation.dep_00551320(Value: Integer); begin end;
procedure TXAnimation.dep_0055133C(Value: Integer); begin end;
procedure TXAnimation.dep_00551358(Value: String); begin end;
function TXAnimation.dep_005514D4: String; begin end;

end.

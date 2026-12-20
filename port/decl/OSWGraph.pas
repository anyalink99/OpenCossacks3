unit OSWGraph;
{$I oc3.inc}

{ Declarations of the native unit OSWGraph (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses OSWMisc;

type
  TOSWSamplingScale = class(TOSWUpdateAbleObject)
  private
    FMin: Single;
    FMax: Single;
    FOrigin: Single;
    FStep: Single;
    procedure dep_00541EA8(Value: Single);
    procedure dep_00541ED0(Value: Single);
    procedure dep_00541EF8(Value: Single);
    procedure dep_00541F0C(Value: Single);
  published
    property Min: Single read FMin write dep_00541EA8;
    property Max: Single read FMax write dep_00541ED0;
    property Origin: Single read FOrigin write dep_00541EF8;
    property Step: Single read FStep write dep_00541F0C;
  end;

implementation

procedure TOSWSamplingScale.dep_00541EA8(Value: Single); begin end;
procedure TOSWSamplingScale.dep_00541ED0(Value: Single); begin end;
procedure TOSWSamplingScale.dep_00541EF8(Value: Single); begin end;
procedure TOSWSamplingScale.dep_00541F0C(Value: Single); begin end;

end.

unit OSWLensFlare;
{$I oc3.inc}

{ Declarations of the native unit OSWLensFlare (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses OSWMisc, OSWTexture;

type
  TOSWFlareGradient = class(TOSWUpdateAbleObject)
  private
    FFromColor: TOSWColor;
    FToColor: TOSWColor;
    procedure dep_0058031C(Value: TOSWColor);
    procedure dep_00580328(Value: TOSWColor);
  published
    property FromColor: TOSWColor read FFromColor write dep_0058031C;
    property ToColor: TOSWColor read FToColor write dep_00580328;
  end;

implementation

procedure TOSWFlareGradient.dep_0058031C(Value: TOSWColor); begin end;
procedure TOSWFlareGradient.dep_00580328(Value: TOSWColor); begin end;

end.

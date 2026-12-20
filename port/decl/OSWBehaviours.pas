unit OSWBehaviours;
{$I oc3.inc}

{ Declarations of the native unit OSWBehaviours (unit name from the game RTTI or IDR method names).
  Every own field and published property is evidenced by the game RTTI (FieldTable, PropInfo field
  accessors, enumeration TypeInfo). Methods are outside this description except the published
  accessors that are installed static methods of the game: dep_<VA> boundaries (empty bodies; the
  fifth route binds each to its PropInfo accessor and ledger row). }

interface

uses OSWMisc, OSWScene;

type
  TOSWDamping = class(TOSWUpdateAbleObject)
  private
    FConstant: Single;
    FLinear: Single;
    FQuadratic: Single;
  published
    property Constant: Single read FConstant write FConstant;
    property Linear: Single read FLinear write FLinear;
    property Quadratic: Single read FQuadratic write FQuadratic;
  end;

  TOSWBInertia = class(TOSWBehaviour)
  private
    FMass: Single;
    FTranslationSpeed: TOSWCoordinates;
    FTurnSpeed: Single;
    FRollSpeed: Single;
    FPitchSpeed: Single;
    FTranslationDamping: TOSWDamping;
    FRotationDamping: TOSWDamping;
    FDampingEnabled: Boolean;
    procedure dep_005F1AA4(Value: TOSWCoordinates);
    procedure dep_005F1AB0(Value: TOSWDamping);
    procedure dep_005F1ABC(Value: TOSWDamping);
  published
    property Mass: Single read FMass write FMass;
    property TranslationSpeed: TOSWCoordinates read FTranslationSpeed write dep_005F1AA4;
    property TurnSpeed: Single read FTurnSpeed write FTurnSpeed;
    property RollSpeed: Single read FRollSpeed write FRollSpeed;
    property PitchSpeed: Single read FPitchSpeed write FPitchSpeed;
    property DampingEnabled: Boolean read FDampingEnabled write FDampingEnabled;
    property TranslationDamping: TOSWDamping read FTranslationDamping write dep_005F1AB0;
    property RotationDamping: TOSWDamping read FRotationDamping write dep_005F1ABC;
  end;

implementation

procedure TOSWBInertia.dep_005F1AA4(Value: TOSWCoordinates); begin end;
procedure TOSWBInertia.dep_005F1AB0(Value: TOSWDamping); begin end;
procedure TOSWBInertia.dep_005F1ABC(Value: TOSWDamping); begin end;

end.

unit XTrigger;
{$I oc3.inc}

{ Classes of the native unit XTrigger declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWCadencer, XDateTimeManager;

type
  TXTriggerEvents = class(TCollection)
  private
    FOwner: TObject;                             { 18 TXTrigger }
  end;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the trigger manager; FTriggers is a descriptive name. }
  TXTriggerManager = class(TOSWUpdateAbleComponent)
  private
    FTriggers: TList;                            { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FDateTimeManager: TXDateTimeManager;         { 38 }
    FEnabled: Boolean;                           { 3C }
    procedure dep_00860F78(Value: Boolean);
    procedure dep_00860F7C(Value: TXDateTimeManager);
    procedure dep_00860F88(Value: TOSWCadencer);
  published
    property Enabled: Boolean read FEnabled write dep_00860F78;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_00860F7C;
    property Cadencer: TOSWCadencer read FCadencer write dep_00860F88;
  end;

implementation

procedure TXTriggerManager.dep_00860F78(Value: Boolean); begin end;
procedure TXTriggerManager.dep_00860F7C(Value: TXDateTimeManager); begin end;
procedure TXTriggerManager.dep_00860F88(Value: TOSWCadencer); begin end;

end.

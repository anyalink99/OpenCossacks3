unit XTrigger;

{ Classes of the native unit XTrigger declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc;

type
  TXTrigger = class;

  TXTriggerEvents = class(TCollection)
  private
    FOwner: TXTrigger;                           { 18 }
  end;

  { Fortieth route (class-metadata-witness-40, META15W): the trigger (IDR method prefix); names after the XML
    attributes of its load / save routines, FTriggerManager descriptive (declarations.json: name_evidence). }
  TXTrigger = class(TObject)
  private
    FTriggerManager: TOSWUpdateAbleComponent;    { 04 TXTriggerManager }
    FTriggerName: String;                        { 08 }
    FTriggerDescription: String;                 { 0C }
    FEnabled: Boolean;                           { 10 }
    FFreeEventOnEnd: Boolean;                    { 11 }
    FStateMachine: TObject;                      { 14 TXStateMachine }
    FTriggerEvents: TXTriggerEvents;             { 18 }
  end;

implementation

end.

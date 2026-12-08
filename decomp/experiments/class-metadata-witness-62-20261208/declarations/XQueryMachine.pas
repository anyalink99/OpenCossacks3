unit XQueryMachine;

{ Classes of the native unit XQueryMachine declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Twenty-first route (class-metadata-witness-21, META15): classes whose fields only their own installed constructors
  and the installed code of their unit touch; names after the role that code gives each field (declarations.json:
  name_evidence); undeclared class types as their nearest declarable ancestor (B2, the real class in the field
  comment).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses;

type
  TXQueryMachine = class;

  TXQueries = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TXQueryMachine;                      { 08 }
  end;

  TXResults = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TObject;                             { 08 TXQuery }
  end;

  { Sixty-second route (class-metadata-witness-62, ANON17): the executed event and the query machine. String names
    after the XML attributes of the save / load routines 0x5E40E8 / 0x5E2B68; other names descriptive (identifier not
    evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2, the real class in the
    field comment). declarations.json cites the native accesses. }
  TXExecutedEvent = class(TObject)
  private
    FSender: TObject;                            { 04 identifier not evidenced; role from code }
    FEventKind: Byte;                            { 08 identifier not evidenced; role from code }
  end;

  TXQueryMachine = class(TOSWUpdateAbleComponent)
  private
    FStateMachine: TObject;                      { 30 TXStateMachine; identifier not evidenced; role from code }
    FExecutedEvent: TXExecutedEvent;             { 34 identifier not evidenced; role from code }
    FEventStack: TPersistentObjectList;          { 38 identifier not evidenced; role from code }
    FQueryFiles: TStringList;                    { 3C identifier not evidenced; role from code }
    FOnInitial: String;                          { 40 }
    FOnAfterLoad: String;                        { 44 }
    FOnBeforeSave: String;                       { 48 }
    FQueries: TXQueries;                         { 4C }
    FLocaleTableList: TObject;                   { 50 TXLocaleTableList; identifier not evidenced; role from code }
    FCustomQueries: TXQueries;                   { 54 }
    FCustomOnInitial: String;                    { 58 }
    FCustomOnAfterLoad: String;                  { 5C }
    FCustomOnBeforeSave: String;                 { 60 }
    FQuestQueries: TXQueries;                    { 64 }
    FQuestOnInitial: String;                     { 68 }
    FQuestOnAfterLoad: String;                   { 6C }
    FQuestOnBeforeSave: String;                  { 70 }
    FQuestOnProgress: String;                    { 74 }
    FQuestProgressInterval: Integer;             { 78 }
    FQuestProgress: Double;                      { 80 identifier not evidenced; role from code }
    FQuestOnAfterBattle: String;                 { 88 }
    FQuestOnBeforeBattle: String;                { 8C }
    FQuestOnChangeArmy: String;                  { 90 }
    FQuestOnChangeInventory: String;             { 94 }
    FQuestOnCollideObject: String;               { 98 }
    FQuestOnUncollideObject: String;             { 9C }
  end;

implementation

end.

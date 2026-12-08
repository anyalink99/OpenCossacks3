unit XLocaleTable;

{ Classes of the native unit XLocaleTable declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Table classes whose fields the installed add / find routines of their list name (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses XStateMachine, OSWPersistentClasses;

type
  TXLocaleTable = class(TObject)
  private
    FStateMachineStack: TXStateMachineStack;     { 04 }
    FFileName: string;                           { 08 }
    FID: string;                                 { 0C }
  end;

  { Sixty-third route (class-metadata-witness-63, ANON17): the locale table list. Fields whose only attributable access is a constructor
    store are FUnknown<OFFSET> of the store width (COORDINATOR 2026-12-08); other names descriptive (identifier not
    evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2). declarations.json
    cites the native accesses. }
  TXLocaleTableList = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FUnknown8: String;                           { 08 only written (zero) by the constructor; role not evidenced }
    FUnknownC: Integer;                          { 0C only written (zero) by the constructor; role not evidenced }
    FUnknown10: Byte;                            { 10 only written (zero) by the constructor; role not evidenced }
  end;

implementation

end.

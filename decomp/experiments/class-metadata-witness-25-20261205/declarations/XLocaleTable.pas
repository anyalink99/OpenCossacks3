unit XLocaleTable;

{ Classes of the native unit XLocaleTable declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Table classes whose fields the installed add / find routines of their list name (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

type
  TXLocaleTable = class(TObject)
  private
    FStateMachineStack: TObject;                 { 04 TXStateMachineStack }
    FFileName: string;                           { 08 }
    FID: string;                                 { 0C }
  end;

implementation

end.

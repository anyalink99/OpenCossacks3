unit XLocaleTable;
{$I oc3.inc}

{ Classes of the native unit XLocaleTable declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Table classes whose fields the installed add / find routines of their list name (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses XStateMachine;

type
  TXLocaleTable = class(TObject)
  private
    FStateMachineStack: TXStateMachineStack;     { 04 }
    FFileName: string;                           { 08 }
    FID: string;                                 { 0C }
  end;

implementation

end.

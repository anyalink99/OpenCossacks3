unit XQueryMachine;
{$I oc3.inc}

{ Classes of the native unit XQueryMachine declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Twenty-first route (class-metadata-witness-21, META15): classes whose fields only their own installed constructors
  and the installed code of their unit touch; names after the role that code gives each field (declarations.json:
  name_evidence); undeclared class types as their nearest declarable ancestor (B2, the real class in the field
  comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWPersistentClasses;

type
  TXQueries = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TOSWUpdateAbleComponent;             { 08 TXQueryMachine }
  end;

  TXResults = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TObject;                             { 08 TXQuery }
  end;

implementation

end.

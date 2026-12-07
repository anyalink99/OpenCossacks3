unit XQueryMachine;

{ Classes of the native unit XQueryMachine declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Twenty-first route (class-metadata-witness-21, META15): classes whose fields only their own installed constructors
  and the installed code of their unit touch; names after the role that code gives each field (declarations.json:
  name_evidence); undeclared class types as their nearest declarable ancestor (B2, the real class in the field
  comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWMisc, OSWPersistentClasses;

type
  TXQuery = class;

  TXQueries = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TOSWUpdateAbleComponent;             { 08 TXQueryMachine }
  end;

  TXResults = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TXQuery;                             { 08 }
  end;

  { Fortieth route (class-metadata-witness-40, META15W): a query (IDR method prefix); names after the XML attributes
    of its load / save routines, FQueries / FResults descriptive. }
  TXQuery = class(TObject)
  private
    FQueries: TXQueries;                         { 04 }
    FResults: TXResults;                         { 08 }
    FID: String;                                 { 0C }
    FTable: String;                              { 10 }
    FKey: String;                                { 14 }
    FClear: Boolean;                             { 18 }
    FHistory: Boolean;                           { 19 }
    FIcon: String;                               { 1C }
    FStyle: String;                              { 20 }
    FCaption: String;                            { 24 }
    FBackgroundImage: String;                    { 28 }
    FPriority: Integer;                          { 2C }
    FOnCreate: String;                           { 30 }
    FOnParser: String;                           { 34 }
    FOnClose: String;                            { 38 }
    FOnProgress: String;                         { 3C }
    FEnable: Boolean;                            { 40 }
    FVisible: Boolean;                           { 41 }
    FUnique: Boolean;                            { 42 }
    FUniqueEnable: Boolean;                      { 43 }
    FCustom: TObject;                            { 44 TOSWParserStruct }
  end;

implementation

end.

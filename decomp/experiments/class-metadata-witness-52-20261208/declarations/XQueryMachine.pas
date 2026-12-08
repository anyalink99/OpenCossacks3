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

  { Forty-first route (class-metadata-witness-41, META15W): a query result (IDR method prefix); names after the XML
    attributes of its load / save routines, FResults descriptive. }
  TXResult = class(TObject)
  private
    FResults: TXResults;                         { 04 }
    FID: String;                                 { 08 }
    FTable: String;                              { 0C }
    FKey: String;                                { 10 }
    FEnable: Boolean;                            { 14 }
    FVisible: Boolean;                           { 15 }
    FNextQuery: String;                          { 18 }
    FIcon: String;                               { 1C }
    FStyle: String;                              { 20 }
    FOnParser: String;                           { 24 }
    FOnCreate: String;                           { 28 }
    FOnSelect: String;                           { 2C }
    FTagInteger: Integer;                        { 30 }
    FTagString: String;                          { 34 }
    FTagFloat: Single;                           { 38 }
    FTargetObject: String;                       { 3C }
    FTargetUniqID: Integer;                      { 40 }
    FTargetPlayerName: String;                   { 44 }
    FTargetCustomName: String;                   { 48 }
    FTargetQueryID: String;                      { 4C }
    FTargetMarkerID: Integer;                    { 50 }
    FTargetDoCollide: Boolean;                   { 54 }
    FTargetDoUncollide: Boolean;                 { 55 }
    FTargetOnCollide: String;                    { 58 }
    FTargetOnUncollide: String;                  { 5C }
    FDisableQueryID: String;                     { 60 }
    FDisableResultID: String;                    { 64 }
    FNextResultID: String;                       { 68 }
    FCustom: TObject;                            { 6C TOSWParserStruct }
  end;

implementation

end.

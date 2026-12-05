unit XWideTable;

{ Classes of the native unit XWideTable declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Twenty-first route (class-metadata-witness-21, META15): classes whose fields only their own installed constructors
  and the installed code of their unit touch; names after the role that code gives each field (declarations.json:
  name_evidence); undeclared class types as their nearest declarable ancestor (B2, the real class in the field
  comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses;

type
  { Twenty-first route (class-metadata-witness-21, META15), second batch: data classes whose fields their unit's
    installed XML loader fills from the attributes named by its string literals (field name F + attribute name;
    declarations.json: name_evidence). }
  TXWideTable = class(TObject)
  private
    FWideStack: TObject;                         { 04 TXWideStack }
    FMinCharCode: Integer;                       { 08 }
    FMaxCharCode: Integer;                       { 0C }
    FFileName: string;                           { 10 }
    FID: string;                                 { 14 }
  end;
  TXWideTableList = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FFileName: string;                           { 08 }
  end;

implementation

end.

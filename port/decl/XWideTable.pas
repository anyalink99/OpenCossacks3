unit XWideTable;
{$I oc3.inc}

{ Classes of the native unit XWideTable declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Twenty-first route (class-metadata-witness-21, META15): classes whose fields only their own installed constructors
  and the installed code of their unit touch; names after the role that code gives each field (declarations.json:
  name_evidence); undeclared class types as their nearest declarable ancestor (B2, the real class in the field
  comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses;

type
  { the element record of TXWideStack.FItems: the native TypeInfo record TXWideStackItem (size 8; a String at 0,
    a WideString at 4); member names not witnessed (the accepted RealUnits revision's names) }
  TXWideStackItem = record
    Name: AnsiString;
    Value: WideString;
  end;

  { Thirty-first route (class-metadata-witness-31, META14): the wide string stack (segment _Unit281, Q-META12-1);
    FItems descriptive, identifier not evidenced (declarations.json: name_evidence). }
  TXWideStack = class(TObject)
  private
    FItems: array of TXWideStackItem;            { 04 }
  end;

  { Twenty-first route (class-metadata-witness-21, META15), second batch: data classes whose fields their unit's
    installed XML loader fills from the attributes named by its string literals (field name F + attribute name;
    declarations.json: name_evidence). }
  TXWideTable = class(TObject)
  private
    FWideStack: TXWideStack;                     { 04 }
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

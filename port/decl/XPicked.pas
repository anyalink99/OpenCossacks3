unit XPicked;
{$I oc3.inc}

{ Classes of the native unit XPicked declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes of detached-TypeInfo units whose fields the record's published field accessors name, and the fields their
  installed code evidences (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses;

type
  TXPickedObjects = class(TObject)
  private
    FProject: TComponent;                        { 04 TXProject }
    FObjects: TPersistentObjectList;             { 08 }
    FPickedList: TPersistentObjectList;          { 0C }
    FPickGroups: Boolean;                        { 10 }
    FPickGameManagerPlayer: Boolean;             { 11 }
    FPickPlayableObject: Boolean;                { 12 }
    FEnableEvent: Boolean;                       { 13 }
  end;

  TXPickedGameObjects = class(TXPickedObjects);

implementation

end.

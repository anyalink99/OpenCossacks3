unit XPlayer;
{$I oc3.inc}

{ Classes of the native unit XPlayer declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), second batch: data classes whose fields only the installed code of
  their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
  its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
  real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWScene, OSWPersistentClasses, XGameObject;

type
  TXTargetInfo = class(TObject)
  private
    FGameObject: TXGameObject;            { 04 TXGameObject }
    FTargetKind: Byte;                           { 08 }
    FIndex: Integer;                             { 0C }
    FObjectIndex: Integer;                       { 10 }
    FName: string;                               { 14 }
    FObjectName: string;                         { 18 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TXArmies = class(TObject)
  private
    Items: TPersistentObjectList; { 04 }
    Player: TObject; { 08 }
    Member1030: TPersistentObjectList; { 0C }
    Spacing: Single; { 10 }
  end;


implementation

end.

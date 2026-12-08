unit XPlayer;

{ Classes of the native unit XPlayer declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), second batch: data classes whose fields only the installed code of
  their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
  its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
  real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWScene, OSWMisc;

type
  TXTargetInfo = class(TObject)
  private
    FGameObject: TOSWBaseSceneObject;            { 04 TXGameObject }
    FTargetKind: Byte;                           { 08 }
    FIndex: Integer;                             { 0C }
    FObjectIndex: Integer;                       { 10 }
    FName: string;                               { 14 }
    FObjectName: string;                         { 18 }
  end;

type
  { type stub; layout declared elsewhere or pending (RTTI unit name XPlayer): the accepted XPlayer revision declares it, but its unit uses the template harness unit GB0078D8D8. }
  TXPlayers = class(TOSWCadenceAbleComponent);


implementation

end.

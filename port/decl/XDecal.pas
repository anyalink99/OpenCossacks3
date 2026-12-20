unit XDecal;
{$I oc3.inc}

{ Wave 2 (class-metadata-witness-202-20261214, Niotid): declared class layouts; methods stay native. }

interface

uses Classes, OSWPersistentClasses, OSWScene;

type

  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR method prefix. }
  TXDecalManager = class(TObject)
  private
    FDecals: TPersistentObjectList; { 04 }
    Collection: TCollection; { 08 }
    Scene: TOSWBaseSceneObject; { 0C }
    FMap: TObject; { 10 }
    Member0068: TObject; { 14 }
    Member0059: TObject; { 18 }
    Member1079: Integer; { 1C }
    Member0063: TPersistentObjectList; { 20 }
  end;


implementation

end.

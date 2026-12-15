unit XDecal;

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
    DefaultShaderLOD: TObject; { 14 }
    CubeMapShaderLOD: TObject; { 18 }
    NextDecalIndex: Integer; { 1C }
    CustomShaderLODs: TPersistentObjectList; { 20 }
  end;


implementation

end.

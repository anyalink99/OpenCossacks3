unit OSWOctree;
{$I oc3.inc}

{ Classes of native unit OSWOctree declared by class-metadata-witness-201-20261214 (Niotid). }

interface

uses OSWVectorLists, OSWVectorTypes;

type

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR segment TypeInfo unit. }
  TOctree = class(TObject)
  private
    WorldMinExtent: TAffineVector; { 04 }
    WorldMaxExtent: TAffineVector; { 10 }
    RootNode: Pointer; { 1C }
    MaxLevel: Integer; { 20 }
    NodeCount: Integer; { 24 }
    TriCountMesh: Integer; { 28 }
    TriCountOctree: Integer; { 2C }
    FUnknown30: Integer; { 30 no access in any build; type not evidenced; owner decision 2026-12-07 }
    TriangleFiler: TAffineVectorList; { 34 }
  end;

implementation

end.

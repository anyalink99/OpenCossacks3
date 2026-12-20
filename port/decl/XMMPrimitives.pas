unit XMMPrimitives;
{$I oc3.inc}

{ Classes of the native unit XMMPrimitives declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWTexture, OSWVectorTypes;

type
  TXMMPrimitiveCollection = class(TCollection)
  private
    FMaterial: TOSWMaterial;                     { 18 }
    FMaterialTextureImage: string;               { 1C }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): RTTI unit name. }
  TXMMPrimitiveItem = class(TCollectionItem)
  private
    Name: String; { 0C }
    Left: Single; { 10 }
    Top: Single; { 14 }
    Right: Single; { 18 }
    Bottom: Single; { 1C }
    Width: Single; { 20 }
    Height: Single; { 24 }
    CriticalScale: Single; { 28 }
    FUnknown2C: Integer; { 2C no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown30: Integer; { 30 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown34: Integer; { 34 no access in any build; type not evidenced; owner decision 2026-12-07 }
    FUnknown38: Integer; { 38 no access in any build; type not evidenced; owner decision 2026-12-07 }
    NoZoom: Boolean; { 3C }
  end;


implementation

end.

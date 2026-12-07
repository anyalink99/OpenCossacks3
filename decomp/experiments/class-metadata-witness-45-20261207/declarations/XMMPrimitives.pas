unit XMMPrimitives;

{ Classes of the native unit XMMPrimitives declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc;

type
  TXMMPrimitiveCollection = class(TCollection)
  private
    FMaterial: TOSWUpdateAbleObject;             { 18 TOSWMaterial }
    FMaterialTextureImage: string;               { 1C }
  end;

implementation

end.

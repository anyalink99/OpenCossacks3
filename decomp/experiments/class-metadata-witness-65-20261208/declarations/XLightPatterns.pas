unit XLightPatterns;

{ Classes of the native unit XLightPatterns (IDR method prefix XLightPatterns) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorTypes, OSWScene;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXLensFlareDataList = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

type
  { Eighteenth route (class-metadata-witness-18), sixth batch: data classes whose fields only the installed code of
    their unit touches; names from the script declaration / XML attribute literal that passes each field, else
    descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
    ancestor (B2, the real class in the field comment). }
  TXLightSourceData = class(TObject)
  private
    FPosition: TVector;                          { 04 }
    FSpotDirection: TVector;                     { 14 }
    FSpotExponent: Single;                       { 24 }
    FSpotCutOff: Single;                         { 28 }
    FConstAttenuation: Single;                   { 2C }
    FLinearAttenuation: Single;                  { 30 }
    FQuadraticAttenuation: Single;               { 34 }
    FShining: Boolean;                           { 38 }
    FAmbient: TVector;                           { 3C }
    FDiffuse: TVector;                           { 4C }
    FSpecular: TVector;                          { 5C }
    FLightStyle: TLightStyle;                    { 6C }
  end;

  { Sixty-third route (class-metadata-witness-63, ANON17): the lens flare data. Fields whose only attributable access is a constructor
    store are FUnknown<OFFSET> of the store width (COORDINATOR 2026-12-08); other names descriptive (identifier not
    evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2). declarations.json
    cites the native accesses. }
  TXLensFlareData = class(TObject)
  private
    FLensFlare: TOSWBaseSceneObject;             { 04 TOSWLensFlare; identifier not evidenced; role from code }
    FTextureLensFlare: TOSWBaseSceneObject;      { 08 TOSWTextureLensFlare; identifier not evidenced; role from code }
    FName: String;                               { 0C identifier not evidenced; role from code }
  end;

implementation

end.

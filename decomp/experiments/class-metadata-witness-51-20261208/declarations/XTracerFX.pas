unit XTracerFX;

{ Classes of the native unit XTracerFX declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), seventh batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWVectorTypes;

type
  TXTracerFXPoint = class(TObject)
  private
    FPosition: TAffineVector;                    { 04 }
    FKeyTime: Single;                            { 10 }
    FKeyIndex: Integer;                          { 14 }
    FWidthScale: Single;                         { 18 }
    FDirection: TAffineVector;                   { 1C }
    FLength: Single;                             { 28 }
    FVertex: TAffineVector;                      { 2C }
    FColor: TVector;                             { 38 }
  end;

type
  { Fortieth route (class-metadata-witness-40, META15W): a tracer life preset (IDR method prefix); names after the
    XML attributes of its load / save routines. }
  TXTracerFXLifePreset = class(TObject)
  private
    FColor: TVector;                             { 04 }
    FLifeTime: Single;                           { 14 }
    FMatTileLength: Single;                      { 18 }
    FTraceSize: Single;                          { 1C }
    FWaveLength: Single;                         { 20 }
    FAmplitude: Single;                          { 24 }
    FScaleRotation: Single;                      { 28 }
    FRotation: Single;                           { 2C }
  end;

implementation

end.

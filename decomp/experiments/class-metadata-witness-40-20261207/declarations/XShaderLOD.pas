unit XShaderLOD;

{ Classes of the native unit XShaderLOD declared by the fortieth class witness route (class-metadata-witness-40,
  META15W). TXShaderLOD: unit from the TypeInfo records of its unnamed IDR segment _Unit146 (Q-META12-1); field names
  after the XML attributes of its load / save routines, the squared distances descriptive (declarations.json:
  name_evidence). Own fields are evidenced by installed game code; the methods stay native. }

interface

type
  TXShaderLOD = class(TObject)
  private
    FShaderID: Integer;                          { 04 }
    FShaderIDNoBones: Integer;                   { 08 }
    FShaderIDIM: Integer;                        { 0C }
    FMatDisableInIMMode: Boolean;                { 10 }
    FNoRenderInIMMode: Boolean;                  { 11 }
    FMinDist: Single;                            { 14 }
    FMinDistSqr: Single;                         { 18 }
    FMaxDist: Single;                            { 1C }
    FMaxDistSqr: Single;                         { 20 }
    FMinDistIM: Single;                          { 24 }
    FMinDistIMSqr: Single;                       { 28 }
    FMaxDistIM: Single;                          { 2C }
    FMaxDistIMSqr: Single;                       { 30 }
  end;

implementation

end.

unit XShaderLOD;

{ Classes of the native unit XShaderLOD declared by the fortieth class witness route (class-metadata-witness-40,
  META15W). TXShaderLOD: unit from the TypeInfo records of its unnamed IDR segment _Unit146 (Q-META12-1); field names
  after the XML attributes of its load / save routines, the squared distances descriptive (declarations.json:
  name_evidence). Own fields are evidenced by installed game code; the methods stay native. }

interface

uses OSWPersistentClasses;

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

type
  { the child pool option (native TypeInfo 0x546328, unit XShaderLOD) }
  TXPoolOption = (poNone, poLibMat, poFull);

  { Forty-first route (class-metadata-witness-41, META15W): the LOD list of a shader; names after the XML attributes
    of its load / save routines, the range bounds descriptive. }
  TXShaderLODList = class(TObject)
  private
    FList: TPersistentObjectList;                { 04 }
    FMinDist: Single;                            { 08 }
    FMinDistSqr: Single;                         { 0C }
    FMaxDist: Single;                            { 10 }
    FMaxDistSqr: Single;                         { 14 }
    FMinDistIM: Single;                          { 18 }
    FMinDistIMSqr: Single;                       { 1C }
    FMaxDistIM: Single;                          { 20 }
    FMaxDistIMSqr: Single;                       { 24 }
    FEnabled: Boolean;                           { 28 }
    FChildPooled: TXPoolOption;                  { 29 }
    FChildPoolMax: Single;                       { 2C }
    FChildPoolMaxSqr: Single;                    { 30 }
  end;

implementation

end.

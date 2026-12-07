unit XColorTable;

{ Classes of the native unit XColorTable declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fifth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses;

type
  TRGBA = record
    R, G, B, A: Byte;
  end;

  TXColorTableItem = class(TObject)
  private
    FSkyDomeHorizon: TRGBA;                      { 04 }
    FSkyDomeTop: TRGBA;                          { 08 }
    FFog: TRGBA;                                 { 0C }
    FAmbient: TRGBA;                             { 10 }
    FCloudFogColor: TRGBA;                       { 14 }
    FCloudColor: TRGBA;                          { 18 }
    FLSAmbient: TRGBA;                           { 1C }
    FLSDiffuse: TRGBA;                           { 20 }
    FLSSpecular: TRGBA;                          { 24 }
    FMoonAmbient: TRGBA;                         { 28 }
    FMoonDiffuse: TRGBA;                         { 2C }
    FMoonSpecular: TRGBA;                        { 30 }
    FShadowBlendingDiffuse: TRGBA;               { 34 }
    FFogStart: Word;                             { 38 }
    FFogEnd: Word;                               { 3A }
    FFogMode: Byte;                              { 3C }
    FHFogStart: Word;                            { 3E }
    FHFogMode: Byte;                             { 40 }
    FFogBack: TRGBA;                             { 41 }
    FFogDepthFactor: Single;                     { 48 }
    FCloudFogBackColor: TRGBA;                   { 4C }
    FSpaceHeightScale: Single;                   { 50 }
    FFogExpDepthFactor: Single;                  { 54 }
    FName: string;                               { 58 }
  end;

type
  { Fortieth route (class-metadata-witness-40, META15W): the static colour tables (detached TypeInfo unit); FTables
    descriptive, FTag: a String only the constructor clears (review point). }
  TXStaticColorTables = class(TObject)
  private
    FTables: TPersistentObjectList;              { 04 }
    FTag: String;                                { 08 }
  end;

implementation

end.

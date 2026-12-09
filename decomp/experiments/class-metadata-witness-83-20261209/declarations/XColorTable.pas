unit XColorTable;

{ Classes of the native unit XColorTable declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fifth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses OSWPersistentClasses, XDateTimeManager, XLightPatterns;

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

  { Thirty-eighth route: the static colour tables of the colour table interface (descriptive names: no RTTI). }
  TXStaticColorTables = class(TObject)
  private
    FTables: TPersistentObjectList;              { 04 }
    FFileName: String;                           { 08 }
  end;

  { Thirty-eighth route (class-metadata-witness-38, CORE14): a colour table of 24 hourly items (descriptive names:
    no RTTI). }
  TXColorTable = class(TObject)
  private
    FName: String;                               { 04 }
    FItems: array[0..23] of TXColorTableItem;    { 08 }
  end;

  { Thirty-ninth route (class-metadata-witness-39, CORE15): the colour table interface of the environment (names from
    its detached TypeInfo record; FTables descriptive). }
  TXColorTableInterface = class(TObject)
  private
    FTables: array[0..11] of TXColorTable;       { 04 }
    FDateTimeManager: TXDateTimeManager;         { 34 }
    FStaticTables: TXStaticColorTables;          { 38 }
    FLightPatterns: TXLightPatterns;             { 3C }
    FCurrTableInd: Integer;                      { 40 }
    FFileName: String;                           { 44 }
  end;

implementation

end.

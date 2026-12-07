unit XCover;

{ Classes of the native unit XCover (IDR method prefix XCover) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWVectorLists;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXLODDataList = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

  TXCoverObjLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

  TXCoverLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

type
  { Eighteenth route (class-metadata-witness-18), second batch: data classes whose fields only the installed code of
    their unit touches; names from the XML attribute literals that code uses with each field, else descriptive after
    its role (declarations.json: name_evidence); undeclared class types as their nearest declarable ancestor (B2, the
    real class in the field comment). }
  TXLODData = class(TObject)
  private
    FDMin: Single;                               { 04 }
    FDMax: Single;                               { 08 }
    FDMinSquared: Single;                        { 0C }
    FDMaxSquared: Single;                        { 10 }
    FIndex: Integer;                             { 14 }
    FFile: string;                               { 18 }
  end;

type
  { Forty-second route (class-metadata-witness-42, META15W): a cover object type; names after the XML attributes and
    child nodes of its load routine, FTotalFreq descriptive. }
  TXCoverObj = class(TObject)
  private
    FMeshIndices: TIntegerList;                  { 04 }
    FMeshFreqs: TBaseList;                       { 08 TSingleList }
    FMaterialIndices: TIntegerList;              { 0C }
    FMaxFreq: Single;                            { 10 }
    FAverageFreq: Single;                        { 14 }
    FMinFreq: Single;                            { 18 }
    FLerpPower: Single;                          { 1C }
    FDepth: Single;                              { 20 }
    FAverageDist: Single;                        { 24 }
    FRand: Single;                               { 28 }
    FSeason: Integer;                            { 2C }
    FNumCells: Integer;                          { 30 }
    FTotalFreq: Single;                          { 34 }
  end;

implementation

end.

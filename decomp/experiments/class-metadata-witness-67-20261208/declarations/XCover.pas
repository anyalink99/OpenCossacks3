unit XCover;

{ Classes of the native unit XCover (IDR method prefix XCover) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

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

  { Sixty-third route (class-metadata-witness-63, ANON17): the cover mesh library. Fields whose only attributable access is a constructor
    store are FUnknown<OFFSET> of the store width (COORDINATOR 2026-12-08); other names descriptive (identifier not
    evidenced; role from code); undeclared class types as their nearest declarable ancestor (B2). declarations.json
    cites the native accesses. }
  TXCoverMeshLibrary = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FUnknown8: Integer;                          { 08 only written (zero) by the constructor; role not evidenced }
    FUnknownC: Integer;                          { 0C cleared by the constructor and by the cover manager routine 0x5762E4; role not evidenced }
    FUnknown10: Integer;                         { 10 cleared by the constructor and by the cover manager routine 0x5762E4; role not evidenced }
  end;

implementation

end.

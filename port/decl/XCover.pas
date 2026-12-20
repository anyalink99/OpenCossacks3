unit XCover;
{$I oc3.inc}

{ Classes of the native unit XCover (IDR method prefix XCover) declared by the class witness routes. }

interface

uses OSWPersistentClasses, OSWTexture, OSWVectorTypes;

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


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR method prefix. }
  TXCoverManager = class(TObject)
  private
    Materials: TOSWMaterialLibrary; { 04 }
    FMatLibFile: String; { 08 }
    FDepthMax: Single; { 0C }
    DepthMaxSquared: Single; { 10 }
    Covers: TXCoverLibrary; { 14 }
    Meshes: TObject; { 18 }
    Member0002: TOSWLibMaterial; { 1C }
    Member0705: TVector; { 20 }
    Member0706: TVector; { 30 }
    Member0707: TVector; { 40 }
    Member0710: TVector; { 50 }
    Member0019: TVector; { 60 }
    Member0020: TVector; { 70 }
    Member0021: TVector; { 80 }
    Member0023: TVector; { 90 }
    FTwoSideLightLerp: Boolean; { A0 }
    Member1231: Single; { A4 }
    FAdvanceMode: Boolean; { A8 }
  end;



implementation

end.

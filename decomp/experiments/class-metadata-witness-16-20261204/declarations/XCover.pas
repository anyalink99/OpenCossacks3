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

implementation

end.

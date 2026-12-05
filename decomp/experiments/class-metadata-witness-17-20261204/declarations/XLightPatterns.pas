unit XLightPatterns;

{ Classes of the native unit XLightPatterns (IDR method prefix XLightPatterns) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed constructor of each class, which
    creates the persistent object list it stores. Methods are outside this description. }
  TXLensFlareDataList = class(TObject)
  private
    FItems: TPersistentObjectList;
  end;

implementation

end.

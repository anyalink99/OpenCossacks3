unit XWorld;

{ Classes of the native unit XWorld (RTTI unit name) declared by the class witness routes. }

interface

uses OSWPersistentClasses;

type
  { Eighth route (class-metadata-witness-8): a persistent object list whose one own field is a dword the installed
    constructor clears. Methods are outside this description. }
  TXCell = class(TPersistentObjectList)
  private
    FTag: Integer;
  end;

implementation

end.

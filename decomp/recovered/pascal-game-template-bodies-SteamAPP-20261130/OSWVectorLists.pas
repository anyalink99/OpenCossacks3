unit OSWVectorLists;

{ GLScene VectorLists as linked into the game: TBaseList (VMT 0x4A8838, size 0x24) and TPtrList
  (VMT 0x4A9100, size 0x28; its one field at 0x24 is the item array). }

interface

uses Classes, SysUtils, OSWPersistentClasses;

type
  TBaseListOption = (blSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TBaseList = class(TPersistentObject)
  private
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FBufferItem: PByteArray;
    FOptions: TBaseListOptions;
    FRevision: LongWord;
    FTagString: string;
  public
    property Count: Integer read FCount;
  end;

  TPtrList = class(TBaseList)
  private
    FList: PPointerList;
  public
    property List: PPointerList read FList;
  end;

implementation

end.

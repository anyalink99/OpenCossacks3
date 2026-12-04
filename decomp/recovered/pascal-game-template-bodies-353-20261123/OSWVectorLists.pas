unit OSWVectorLists;

{ The lists of the native unit OSWVectorLists (RTTI unit name; the OSW fork of GLScene VectorLists) as far as the
  face groups of OSWVectorFileObjects need them. TBaseList's own fields are those of class-metadata-witness-8
  (evidenced by the installed routines of the class; GLScene names and layout): FCount at offset 8, after
  TPersistentObject's VMT and interface pointers. TIntegerList adds FList (GLScene TIntegerList). Count is GLScene's
  property; its setter SetCount is outside this description. }

interface

uses SysUtils, OSWPersistentClasses;

type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TBaseList = class(TPersistentObject)
  private
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FBufferItem: PByteArray;
    FOptions: TBaseListOptions;
    FClearReleasesMemory: Boolean;
  protected
    FBaseList: PByteArray;
    FItemSize: Integer;
  public
    property Count: Integer read FCount;
  end;

  TIntegerList = class(TBaseList)
  private
    FList: PIntegerArray;
  end;

implementation

end.

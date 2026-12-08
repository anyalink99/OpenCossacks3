unit OSWVectorLists;

{ Classes of the native unit OSWVectorLists (the OSW fork of GLScene VectorLists): class-metadata-witness-9's
  declaration of the two lists the generator creates, with their constructors as dep_<VA> boundaries
  (TIntegerList.Create 0x4AA4E4, TAffineVectorList.Create 0x4A9B84). Field names follow GLScene VectorLists where
  the fork keeps the GLScene layout. Other classes and methods are outside this description. }

interface

uses SysUtils, Classes, OSWVectorTypes, OSWPersistentClasses;

type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;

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
  end;

  TBaseVectorList = class(TBaseList);

  TAffineVectorList = class(TBaseVectorList)
  private
    FList: PAffineVectorArray;
  public
    constructor dep_004A9B84;                            { Create }
  end;

  TSingleList = class(TBaseList);

  TIntegerList = class(TBaseList)
  private
    FList: PIntegerArray;
  public
    constructor dep_004AA4E4;                            { Create }
  end;

implementation

constructor TAffineVectorList.dep_004A9B84; begin end;
constructor TIntegerList.dep_004AA4E4; begin end;

end.

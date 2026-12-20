unit OSWVectorLists;
{$I oc3.inc}

{ Classes of the native unit OSWVectorLists (RTTI unit name; the OSW fork of GLScene VectorLists) declared by the
  class witness routes. Field names follow GLScene VectorLists where the fork keeps the GLScene layout. Methods are
  outside this description. }

interface

uses SysUtils, Classes, OSWVectorTypes, OSWPersistentClasses;

type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TSingleArrayList = array[0..MaxInt shr 4] of Single;
  PSingleArrayList = ^TSingleArrayList;
  TMatrixArray = array[0..MaxInt shr 7] of TMatrix;
  PMatrixArray = ^TMatrixArray;

  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed routines of each class. }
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
  end;

  TMatrixList = class(TBaseVectorList)
  private
    FList: PMatrixArray;
  end;

  TIntegerList = class(TBaseList)
  private
    FList: PIntegerArray;
  end;

  TPtrList = class(TBaseList)
  private
    FList: PPointerList;
  end;

  { Thirty-sixth route (class-metadata-witness-36, CORE14): GLScene VectorLists TSingleList / TByteList. }
  TSingleList = class(TBaseList)
  private
    FList: PSingleArrayList;                     { 24 }
  end;

  TByteList = class(TBaseList)
  private
    FList: PByteArray;                           { 24 }
  end;

implementation

end.

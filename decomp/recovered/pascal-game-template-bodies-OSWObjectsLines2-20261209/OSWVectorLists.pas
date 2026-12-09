unit OSWVectorLists;

{ OSWObjectsLines revision companion (wave 14 ANON17): the OSWVFOBuildList revision's copy with TSingleList (VMT
  0x4A8E78, parent TBaseList, InstanceSize $28) and its FList at +24, GLScene's List read side (the NURBS knots that
  TOSWLines.BuildList passes to gluNurbsCurve with Count).

  OSWVFOBuildList revision companion (wave 14 ANON15): classes of the native unit OSWVectorLists (the OSW fork of
  GLScene VectorLists), as far as the mesh object's fields and TMeshObject.BuildList need them. TBaseList's fields are
  those of class-metadata-witness-8 / -9 (GLScene names and layout; FCount at +08 after TPersistentObject's VMT and
  interface pointers), TAffineVectorList's FList those of class-metadata-witness-9 (the XSpacePartition revision's
  copy of this unit). The parents follow the native VMTs (TBaseVectorList 0x4A8900, TAffineVectorList 0x4A89F8 and
  TVectorList 0x4A8AF8 under TBaseVectorList, TTexPointList 0x4A8CD8 and TIntegerList 0x4A8DA8 under TBaseList,
  InstanceSize $28 each); TVectorList's FList at +24 is the colour array BuildList passes per vertex (read as the
  accepted mesh-geometry layer's 40-byte vector-list classes); GLScene's Count and List properties are their read
  sides. TTexPointList is declared for the type of the mesh's light-map coordinates (its own field is outside this
  description). Other classes and methods are outside this description. }

interface

uses SysUtils, Classes, OSWVectorTypes, OSWPersistentClasses;

type
  TBaseListOption = (bloExternalMemory, bloSetCountResetsMemory);
  TBaseListOptions = set of TBaseListOption;

  TAffineVectorArray = array[0..MaxInt shr 4] of TAffineVector;
  PAffineVectorArray = ^TAffineVectorArray;
  TVectorArray = array[0..MaxInt shr 5] of TVector;
  PVectorArray = ^TVectorArray;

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

  TBaseVectorList = class(TBaseList);

  TAffineVectorList = class(TBaseVectorList)
  private
    FList: PAffineVectorArray;
  public
    property List: PAffineVectorArray read FList;
  end;

  TVectorList = class(TBaseVectorList)
  private
    FList: PVectorArray;
  public
    property List: PVectorArray read FList;
  end;

  TTexPointList = class(TBaseList);

  TSingleArrayList = array[0..MaxInt shr 4] of Single;
  PSingleArrayList = ^TSingleArrayList;

  TSingleList = class(TBaseList)
  private
    FList: PSingleArrayList;
  public
    property List: PSingleArrayList read FList;
  end;

  TIntegerList = class(TBaseList)
  private
    FList: PIntegerArray;
  end;

implementation

end.

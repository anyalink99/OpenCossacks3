unit XSpacePartition;

{ Batch 3 (Niotid): declared layout of TXSpaceChild (IDR method prefix XSpacePartition); methods stay native. }

interface

uses OSWVectorTypes, OSWPersistentClasses, OSWScene, XShaderLOD;

type
  TXSpaceChild = class(TObject)
  private
    FPartition: TOSWBaseSceneObject;             { 04 TXSpacePartition }
    FSectors: TPersistentObjectList;             { 08 }
    FSceneObject: TOSWBaseSceneObject;           { 0C }
    FRenderStamp: Integer;                       { 10 }
    FUpdateStamp: Integer;                       { 14 }
    FCellMinX: Integer;                          { 18 }
    FCellMinY: Integer;                          { 1C }
    FCellMaxX: Integer;                          { 20 }
    FCellMaxY: Integer;                          { 24 }
    FCollisionEnabled: Boolean;                  { 28 }
    FContacts: TPersistentObjectList;            { 2C }
    FBoundingMode: Byte;                         { 30 }
    FBoundingData: Byte;                         { 31 }
    FBoundingSpace: Byte;                        { 32 }
    FBoundsMin: TAffineVector;                   { 34 }
    FBoundsMax: TAffineVector;                   { 40 }
    FRadius: Single;                             { 4C }
    FCollisionMargin: Single;                    { 50 }
    FNearRenderGroup: TObject;                   { 54 TXRenderPoolItem }
    FFarRenderGroup: TObject;                    { 58 TXRenderPoolItem }
    FRenderCallbacks: TXRenderShaderLODList;     { 5C }
    FViewDistance: Single;                       { 60 }
    FEventAlignPad: Integer;                     { 64 layout-only (V5): alignment pad before native FOnDestroy }
    FUnknown68: Integer;                         { 68 }
    FUnknown6C: Integer;                         { 6C }
    FCollisionObject: Pointer;                   { 70 }
    FCollisionStamp: Integer;                    { 74 }
    FPriority: Integer;                          { 78 }
    FFlags: Byte;                                { 7C }
  end;

implementation

end.

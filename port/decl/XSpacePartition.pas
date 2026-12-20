unit XSpacePartition;
{$I oc3.inc}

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
    FField0976: Integer;                       { 14 }
    FField0154: Integer;                          { 18 }
    FField0155: Integer;                          { 1C }
    FField0152: Integer;                          { 20 }
    FField0153: Integer;                          { 24 }
    FField0162: Boolean;                  { 28 }
    FContacts: TPersistentObjectList;            { 2C }
    FBoundingMode: Byte;                         { 30 }
    FBoundingData: Byte;                         { 31 }
    FBoundingSpace: Byte;                        { 32 }
    FBoundsMin: TAffineVector;                   { 34 }
    FBoundsMax: TAffineVector;                   { 40 }
    FRadius: Single;                             { 4C }
    FField0167: Single;                    { 50 }
    FField0528: TObject;                   { 54 TXRenderPoolItem }
    FField0286: TObject;                    { 58 TXRenderPoolItem }
    FField0691: TXRenderShaderLODList;     { 5C }
    FField1002: Single;                       { 60 }
    FEventAlignPad: Integer;                     { 64 layout-only (V5): alignment pad before native FOnDestroy }
    FUnknown68: Integer;                         { 68 }
    FUnknown6C: Integer;                         { 6C }
    FField0168: Pointer;                   { 70 }
    FField0170: Integer;                    { 74 }
    FPriority: Integer;                          { 78 }
    FFlags: Byte;                                { 7C }
  end;

implementation

end.

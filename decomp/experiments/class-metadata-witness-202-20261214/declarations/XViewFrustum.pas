unit XViewFrustum;

{ Classes of the native unit XViewFrustum (RTTI unit name) declared by the class witness routes. }

interface

uses OSWVectorLists;

type
  { Eighth route (class-metadata-witness-8): an affine vector list that adds no fields to TAffineVectorList:
    InstanceSize equals the parent's in the game image. Methods are outside this description. }
  TXVector3fList = class(TAffineVectorList);


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): IDR method prefix. }
  TXViewFrustum = class(TObject)
  private
    FPlanes: array[0..23] of Single; { 04 }
    FCorners: array[0..23] of Single; { 64 }
    FCullCorners: array[0..23] of Single; { C4 }
    FSlicePoints: TXVector3fList; { 124 }
    FCullSlicePoints: TXVector3fList; { 128 }
    FSliceHeight: Single; { 12C }
    FDepthScale: Single; { 130 }
    FViewportWidth: Integer; { 134 }
    FViewportHeight: Integer; { 138 }
  end;



implementation

end.

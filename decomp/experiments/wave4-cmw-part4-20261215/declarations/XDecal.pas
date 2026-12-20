unit XDecal;

interface

uses Classes, Wave4Part4Base;

type
  TXDecal = class(TOSWCustomSceneObject)
  public
    FName: AnsiString;
    FHeightField: TObject;
    FWidth: Single;
    FHeight: Single;
    TexOffset: TAffineVector;
    ScaleFactor: TAffineVector;
    TexScale: TAffineVector;
    Dimensions: TAffineVector;
    FTexRollAngle: Single;
    Member1214: Extended;
    Member1213: Extended;
    FEpsilon: Single;
    FTexRotateEnable: Boolean;
    FTexScaleEnable: Boolean;
    FTexOffsetEnable: Boolean;
    FTexOffsetByRotate: Boolean;
    FTexFlipVertical: Boolean;
    FSelectionOffset: Single;
    FSelected: Boolean;
    SelectionColor: TVector;
    Member1270: TObject;
    Member1273: TObject;
    Manager: TObject;
    FMaterialName: AnsiString;
    FField0118: AnsiString;
    FField1019: AnsiString;
    FField0792: AnsiString;
    VertexCount: Integer;
    FReserved150: array[0..1] of Cardinal;
  end;

  TXDecalItem = class(TCollectionItem)
  public
    FName: AnsiString;
    FDecal: TXDecal;
  end;

  TXDecalCollection = class(TCollection)
  public
    FFileName: AnsiString;
    FMaterialLibraryInterface: TObject;
    FHeightField: TObject;
    Manager: TObject;
  end;

implementation

end.

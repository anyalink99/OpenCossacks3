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
    TexSin: Extended;
    TexCos: Extended;
    FEpsilon: Single;
    FTexRotateEnable: Boolean;
    FTexScaleEnable: Boolean;
    FTexOffsetEnable: Boolean;
    FTexOffsetByRotate: Boolean;
    FTexFlipVertical: Boolean;
    FSelectionOffset: Single;
    FSelected: Boolean;
    SelectionColor: TVector;
    XSampling: TObject;
    YSampling: TObject;
    Manager: TObject;
    FMaterialName: AnsiString;
    FAutumnMaterialName: AnsiString;
    FWinterMaterialName: AnsiString;
    FSpringMaterialName: AnsiString;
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

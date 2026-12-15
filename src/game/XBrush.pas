unit XBrush;

interface

uses OSWGeometry, XProperty;

type
  TXBrushSize = (mbs0, mbs1, mbs2, mbs3, mbs4, mbs5, mbs6, mbs7, mbs8, mbs9, mbs10, mbs11, mbs12,
    mbs13, mbs14, mbs15, mbs16, mbs17, mbs18, mbs19, mbs20, mbs21, mbs22, mbs23, mbs24, mbs25,
    mbs26, mbs27, mbs28, mbs29, mbs30, mbs31, mbs32, mbs33, mbs34, mbs35, mbs36, mbs37, mbs38,
    mbs39, mbs40, mbs41, mbs42, mbs43, mbs44, mbs45, mbs46, mbs47, mbs48, mbs49, mbs50, mbs51,
    mbs52, mbs53, mbs54, mbs55, mbs56, mbs57, mbs58, mbs59); // @size $01
  TXBrushType = (mbtNone, mbtHeight, mbtTexture, mbtCliff, mbtGameObject, mbtDecal, mbtCollision,
    mbtConstructor, mbtArea, mbtPattern, mbtPatternMask, mbtColor); // @size $01
  TXBrushCollision = (mbcNone, mbcDraw, mbcClear); // @size $01
  TXBrushPatternMask = (mbpNone, mbpDraw, mbpClear, mbpFill); // @size $01
  TXBrushColorOp = (mbcoNone, mbcoReplace, mbcoAdd, mbcoMul, mbcoMix, mbcoClear); // @size $01
  TXBrushHeight = (mbhNone, mbhRaise, mbhLower, mbhSmooth, mbhPlateau, mbhRandom); // @size $01

  TXBrushColorPaint = record // @size $14
    Blend: Boolean; // @offset $00
    Mode: TXBrushColorOp; // @offset $01
    Color: TVector; // @offset $04
  end;

  TXBrushGameObject = record // @size $34
    ObjectName: AnsiString; // @offset $00
    RaceName: AnsiString; // @offset $04
    Position: TAffineVector; // @offset $08
    Actor: TXActorProperty; // @offset $14
    Material: TXMaterialProperty; // @offset $18
    Scale: TXScaleProperty; // @offset $1C
    DirectionUp: TXDirectionUpProperty; // @offset $20
    Dispersition: TXDispersitionProperty; // @offset $24
    AutoChildren: TXAutoChildrenProperty; // @offset $28
    Decal: TXDecalProperty; // @offset $2C
    Player: TObject; // @offset $30
  end;

  TXBrushDecalPaint = record // @size $10
    Name: AnsiString; // @offset $00
    Rotation: Single; // @offset $04
    Scale: Single; // @offset $08
    Height: Single; // @offset $0C
  end;

  TXBrushPatternPaint = record // @size $04
    Name: AnsiString; // @offset $00
  end;

const
  TXBrushSizePalette: array[0..19] of TXBrushSize = (
    mbs0, mbs1, mbs2, mbs3, mbs4, mbs5, mbs6, mbs7, mbs8, mbs9,
    mbs10, mbs11, mbs12, mbs13, mbs14, mbs15, mbs16, mbs17, mbs18, mbs19);

implementation

// @unit-initialization $574320
// @unit-finalization $5742F0
initialization
finalization
end.

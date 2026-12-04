unit XPatternMask;

{ Source revision of GB007650B0 (game-template-bodies-140-20261123): TXPatternMask.SetSize in the real unit
  XPatternMask. The unit's class TXPatternMask (VMT 0x764BC4, size 0xE0, parent TOSWBaseSceneObject; TypeInfo 0x764C98,
  no own published properties; InitTable 0x764C74: the mask at A8). Delphi 7 numbers a unit's anonymous types in
  declaration order, every class declaration takes one number before its fields: TXPatternMask `.1`, the mask's
  `array of array of Boolean`: inner level `.2` (0x764B28, element Boolean) and outer level `.3` (0x764B50, element
  `.2`), which this body sizes.

  Layout (names invented, no RTTI; they do not reach the image): FColumnCount A0 and FRowCount A4 (this body:
  `SetLength(FMask, FRowCount, FColumnCount)`; the cell reader 0x764DD4 checks the row against A4 and the column
  against A0), FMask A8, FCornerA AC and FCornerB B8 (two TAffineVectors that 0x764F38 copies, negating Z, and orders
  into a rectangle), FTerrain C4 (the terrain the world's builder 0x5DAE49 assigns after creating the mask, its own
  0x5DABB3 TXTerrain; the renderer 0x76510E draws only when it is assigned; typed with its nearest declarable ancestor
  TOSWCustomSceneObject, owner decision B2), FLift C8 (Single; the constructor 0x764CC0 sets 0.01, no other access,
  owner decision V5), FColor CC (TVector; the constructor sets (0.3, 0, 0, 0.5), the renderer passes it to glColor4f
  0x7653B4), FFrustum DC (the TXViewFrustum the constructor creates and the renderer updates and queries,
  0x765163/0x765174; typed as its ancestor TObject, B2).

  Boundaries: the mask clear 0x764D9C (zeroes every cell; static method of the class) as the round's dep_<VA>
  method (targets.json). Create (0x764CC0), Destroy (0x764D50) and BuildList (0x7650F0) stay in their rounds. }

interface

uses
  OSWVectorTypes, OSWScene;

type
  TXPatternMask = class(TOSWBaseSceneObject)
  private
    FColumnCount: Integer;                   { A0 }
    FRowCount: Integer;                      { A4 }
    FMask: array of array of Boolean;        { A8 }
    FCornerA: TAffineVector;                 { AC }
    FCornerB: TAffineVector;                 { B8 }
    FTerrain: TOSWCustomSceneObject;         { C4 }
    FLift: Single;                           { C8 }
    FColor: TVector;                         { CC }
    FFrustum: TObject;                       { DC }
    procedure dep_00764D9C;                  { Clear }
  public
    procedure SetSize(ARowCount, AColumnCount: Integer);
  end;

implementation

procedure TXPatternMask.dep_00764D9C;
begin
end;

procedure TXPatternMask.SetSize(ARowCount, AColumnCount: Integer);
begin
  FColumnCount := AColumnCount;
  FRowCount := ARowCount;
  SetLength(FMask, FRowCount, FColumnCount);
  dep_00764D9C;
end;

end.

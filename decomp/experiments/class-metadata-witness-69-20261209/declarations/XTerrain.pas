unit XTerrain;
{ XManager revision companion (wave 14 ANON17): the 20-byte terrain cell record that TXEditManager holds twice (+$C0
  and +$18C) and passes by reference to the XTerrain routine 0x80EF04 (from +$C0) and to its own setter 0x73EE34
  (from +$18C, a const record parameter copied by five movsd). Field widths and signedness are those of the accepted
  view TPRec of 0x80EF04 (game-template-bodies-115, GB0080EF04): three SmallInts, two Bytes, a ShortInt, two Bytes,
  then two Integers at +$0C/+$10 (natural alignment, no explicit pad); TXEditManager.Create (0x73D975..0x73D9BD)
  initialises exactly these members. Names descriptive (offset names): the native type name is not evidenced and
  the record has no TypeInfo (unmanaged). The rest of the unit is outside this description. }
interface

uses OSWObjects, XHeightField, XTerrainData, OSWScene, XWater, XTerrainBorders;
type
  TXTerrainCellInfo = record
    F00, F02, F04: SmallInt;
    F06, F07: Byte;
    F08: ShortInt;
    F09, F0A: Byte;
    F0C, F10: Integer;
  end;
type
  { Sixty-ninth route (class-metadata-witness-69, ANON18): the terrain. Published field accessors; +$E4 / +$E8 from installed code
    (declarations.json). }
  TXTerrain = class(TOSWDummyCube)
  private
    FTerrainData: TXTerrainData;                 { C8 }
    FHeightField: TXHeightField;                 { CC }
    FTerrainSet: TXTerrainSet;                   { D0 }
    FWidth: Integer;                             { D4 }
    FHeight: Integer;                            { D8 }
    FParentSceneObject: TOSWBaseSceneObject;     { DC }
    FWaterManager: TXWaterManager;               { E0 }
    FShaderLODList: TObject;                     { E4 identifier not evidenced; role from code }
    FTerrainBorders: TXTerrainBorders;           { E8 identifier not evidenced; role from code }
    FRayCastPrecision: Single;                   { EC }
    procedure dep_0080CFB0(Value: Integer);
    procedure dep_0080CFBC(Value: Integer);
    procedure dep_0080CFCC(Value: TXTerrainSet);
  published
    property HeightField: TXHeightField read FHeightField;
    property Width: Integer read FWidth write dep_0080CFB0;
    property Height: Integer read FHeight write dep_0080CFBC;
    property TerrainSet: TXTerrainSet read FTerrainSet write dep_0080CFCC;
    property TerrainData: TXTerrainData read FTerrainData;
    property ParentSceneObject: TOSWBaseSceneObject read FParentSceneObject write FParentSceneObject;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
    property RayCastPrecision: Single read FRayCastPrecision write FRayCastPrecision;
  end;

implementation
procedure TXTerrain.dep_0080CFB0(Value: Integer); begin end;
procedure TXTerrain.dep_0080CFBC(Value: Integer); begin end;
procedure TXTerrain.dep_0080CFCC(Value: TXTerrainSet); begin end;

end.

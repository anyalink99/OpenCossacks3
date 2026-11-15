unit TerrainMask98;

interface

uses TerrainSlope98;

type
  TGeneratorMaskRows98 = array of array of Byte;

  TTerrainMask98 = class(TTerrainSlope98)
  private
    Pad09C: array[0..7] of Byte;
  public
    Mask, Snapshot: TGeneratorMaskRows98;
    procedure SnapshotMask;
  end;

implementation

procedure TTerrainMask98.SnapshotMask;
var
  Row, Column: Integer;
begin
  for Row := 0 to High(Mask) do
    for Column := 0 to High(Mask) do
      Snapshot[Row][Column] := Mask[Row][Column];
end;

end.

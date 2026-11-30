unit GB00755010_G5;
{ _Unit267: writes one terrain cell at a position given relative to the grid centre. The half sizes are
  computed into two locals first; the owner -> terrain -> data chain is written out in each statement and
  kept by dcc32 as one common subexpression (edi). }
interface
type
  { XTerrainData cell (13 bytes, the element of TXTerrainData.FCells, copied by the setter 0x82ED4C) }
  TCell = packed record
    A, B, C: Integer;
    Dirty: Boolean;
  end;

  { XTerrainData.TXTerrainData (VMT 0x82DA18, 104 bytes): only the members used here }
  TXTerrainData = class(TObject)
  private
    FWidth: Integer;                  // 04
    FHeight: Integer;                 // 08
  public
    procedure dep_0082ED4C(X, Y: Integer; Cell: TCell);  { SetCell }
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  { XTerrain.TXTerrain (VMT 0x80CB8C, 240 bytes, a TOSWDummyCube): its terrain data at C8 }
  TXTerrain = class(TObject)
  private
    FUnknown04: array[$04..$C7] of Byte;
    FData: TXTerrainData;             // C8
  end;

  { the painter's owner: its terrain at 10 }
  TXPatternOwner = class(TObject)
  private
    FUnknown04: array[$04..$0F] of Byte;
    FTerrain: TXTerrain;              // 10
  end;

  { _Unit267 pattern painter (called from 0x755F30) }
  TXPatternPainter = class(TObject)
  private
    FOwner: TXPatternOwner;           // 04
  public
    procedure PaintCell(X, Y: Integer; const Cell: TCell);
  end;

implementation

procedure TXTerrainData.dep_0082ED4C(X, Y: Integer; Cell: TCell); begin end;

procedure TXPatternPainter.PaintCell(X, Y: Integer; const Cell: TCell);
var
  HalfHeight, HalfWidth: Integer;
begin
  HalfHeight := FOwner.FTerrain.FData.Height div 2;
  HalfWidth := FOwner.FTerrain.FData.Width div 2;
  FOwner.FTerrain.FData.dep_0082ED4C(HalfWidth + Y, X + HalfHeight, Cell);
end;

end.

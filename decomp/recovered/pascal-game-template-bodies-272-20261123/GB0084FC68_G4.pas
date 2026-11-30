//sym TXCliffBlockSet.Create
unit GB0084FC68_G4;
{ XCliff: the set of cliff blocks (TXCliffBlockSet, TObject, instance size $440).
  Field layout from its constructor and its Init routine (0x84FCE4): per block
  kind (113 kinds) a dynamic array of blocks and one of helper objects, the
  block counts copied from a typed constant, margins (SetMarginX/Y/Z). }
interface
type
  TXCliffBlockCounts = array[0..112] of Byte;
  TXCliffBlockSet = class(TObject)
  public
    FCliffBlockSetName: string;
    FBlocks: array[0..112] of array of TObject;
    FHelpers: array[0..112] of array of TObject;
    FCurrentLibMatName: string;
    F394: array[$394..$3AB] of Byte;
    F3AC: Boolean;
    FOwner: TObject;
    F3B4: Boolean;
    F3B8: Integer;
    F3BC: Integer;
    FMarginX: Single;
    FMarginY: Single;
    FMarginZ: Single;
    FCounts: TXCliffBlockCounts;
    constructor Create(AOwner: TObject);
    procedure dep_0084FCE4;   { (re)builds the blocks of every kind }
  end;
const
  dep_008FA850: TXCliffBlockCounts = (
    0, 2, 1, 2, 3, 1, 2, 1, 2, 2, 2, 1, 3, 2, 1, 1, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 2, 2, 1, 2, 
    2, 1, 1, 1, 1, 2, 2, 1, 2, 0, 0, 1, 0, 0, 1, 1, 1, 1, 0, 0, 1, 0, 0, 2, 1, 2, 1, 1, 1, 2, 1, 
    2, 1, 1, 1, 1, 0, 0, 1, 0, 0, 2, 1, 2, 1, 0, 0, 2, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);   { default block counts }
implementation
procedure TXCliffBlockSet.dep_0084FCE4; begin end;
constructor TXCliffBlockSet.Create(AOwner: TObject);
begin
  inherited Create;
  FCounts := dep_008FA850;
  FOwner := AOwner;
  F3B4 := False;
  FMarginX := 0;
  FMarginY := 0;
  FMarginZ := 0;
  dep_0084FCE4;
end;
end.

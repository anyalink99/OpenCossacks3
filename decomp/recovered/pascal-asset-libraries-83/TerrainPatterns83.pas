unit TerrainPatterns83;
{$C-}{$R-}{$Q-}{$B-}
interface
uses AssetLibraries83;
type
 TTerrainPatternView=class(TObject)Name:AnsiString;end;
 TPatternItems=array[0..65535]of TTerrainPatternView;
 PPatternItems=^TPatternItems;
 TTerrainPatternLibraryView=class(TObject)
  Reserved004:Integer;Items:PPatternItems;Count:Integer;
  Reserved010:array[0..11]of Byte;
  TileLibrary,MaterialLibrary:Pointer;SelectedIndex:Integer;Fallback:TTerrainPatternView;
  procedure EnsureFallback;
  procedure SetTileLibrary(Value:Pointer);
  procedure SetMaterialLibrary(Value:Pointer);
  procedure Select(Index:Integer);
  function FindIndex(const Name:AnsiString):Integer;
 end;
 TTileCornerHeights=packed record Corners:array[0..3]of ShortInt;Variant:Byte;Reserved:array[0..2]of Byte;Color:array[0..3]of Single;end;
 TTileCellDescriptor=packed record First,Second,Third:Word;Flags,Kind,Rotation,Season,Reserved:Byte;end;
 function CornerMaximum(const Cell:TTileCornerHeights):ShortInt;
 function CornerMinimum(const Cell:TTileCornerHeights):ShortInt;
 function CornersWithinTwo(const Cell:TTileCornerHeights):Boolean;
 function CountCornersAt(const Cell:TTileCornerHeights;Offset:ShortInt):Byte;
 procedure InitializeTileCell(var Cell:TTileCellDescriptor);
 procedure KeepPatterns83;
implementation
uses SysUtils;
procedure TTerrainPatternLibraryView.EnsureFallback;begin raise Exception.Create('Retained native boundary');end;
function CornerMaximum(const Cell:TTileCornerHeights):ShortInt;begin raise Exception.Create('Retained native boundary');end;
function CornerMinimum(const Cell:TTileCornerHeights):ShortInt;begin raise Exception.Create('Retained native boundary');end;
procedure TTerrainPatternLibraryView.SetTileLibrary(Value:Pointer);
begin TileLibrary:=Value;EnsureFallback;end;
procedure TTerrainPatternLibraryView.SetMaterialLibrary(Value:Pointer);
begin MaterialLibrary:=Value;EnsureFallback;end;
procedure TTerrainPatternLibraryView.Select(Index:Integer);
begin SelectedIndex:=Index;if not IndexInRange(Index,0,Count-1)then SelectedIndex:=-1;end;
function TTerrainPatternLibraryView.FindIndex(const Name:AnsiString):Integer;
var I:Integer;begin Result:=-1;for I:=0 to Count-1 do if Items^[I].Name=Name then begin Result:=I;Break end;end;
function CornersWithinTwo(const Cell:TTileCornerHeights):Boolean;
begin Result:=CornerMaximum(Cell)-CornerMinimum(Cell)<=2;end;
function CountCornersAt(const Cell:TTileCornerHeights;Offset:ShortInt):Byte;
begin Result:=0;Inc(Offset,CornerMinimum(Cell));if Offset=Cell.Corners[0] then Inc(Result);if Offset=Cell.Corners[1] then Inc(Result);if Offset=Cell.Corners[2] then Inc(Result);if Offset=Cell.Corners[3]then Inc(Result);end;
procedure InitializeTileCell(var Cell:TTileCellDescriptor);
begin Cell.First:=$FFFF;Cell.Second:=$FFFF;Cell.Third:=$FFFF;Cell.Flags:=0;Cell.Kind:=2;Cell.Rotation:=0;Cell.Season:=0;Cell.Reserved:=0;end;var PatternLibrary:TTerrainPatternLibraryView;Cell:TTileCornerHeights;Descriptor:TTileCellDescriptor;
procedure KeepPatterns83;begin PatternLibrary.SetTileLibrary(nil);PatternLibrary.SetMaterialLibrary(nil);PatternLibrary.Select(0);PatternLibrary.FindIndex('');CornersWithinTwo(Cell);CountCornersAt(Cell,0);InitializeTileCell(Descriptor);end;
end.

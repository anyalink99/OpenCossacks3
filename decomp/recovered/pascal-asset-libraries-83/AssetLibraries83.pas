unit AssetLibraries83;
{$C-}{$R-}{$Q-}{$B-}
interface
type
 TAssetTileView=class(TObject)
  Reserved004:array[0..19]of Byte;
  Name:AnsiString;
 end;
 TAssetMaterialView=class(TObject)
  procedure SetMaterialIndex(Value:Integer);
 end;
 TAssetItems=array[0..65535]of TAssetTileView;
 PAssetItems=^TAssetItems;
 TAssetListView=class(TObject)
  Reserved004:Integer;
  Items:PAssetItems;
  Count:Integer;
  function Get(Index:Integer):Pointer;
  procedure Put(Index:Integer;Value:Pointer);
  function Add(Value:Pointer):Integer;
  function IndexOf(Value:Pointer):Integer;
 end;
 TTerrainTilesView=class(TObject)
  Owner:Pointer;
  SelectedIndex:Integer;
  MaterialIndex:Integer;
  Tiles,Materials:TAssetListView;
  FallbackTile:TAssetTileView;
  FallbackMaterial:TAssetMaterialView;
  function Count:Integer;
  function Material(Index:Integer):TAssetMaterialView;
  procedure SetMaterialIndex(Value:Integer);
  procedure Select(Index:Integer);
  function Tile(Index:Integer):TAssetTileView;
  procedure SetTile(Index:Integer;Value:TAssetTileView);
  procedure SetMaterial(Index:Integer;Value:TAssetMaterialView);
  function CurrentTile:TAssetTileView;
  procedure ValidateSelection;
  function FindTile(const Name:AnsiString):Integer;
  function Add(Tile:TAssetTileView;Material:TAssetMaterialView):Integer;
 end;
 function IndexInRange(Value,Minimum,Maximum:Integer):Boolean;
implementation
uses SysUtils;
function TAssetListView.Get(Index:Integer):Pointer;begin raise Exception.Create('Retained native boundary');end;
procedure TAssetListView.Put(Index:Integer;Value:Pointer);begin raise Exception.Create('Retained native boundary');end;
function TAssetListView.Add(Value:Pointer):Integer;begin raise Exception.Create('Retained native boundary');end;
function TAssetListView.IndexOf(Value:Pointer):Integer;begin raise Exception.Create('Retained native boundary');end;
procedure TAssetMaterialView.SetMaterialIndex(Value:Integer);begin raise Exception.Create('Retained native boundary');end;
function TTerrainTilesView.Count:Integer;begin raise Exception.Create('Retained native boundary');end;
function TTerrainTilesView.Material(Index:Integer):TAssetMaterialView;begin raise Exception.Create('Retained native boundary');end;
function IndexInRange(Value,Minimum,Maximum:Integer):Boolean;begin raise Exception.Create('Retained native boundary');end;
procedure TTerrainTilesView.SetMaterialIndex(Value:Integer);
var I:Integer;begin MaterialIndex:=Value;for I:=0 to Count-1 do if Material(I)<>nil then Material(I).SetMaterialIndex(Value);end;
procedure TTerrainTilesView.Select(Index:Integer);
begin ValidateSelection;if IndexInRange(Index,0,Count-1)then SelectedIndex:=Index;end;
function TTerrainTilesView.Tile(Index:Integer):TAssetTileView;
begin if IndexInRange(Index,0,Count-1)then begin Result:=TAssetTileView(Tiles.Get(Index));if Result=nil then Result:=FallbackTile;end else Result:=FallbackTile;end;
procedure TTerrainTilesView.SetTile(Index:Integer;Value:TAssetTileView);
begin if Value<>nil then begin if IndexInRange(Index,0,Count-1)then Tiles.Put(Index,Value);end;end;
procedure TTerrainTilesView.SetMaterial(Index:Integer;Value:TAssetMaterialView);
begin if IndexInRange(Index,0,Count-1)then Materials.Put(Index,Value);end;
function TTerrainTilesView.CurrentTile:TAssetTileView;
begin ValidateSelection;Result:=Tile(SelectedIndex);end;
procedure TTerrainTilesView.ValidateSelection;
begin if not IndexInRange(SelectedIndex,0,Count-1)then SelectedIndex:=-1;end;
function TTerrainTilesView.FindTile(const Name:AnsiString):Integer;
var I:Integer;begin Result:=-1;for I:=0 to Tiles.Count-1 do if Tiles.Items^[I].Name=Name then begin Result:=I;Break end;end;
function TTerrainTilesView.Add(Tile:TAssetTileView;Material:TAssetMaterialView):Integer;
begin Result:=-1;if Tile<>nil then begin Tiles.Add(Tile);Materials.Add(Material);Result:=Tiles.IndexOf(Tile);end;end;
end.

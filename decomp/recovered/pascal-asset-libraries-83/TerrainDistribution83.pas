unit TerrainDistribution83;
{$C-}{$R-}{$Q-}{$B-}
interface
uses AssetRead83;
type TTerrainDistributionProfileView=class(TObject)
 MeshIndices:TAssetIntegerListView;MeshWeights:TAssetSingleListView;MaterialIndices:TAssetIntegerListView;
 MaximumFrequency,AverageFrequency,MinimumFrequency,LerpPower,Depth,AverageDistance,Randomness:Single;
 Season,NumCells:Integer;TotalWeight:Single;
 procedure Load(Node:TAssetNodeView);
end;
procedure KeepDistribution83;
implementation
uses AssetGlobals83;
procedure TTerrainDistributionProfileView.Load(Node:TAssetNodeView);
var Indices,Frequencies,Materials,Item:TAssetNodeView;I:Integer;
begin
 MeshIndices.Clear;MeshWeights.Clear;MaterialIndices.Clear;
 MaximumFrequency:=Node.ReadSingle('MaxFreq',0);
 AverageFrequency:=Node.ReadSingle('AverageFreq',0);
 MinimumFrequency:=Node.ReadSingle('MinFreq',0);
 LerpPower:=Node.ReadSingle('LerpPower',1);
 Depth:=Node.ReadSingle('Depth',0)*WorldScale;
 AverageDistance:=Node.ReadSingle('AverageDist',0)*WorldScale;
 Randomness:=Node.ReadSingle('Rand',1);
 NumCells:=Node.ReadInteger('NumCells',1);
 Season:=Node.ReadInteger('Season',0);
 Indices:=Node.Find('meshindices');
 if Indices<>nil then for I:=0 to Indices.Count-1 do begin Item:=Indices.Item(I);MeshIndices.Add(Item.AsInteger);end;
 TotalWeight:=0;
 Frequencies:=Node.Find('meshfreqs');
 if Frequencies<>nil then for I:=0 to Frequencies.Count-1 do begin Item:=Frequencies.Item(I);MeshWeights.Add(Item.AsSingle);TotalWeight:=TotalWeight+Item.AsSingle;end;
 if TotalWeight<MinimumMeshWeight then TotalWeight:=1;
 Materials:=Node.Find('materialindices');
 if Materials<>nil then for I:=0 to Materials.Count-1 do begin Item:=Materials.Item(I);MaterialIndices.Add(Item.AsInteger);end;
end;
var Profile:TTerrainDistributionProfileView;Node:TAssetNodeView;
procedure KeepDistribution83;begin Profile.Load(Node);end;end.

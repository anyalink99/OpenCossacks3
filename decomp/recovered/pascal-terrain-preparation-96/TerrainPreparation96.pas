unit TerrainPreparation96;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 THeightLayer96=class(TObject)
  Gap004:array[0..$17]of Byte;Height:Single;
  procedure SetHeight(Value:Single);
 end;
 TLayerList96=class(TObject)
  function GetCount:Integer;
  function GetItem(Index:Integer):THeightLayer96;
  procedure Changed;
 end;
 TLayerBound96=class(TObject)Gap004:array[0..$73]of Byte;Maximum:Integer;end;
 TBoundList96=class(TObject)
  function GetCount:Integer;
  function GetItem(Index:Integer):TLayerBound96;
 end;
 TBoundOwner96=class(TObject)Gap004:array[0..$17]of Byte;Bounds:TBoundList96;end;
 TTerrainPreparation96=class(TObject)
  Gap004:array[0..3]of Byte;SourceOwner:TBoundOwner96;Gap00C:array[0..7]of Byte;LayersA,LayersB:TLayerList96;
  procedure RaiseLayerFloor;
  function MaximumHeight:Single;
  procedure SetAllHeights(Value:Single);
 end;
implementation
procedure THeightLayer96.SetHeight(Value:Single);begin raise Exception.Create('Retained native height boundary');end;
function TLayerList96.GetCount:Integer;begin raise Exception.Create('Retained native count boundary');end;
function TLayerList96.GetItem(Index:Integer):THeightLayer96;begin raise Exception.Create('Retained native list boundary');end;
procedure TLayerList96.Changed;begin raise Exception.Create('Retained native notification boundary');end;
function TTerrainPreparation96.MaximumHeight:Single;
var I:Integer;
begin
 Result:=0;
 for I:=0 to LayersA.GetCount-1 do if LayersA.GetItem(I).Height>Result then Result:=LayersA.GetItem(I).Height;
 for I:=0 to LayersB.GetCount-1 do if LayersB.GetItem(I).Height>Result then Result:=LayersB.GetItem(I).Height;
end;
procedure TTerrainPreparation96.SetAllHeights(Value:Single);
var I:Integer;
begin
 for I:=0 to LayersA.GetCount-1 do LayersA.GetItem(I).SetHeight(Value);
 LayersA.Changed;
 for I:=0 to LayersB.GetCount-1 do LayersB.GetItem(I).SetHeight(Value);
 LayersB.Changed;
end;
function TBoundList96.GetCount:Integer;begin raise Exception.Create('Retained native bound count');end;
function TBoundList96.GetItem(Index:Integer):TLayerBound96;begin raise Exception.Create('Retained native bound lookup');end;
procedure TTerrainPreparation96.RaiseLayerFloor;
var I,Maximum:Integer;
begin
 if SourceOwner<>nil then begin
  Maximum:=0;
  for I:=SourceOwner.Bounds.GetCount-1 downto 0 do
   if Maximum<SourceOwner.Bounds.GetItem(I).Maximum then Maximum:=SourceOwner.Bounds.GetItem(I).Maximum;
  for I:=0 to LayersA.GetCount-1 do
   if Maximum>LayersA.GetItem(I).Height then LayersA.GetItem(I).SetHeight(Maximum);
  LayersA.Changed;
  for I:=0 to LayersB.GetCount-1 do
   if Maximum>LayersB.GetItem(I).Height then LayersB.GetItem(I).SetHeight(Maximum);
  LayersB.Changed;
 end;
end;
end.

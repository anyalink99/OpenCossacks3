unit TerrainContext96;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SectorGeometry94;
type
 TBuildPreparation96=class(TObject)
  Gap004:array[0..7]of Byte;Mode,Options:Integer;
  EndX,StartX,EndY,StartY:Single;Gap024:array[0..$193]of Byte;
  Vertices:TVertexArray;VertexCount:Integer;Buckets:TFaceBucketArray;BucketCount:Integer;Owner:THeightField94;
  procedure SetBounds(Value:Integer;X,Y:Single);
  procedure Prepare(Value:Integer;X,Y:Single);
 end;
implementation
procedure TBuildPreparation96.SetBounds(Value:Integer;X,Y:Single);
begin Mode:=Value;EndX:=X;EndY:=Y;end;
procedure TBuildPreparation96.Prepare(Value:Integer;X,Y:Single);
var I:Integer;
begin
 Options:=Value;StartX:=X;StartY:=Y;VertexCount:=0;BucketCount:=0;
 BucketCount:=Owner.LibraryRef.Materials.GetCount;
 if Length(Buckets)<Owner.LibraryRef.Materials.GetCount then SetLength(Buckets,Owner.LibraryRef.Materials.GetCount);
 for I:=0 to Owner.LibraryRef.Materials.GetCount-1 do begin Buckets[I].Material:=I;Buckets[I].Count:=0;end;
end;
end.

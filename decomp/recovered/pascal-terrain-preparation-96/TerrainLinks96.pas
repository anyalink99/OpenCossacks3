unit TerrainLinks96;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TDataChanging96=procedure(Sender:TObject)of object;
 TDataChanged96=procedure(Sender:TObject;X,Y:Integer)of object;
 TTerrainDataEvents96=class(TObject)
  Gap004:array[0..$33]of Byte;OnChanging:TDataChanging96;OnChanged:TDataChanged96;
 end;
 THeightFieldLinks96=class(TObject)
  Gap004:array[0..$9B]of Byte;Data:TTerrainDataEvents96;LibraryRef:Pointer;
 protected
  procedure ReleaseCache;
  procedure DataChanging(Sender:TObject);
  procedure DataChanged(Sender:TObject;X,Y:Integer);
 public
  procedure SetData(Value:TTerrainDataEvents96);
 end;
implementation
procedure THeightFieldLinks96.ReleaseCache;begin raise Exception.Create('Previously recovered native cache release');end;
procedure THeightFieldLinks96.DataChanging(Sender:TObject);begin raise Exception.Create('Retained native data changing handler');end;
procedure THeightFieldLinks96.DataChanged(Sender:TObject;X,Y:Integer);begin raise Exception.Create('Retained native data changed handler');end;
procedure THeightFieldLinks96.SetData(Value:TTerrainDataEvents96);
begin
 if Value<>Data then begin
  ReleaseCache;Data:=Value;
  if Data<>nil then begin Data.OnChanging:=DataChanging;Data.OnChanged:=DataChanged;end;
 end;
end;
end.

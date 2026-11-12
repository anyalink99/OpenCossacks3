unit HeightFieldCache93;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils;
type
 TGridDimensions93=class(TObject)Width,Height:Integer;end;
 TSectorView93=class(TObject)
  Gap004:array[0..$1F]of Byte;Dirty:Boolean;Gap025:array[0..2]of Byte;
  constructor Create;
 end;
 TSectorRows93=array of array of TSectorView93;
 TCornerHeightRows93=array of array of SmallInt;
 TCornerMarkRows93=array of array of ShortInt;
 TCacheFlag93=(cfSectors,cfCoordinates);
 TCacheFlags93=set of TCacheFlag93;
 THeightFieldCache93=class(TObject)
  Gap004:array[0..$9B]of Byte;Data:TGridDimensions93;
  Gap0A4:array[0..$8B]of Byte;Sectors:TSectorRows93;
  Columns,Rows,Step:Integer;CornerHeights:TCornerHeightRows93;CornerMarks:TCornerMarkRows93;
  Flags:TCacheFlags93;DrawFlags:Byte;Gap14A:array[0..$1E]of Byte;CacheDirty:Boolean;Gap16A:array[0..1]of Byte;
  procedure Invalidate;
  procedure ReleaseCache;
  procedure Rebuild;
 end;
implementation
constructor TSectorView93.Create;begin raise Exception.Create('Retained native48-byte sector allocation boundary');end;
procedure THeightFieldCache93.Invalidate;
var I,J:Integer;
begin
 if Sectors<>nil then
  for I:=Columns-1 downto 0 do for J:=Rows-1 downto 0 do Sectors[I,J].Dirty:=True;
 if(CornerHeights<>nil)and(CornerMarks<>nil)then
  for I:=Data.Width-1 downto 0 do for J:=Data.Height-1 downto 0 do begin
   CornerHeights[I,J]:=-2;
   CornerMarks[I*2,J*2]:=-1;CornerMarks[I*2,J*2+1]:=-1;
   CornerMarks[I*2+1,J*2]:=-1;CornerMarks[I*2+1,J*2+1]:=-1;
  end;
 CacheDirty:=True;
end;
procedure THeightFieldCache93.ReleaseCache;
var I,J:Integer;
begin
 for I:=Columns-1 downto 0 do for J:=Rows-1 downto 0 do begin
  Sectors[I,J].Free;Sectors[I,J]:=nil;
 end;
 Columns:=0;Rows:=0;CornerHeights:=nil;CornerMarks:=nil;
 Flags:=Flags+[cfSectors];CacheDirty:=True;
end;
procedure THeightFieldCache93.Rebuild;
var I,J:Integer;
begin
 if cfSectors in Flags then begin
  ReleaseCache;
  Columns:=Data.Width div Step;Rows:=Data.Height div Step;
  SetLength(Sectors,Columns,Rows);
  for I:=Columns-1 downto 0 do for J:=Rows-1 downto 0 do Sectors[I,J]:=TSectorView93.Create;
  Flags:=Flags-[cfSectors];
  with Data do SetLength(CornerHeights,Width,Height);
  with Data do SetLength(CornerMarks,Width*2,Height*2);
  for I:=Data.Width-1 downto 0 do for J:=Data.Height-1 downto 0 do begin
   CornerHeights[I,J]:=-2;
   CornerMarks[I*2,J*2]:=-1;CornerMarks[I*2,J*2+1]:=-1;
   CornerMarks[I*2+1,J*2]:=-1;CornerMarks[I*2+1,J*2+1]:=-1;
  end;
 end;
end;
end.
